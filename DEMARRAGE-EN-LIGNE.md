# Coran Tchad — Construire l'application SANS RIEN INSTALLER (méthode en ligne)

Tu n'as pas besoin d'installer Flutter ni d'être programmeur. On va utiliser
deux sites gratuits :

- **GitHub** : pour stocker les fichiers de ton projet en ligne.
- **Codemagic** : qui lit ces fichiers et construit l'application pour toi
  dans le cloud, puis te donne un fichier `.apk` à télécharger.

Suis les étapes dans l'ordre, sans en sauter.

---

## Étape 1 — Dézipper le fichier

Sur ton ordinateur, double-clique sur `coran_tchad_projet.zip` pour
l'extraire (ou clic droit > "Extraire tout"). Tu obtiens un dossier
`coran_tchad` normal, avec des fichiers dedans.

---

## Étape 2 — Créer un compte GitHub

1. Va sur https://github.com
2. Clique sur "Sign up" et crée un compte gratuit (email + mot de passe).

---

## Étape 3 — Créer un nouveau dépôt (repository)

1. Une fois connecté, clique sur le bouton vert **"New"** (ou le "+"
   en haut à droite puis "New repository").
2. Donne-lui le nom : `coran-tchad`
3. Laisse-le en **Public** (ou Private si tu préfères, les deux
   fonctionnent avec Codemagic).
4. Ne coche aucune case (pas de README, pas de .gitignore).
5. Clique sur **"Create repository"**.

---

## Étape 4 — Envoyer les fichiers du projet sur GitHub

1. Sur la page de ton nouveau dépôt vide, clique sur le lien
   **"uploading an existing file"** (ou "Add file" > "Upload files").
2. Sur ton ordinateur, ouvre le dossier `coran_tchad` que tu as dézippé
   à l'étape 1.
3. Sélectionne **tout le contenu à l'intérieur** de ce dossier (le
   dossier `lib`, le dossier `assets`, le dossier `scripts`, le fichier
   `pubspec.yaml`, le fichier `codemagic.yaml`, etc. — sélectionne tout
   avec Ctrl+A ou Cmd+A).
4. Glisse-dépose cette sélection dans la zone de la page GitHub.
   (Utilise de préférence le navigateur **Chrome** ou **Edge** : le
   glisser-déposer de dossiers fonctionne mieux qu'avec Firefox.)
5. Patiente que tout soit bien chargé (la liste des fichiers s'affiche).
6. Tout en bas de la page, clique sur le bouton vert
   **"Commit changes"**.

⚠️ Vérifie bien que le dossier `lib` et le fichier `pubspec.yaml`
apparaissent **directement** à la racine de ton dépôt GitHub (pas
dans un sous-dossier `coran_tchad/coran_tchad/`). Si c'est le cas,
recommence l'upload en sélectionnant le bon contenu.

---

## Étape 5 — Ajouter ton fichier audio (001.mp3)

1. Dans ton dépôt GitHub, navigue jusqu'au dossier `assets` puis `audio`.
2. Clique sur "Add file" > "Upload files".
3. Ajoute ton fichier `001.mp3`.
4. Clique sur "Commit changes".

Tu pourras répéter cette étape plus tard pour `002.mp3`, `003.mp3`, etc.

---

## Étape 6 — Créer un compte Codemagic

1. Va sur https://codemagic.io
2. Clique sur **"Sign up"** et choisis **"Sign up with GitHub"** (le
   plus simple : ça connecte directement les deux sites).
3. Autorise Codemagic à accéder à ton compte GitHub.

---

## Étape 7 — Lancer la construction de l'application

1. Sur Codemagic, clique sur **"Add application"**.
2. Choisis **GitHub**, puis sélectionne ton dépôt `coran-tchad` dans
   la liste.
3. Codemagic va détecter automatiquement le fichier `codemagic.yaml`
   que je t'ai préparé — il configure tout tout seul (pas de réglage
   à faire).
4. Clique sur **"Start new build"**.
5. Choisis le workflow **"Coran Tchad - Android"**.
6. Clique sur **"Start build"** et attends (généralement 5 à 15 minutes).

---

## Étape 8 — Télécharger l'application

1. Quand le build est terminé (statut vert "Success"), va dans l'onglet
   **"Artifacts"** de ce build.
2. Télécharge le fichier `app-release.apk`.
3. Envoie ce fichier sur un téléphone Android (par email, Bluetooth,
   Google Drive, WhatsApp...) et installe-le en appuyant dessus
   (il faudra peut-être autoriser "Sources inconnues" dans les
   paramètres du téléphone la première fois).

🎉 Ton application est maintenant installée et utilisable, sans avoir
écrit ni installé quoi que ce soit sur ton ordinateur.

---

## Pour ajouter les autres sourates plus tard

Répète simplement l'étape 5 : va dans `assets/audio` sur GitHub, upload
`002.mp3`, `003.mp3`, etc. (toujours 3 chiffres + `.mp3`), fais
"Commit changes", puis retourne sur Codemagic et clique de nouveau sur
**"Start new build"**. Une nouvelle version de l'application avec les
nouvelles sourates sera générée automatiquement.

---

## Et pour iOS (iPhone) ?

C'est plus contraignant, car Apple exige un **compte développeur Apple
payant (99 $/an)** pour installer une application sur un vrai iPhone,
même via Codemagic. Étapes résumées :

1. Crée un compte sur https://developer.apple.com (99 $/an).
2. Dans Codemagic, va dans les réglages de ton application > "Code
   signing" > "iOS code signing", et suis l'assistant pour connecter
   ton compte Apple (Codemagic gère automatiquement les certificats).
3. Lance le workflow **"Coran Tchad - iOS"**.
4. Une fois signée, l'application peut être installée via TestFlight
   ou publiée sur l'App Store.

Si tu n'as pas encore besoin d'iPhone tout de suite, tu peux ignorer
cette partie et te concentrer sur Android pour l'instant — l'APK
Android fonctionne dès l'étape 8.

---

## En cas d'erreur pendant le build Codemagic

Si le build affiche "Failed" (échec), clique dessus pour voir le
journal ("build log"). Copie-colle-moi le message d'erreur exact
(les dernières lignes en rouge), et je te dirai précisément quoi
corriger.
