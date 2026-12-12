# Historique des versions

## 1.4.0 — 2026-12-12 — Mise à jour automatique

- Mise à jour automatique (Sparkle 2) : vérification au lancement puis toutes les 24 h, menu « Ludothèque › Rechercher les mises à jour… », réglage « Rechercher les mises à jour automatiquement » et bouton « Rechercher maintenant » dans Options › Général. Chaque mise à jour est vérifiée par signature EdDSA avant installation ; seule connexion ajoutée : github.com. Aucune télémétrie (pas de profil système envoyé).
- Le script `scripts/build-app.sh` produit aussi l'archive de mise à jour (`.zip`) et l'`appcast.xml` signé (clé lue sur le volume chiffré, arrêt clair s'il est absent).
- **Dernière installation manuelle** : la première version contenant ce système doit être installée à la main ; les suivantes se mettront à jour seules.

### English

- Automatic updates (Sparkle 2): checks at launch then every 24 h, "Ludothèque › Check for Updates…" menu item, "Check for updates automatically" setting and "Check now" button in Options › General. Every update is verified by an EdDSA signature before installation; the only added connection is github.com. No telemetry (no system profile is sent).
- `scripts/build-app.sh` now also produces the update archive (`.zip`) and a signed `appcast.xml` (key read from the encrypted volume, clear stop if it is missing).
- **Last manual install**: the first version containing this system must be installed by hand; later ones will update themselves.

## 1.3.0 — 2026-12-03 — Temps de jeu

- Pluriels corrects (« 1 jeu » au lieu de « 1 jeux ») en français, anglais, espagnol, allemand, italien et portugais, via des fichiers `.stringsdict` ; le chinois et le japonais n'ont pas de pluriel.
- Maintenance : configuration Dependabot corrigée (l'écosystème `github-actions` échouait faute de dossier `.github/workflows`) ; passage à `swift-tools-version` 6.0 (mode de langage Swift 6, concurrence vérifiée strictement).

- Compteur plus fiable : un écart anormal entre deux mesures (Mac endormi application fermée) n'est plus compté comme du jeu et la session est signalée « au moins » ; un processus de jeu lancé par Ludothèque (émulateur) est bien suivi ; relancer un jeu déjà ouvert ne remet pas la session à zéro ; un fichier de sessions illisible est conservé en `.bak`.
- Temps de jeu : « Dernière session » et « Temps mesuré » dans la fiche d'un jeu, deux nouveaux tris (« Dernière session », « Temps mesuré »). Une session continue d'être mesurée si Ludothèque est fermée puis rouverte pendant que le jeu tourne ; si le jeu s'est arrêté entre-temps, le temps observé est crédité et signalé « au moins ». La mise en veille du Mac n'est pas comptée. Quand un jeu n'est pas mesurable (non installé, streaming, lancé hors de Ludothèque), la fiche l'indique au lieu d'afficher une valeur fausse.

### English

- More reliable counter: an abnormal gap between two samples (Mac asleep with the app closed) is no longer counted as play time and the session is flagged "at least"; game processes started by Ludothèque (emulators) are tracked properly; relaunching an already open game no longer resets its session; an unreadable sessions file is kept as `.bak`.
- Playtime: "Last session" and "Measured time" in the game sheet, two new sort orders ("Last session", "Measured time"). A session keeps being timed if Ludothèque is quit and reopened while the game runs; if the game ended meanwhile, the time seen is credited and flagged "at least". Time the Mac spends asleep is not counted. When a game cannot be timed (not installed, streamed, launched outside Ludothèque) the sheet says so instead of showing a wrong value.
- Correct plurals ("1 game" instead of "1 games") in French, English, Spanish, German, Italian and Portuguese through `.stringsdict` files; Chinese and Japanese have no plural forms.
- Maintenance: fixed the Dependabot configuration (the `github-actions` ecosystem failed because there is no `.github/workflows` folder); moved to `swift-tools-version` 6.0 (Swift 6 language mode, strict concurrency checking).

## 1.2.2 — 2026-11-08 — Sécurité

- Jaquettes, fonds et captures GOG acceptés uniquement depuis les hôtes HTTPS officiels ; les redirections vers un autre hôte sont bloquées et l'ancien cache est nettoyé à la lecture.
- Désinstallation Epic et Battle.net : les liens de schéma inattendu demandent confirmation avant ouverture ; les cibles sans schéma sont refusées.

### English

- Accept GOG covers, backgrounds and screenshots only from official HTTPS image hosts; block redirects to other hosts and sanitize older cached entries.
- Epic and Battle.net uninstall links with unexpected schemes require confirmation; targets without a URL scheme are rejected.

## 1.2.1 — 2026-11-07 — Sécurité

- Paquet macOS : chemin de charge utile ASCII compatible avec pkgbuild ; migration des anciennes installations, nom affiché « Ludothèque » conservé.
- Refus explicite des URL non HTTPS ou contenant des identifiants avant les requêtes des intégrations. Éditeur documenté.

### English

- Reject non-HTTPS URLs and embedded URL credentials before integration requests. Document publisher identity.


## 1.2.0 — 2026-11-06

**English**

- **8 languages**: English, French, Spanish, German, Italian, Portuguese, Chinese and Japanese. Your Mac's language is picked automatically; *Options › General › Language* lets you switch (applies at the next launch, with a Relaunch button).
- Store descriptions and Xbox, PlayStation and GOG data are requested in the chosen language.
- Exports (HTML, profile CSV and Markdown) follow the chosen language.
- Building from source fixed (`Package.swift` manifest).

**Français**

- **8 langues** : français, anglais, espagnol, allemand, italien, portugais, chinois et japonais. La langue du Mac est choisie automatiquement ; *Options › Général › Langue* permet d'en changer (au prochain lancement, avec un bouton Relancer).
- Descriptions des boutiques et données Xbox, PlayStation et GOG demandées dans la langue choisie.
- Exports (HTML, CSV et Markdown du profil) dans la langue choisie.
- Compilation depuis les sources corrigée (manifeste `Package.swift`).

## 1.1.0 — 2026-11-05 — Publication open source

- Code publié sous licence GNU GPL v3 ou ultérieure.
- **Paquet d'installation `.pkg`** : l'ancienne version est fermée et retirée automatiquement avant l'installation ; bibliothèque, réglages et identifiants conservés. Empreintes SHA-256 publiées avec les installateurs.
- Crédit « jeremdevgit » (À propos, Options) et fenêtre **Mes logiciels** (menu Aide) avec le lien de téléchargement de chacun.
- Fluidité : grille AppKit par défaut, bibliothèque en Observation, jaquettes décodées en arrière-plan et cache mémoire plafonné, tableaux natifs (processeur au repos : 100 % → 1,5 % ; sélection d'un jeu : 100–400 ms → 15–60 ms).
- Assistant de premier démarrage, onglet Actualisations, mode manuel.
- Corrections : plantage au lancement (lecture des caractéristiques du Mac en arrière-plan), boucles de rafraîchissement, grille qui ne s'affichait plus au défilement, délai maximal de 12 s sur les jaquettes.

## 1.0.0

- Première version : bibliothèques Steam, Epic, GOG, Xbox, PlayStation, Nintendo, Battle.net et plus, émulateurs, mode TV, statistiques, succès, boutiques, jeux Windows.
