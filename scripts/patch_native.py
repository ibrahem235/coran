"""
Ce script applique automatiquement les petites configurations nécessaires
à la lecture audio en arrière-plan (Android et iOS), à l'intérieur du
processus de build en ligne (Codemagic). L'utilisateur n'a rien à faire
manuellement : ce script est appelé tout seul.
"""
import sys
import re
import os

MARKER = "CORAN_TCHAD_AUDIO_CONFIG"


def patch_android():
    path = "android/app/src/main/AndroidManifest.xml"
    if not os.path.exists(path):
        print(f"Fichier introuvable, ignoré : {path}")
        return

    content = open(path, encoding="utf-8").read()

    if MARKER in content:
        print("AndroidManifest.xml déjà configuré, rien à faire.")
        return

    permissions = f"""    <!-- {MARKER} -->
    <uses-permission android:name="android.permission.WAKE_LOCK" />
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE" />
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE_MEDIA_PLAYBACK" />
"""

    service_block = f"""        <!-- {MARKER} -->
        <service
            android:name="com.ryanheise.audioservice.AudioService"
            android:foregroundServiceType="mediaPlayback"
            android:exported="true">
            <intent-filter>
                <action android:name="android.media.browse.MediaBrowserService" />
            </intent-filter>
        </service>

        <receiver
            android:name="com.ryanheise.audioservice.MediaButtonReceiver"
            android:exported="true">
            <intent-filter>
                <action android:name="android.intent.action.MEDIA_BUTTON" />
            </intent-filter>
        </receiver>
"""

    # Insère les permissions juste avant <application
    content = re.sub(r"(\n<application)", permissions + r"\1", content, count=1)

    # Insère le service/receiver juste avant </application>
    content = content.replace("</application>", service_block + "    </application>")

    with open(path, "w", encoding="utf-8") as f:
        f.write(content)
    print("AndroidManifest.xml mis à jour avec succès.")


def patch_ios():
    path = "ios/Runner/Info.plist"
    if not os.path.exists(path):
        print(f"Fichier introuvable, ignoré : {path}")
        return

    content = open(path, encoding="utf-8").read()

    if "UIBackgroundModes" in content:
        print("Info.plist déjà configuré, rien à faire.")
        return

    addition = """	<key>UIBackgroundModes</key>
	<array>
		<string>audio</string>
	</array>
</dict>"""

    # Remplace la DERNIÈRE occurrence de </dict> uniquement
    idx = content.rfind("</dict>")
    content = content[:idx] + addition + content[idx + len("</dict>"):]

    with open(path, "w", encoding="utf-8") as f:
        f.write(content)
    print("Info.plist mis à jour avec succès.")


if __name__ == "__main__":
    target = sys.argv[1] if len(sys.argv) > 1 else "all"
    if target in ("android", "all"):
        patch_android()
    if target in ("ios", "all"):
        patch_ios()
