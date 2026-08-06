# Coran Tchad — Guide complet (pour débutant)

Ce dossier contient **tout le code source** de l'application "Coran Tchad".
Comme je n'ai pas accès à un ordinateur avec Flutter installé pour générer
directement un projet exécutable, je te donne ici les fichiers prêts, ainsi
qu'une méthode très simple pour les assembler en un vrai projet en 5 minutes.

Ne t'inquiète pas : tu n'as **aucun code à écrire toi-même**. Tu vas juste
copier des dossiers et taper quelques commandes.

---

## Étape 0 — Installer Flutter (une seule fois)

Si ce n'est pas déjà fait sur ton ordinateur :
1. Va sur https://docs.flutter.dev/get-started/install
2. Choisis ton système (Windows / Mac / Linux) et suis les instructions
   d'installation officielles.
3. Vérifie que ça fonctionne en tapant dans un terminal :
   ```
   flutter doctor
   ```
   Corrige les points marqués d'une croix rouge en suivant les conseils
   affichés (installer Android Studio, accepter les licences Android, etc.)

---

## Étape 1 — Créer le squelette du projet

Ouvre un terminal à l'endroit où tu veux créer ton projet, puis tape :

```
flutter create coran_tchad
cd coran_tchad
```

Cette commande génère automatiquement tous les dossiers techniques
nécessaires (`android/`, `ios/`, fichiers de configuration natifs, etc.)
que je ne peux pas te fournir tout fait car ils dépendent de ta machine.

---

## Étape 2 — Remplacer le contenu par celui fourni

Dans le dossier `coran_tchad` que la commande vient de créer :

1. **Supprime** le fichier `lib/main.dart` généré par défaut.
2. **Copie-colle** le dossier `lib/` que je te fournis (avec tous ses
   sous-dossiers : `screens/`, `models/`, `data/`, `services/`, `theme/`,
   `widgets/`, et le fichier `app_config.dart`) à la place.
3. **Remplace** le fichier `pubspec.yaml` généré par défaut par celui que
   je te fournis.
4. **Copie-colle** le dossier `assets/` que je te fournis (avec
   `assets/audio/` et `assets/images/`) à la racine du projet, au même
   niveau que le dossier `lib/`.

Ton projet doit maintenant ressembler à ceci :

```
coran_tchad/
  android/            <- généré par flutter create, tu n'y touches presque pas
  ios/                <- généré par flutter create, tu n'y touches presque pas
  lib/                <- fourni par moi (tout le code de l'app)
  assets/
    audio/            <- fourni par moi (mets tes fichiers .mp3 ici)
    images/            <- fourni par moi (contient un logo provisoire)
  pubspec.yaml        <- fourni par moi
```

---

## Étape 3 — Ajouter la configuration pour la lecture en arrière-plan

Pour que la musique continue quand l'écran est verrouillé, deux petits
ajouts sont nécessaires dans des fichiers créés par `flutter create` :

### Android
Ouvre `android/app/src/main/AndroidManifest.xml` avec un éditeur de texte
(Notepad, VS Code, etc.) et ajoute les lignes indiquées dans le fichier
que je fournis : **`android_snippets/AndroidManifest_ajouts.xml`**
(suis les commentaires à l'intérieur, ils indiquent où coller chaque bloc).

### iOS
Ouvre `ios/Runner/Info.plist` et ajoute les lignes indiquées dans le
fichier que je fournis : **`ios_snippets/Info_plist_ajouts.xml`**
(juste avant la dernière balise `</dict>`).

---

## Étape 4 — Ajouter ton fichier audio

1. Va dans le dossier `assets/audio/` de ton projet.
2. Place ton fichier `001.mp3` dedans (celui de la Sourate Al-Fatiha).
3. Pour les prochaines sourates, ajoute simplement les fichiers avec
   exactement ce nom : `002.mp3`, `003.mp3`, `004.mp3`, ... jusqu'à
   `114.mp3`. Toujours 3 chiffres, toujours en minuscules, toujours
   l'extension `.mp3`.
4. Tant qu'un fichier n'existe pas encore, l'application affiche
   automatiquement un message propre "Cette récitation n'est pas encore
   disponible" — ce n'est pas un bug, c'est prévu.

**Important :** après avoir ajouté de nouveaux fichiers audio, tu dois
redémarrer complètement l'application (voir commande `flutter run`
ci-dessous) — un simple rechargement à chaud ne suffit pas pour détecter
de nouveaux fichiers.

### Ton logo
Un logo provisoire (rond bleu avec "CT") est déjà en place dans
`assets/images/logo.png`. Quand tu auras ton vrai logo, remplace
simplement ce fichier par le tien (garde le même nom `logo.png`,
idéalement une image carrée d'au moins 512x512 pixels).

---

## Étape 5 — Installer les dépendances et tester l'application

Toujours dans le dossier `coran_tchad`, tape :

```
flutter pub get
```

Cette commande télécharge les briques logicielles utilisées (lecteur
audio, sauvegarde locale, etc.) listées dans `pubspec.yaml`.

Ensuite, branche ton téléphone Android (avec le mode développeur / débogage
USB activé) ou lance un émulateur, puis tape :

```
flutter run
```

L'application va se lancer automatiquement sur ton appareil ou l'émulateur.

---

## Étape 6 — Générer l'application Android (fichier APK)

Quand tu es satisfait du résultat et que tu veux un fichier installable :

```
flutter build apk --release
```

Le fichier généré se trouve ici :
```
build/app/outputs/flutter-apk/app-release.apk
```

Tu peux envoyer ce fichier `.apk` directement sur un téléphone Android
pour l'installer (il faudra autoriser "sources inconnues" dans les
paramètres du téléphone), ou le publier plus tard sur le Google Play Store.

---

## Étape 7 — Préparer la version iOS

La compilation iOS nécessite obligatoirement un **Mac** avec **Xcode**
installé (c'est une contrainte d'Apple, impossible à contourner).

Sur un Mac :

1. Installe Xcode depuis l'App Store.
2. Dans le terminal, toujours dans le dossier `coran_tchad` :
   ```
   cd ios
   pod install
   cd ..
   ```
3. Ouvre le projet iOS avec :
   ```
   open ios/Runner.xcworkspace
   ```
4. Dans Xcode : sélectionne le projet "Runner" dans la barre latérale,
   onglet "Signing & Capabilities", et connecte ton compte développeur
   Apple (gratuit pour tester sur ton propre iPhone, payant — 99$/an —
   pour publier sur l'App Store).
5. Branche ton iPhone et clique sur le bouton ▶️ "Run" dans Xcode, ou
   utilise :
   ```
   flutter build ios --release
   ```
6. Pour publier sur l'App Store, il faudra ensuite passer par
   "Product > Archive" dans Xcode puis suivre l'assistant d'envoi vers
   App Store Connect.

---

## Vérification effectuée avant livraison

J'ai relu et vérifié moi-même, avant de te livrer ce projet :
- ✅ Les 114 sourates sont présentes avec numéro, nom arabe et nom français.
- ✅ Toutes les accolades `{ }` et parenthèses `( )` du code sont équilibrées
  dans chaque fichier.
- ✅ Tous les imports entre fichiers pointent vers des fichiers qui existent
  réellement (aucun fichier manquant, aucune référence cassée).
- ✅ Aucun import circulaire entre fichiers.
- ✅ La gestion du fichier audio manquant est bien prévue (message clair
  au lieu d'un plantage).
- ✅ Le `pubspec.yaml` déclare bien les dossiers `assets/audio/` et
  `assets/images/`.

Comme je n'ai pas pu exécuter `flutter pub get` ni `flutter run` ici (le
SDK Flutter n'existe pas dans mon environnement), une petite erreur
signalée par Flutter au premier lancement reste possible (par exemple si
une version de package a changé récemment). Si cela arrive, copie-colle
moi le message d'erreur exact affiché dans le terminal, et je te
corrigerai le fichier concerné en quelques secondes.

---

## Fonctionnalités incluses

- Écran d'accueil avec logo, titre, slogan et boutons.
- Liste des 114 sourates avec recherche par nom ou numéro.
- Écran de lecture complet : lecture/pause, avance/recul 10s, barre de
  progression, temps écoulé/total, sourate précédente/suivante, volume.
- Lecture en arrière-plan et depuis l'écran verrouillé.
- Une seule récitation jouée à la fois.
- Fonctionnement 100% hors connexion (fichiers audio locaux).
- Sourates favorites (icône cœur).
- Reprise automatique de la dernière sourate écoutée, à la bonne position.
- Mode sombre (dans l'écran "À propos").
- Écran "À propos".
- Message clair quand un fichier audio n'est pas encore ajouté.
