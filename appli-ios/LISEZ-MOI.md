# Appli iPhone de SQUAD LOCK (essai)

Coquille Capacitor 9 : elle ouvre le vrai site (https://projet-meca.vercel.app/) en plein écran, et l'iPhone ne la fait jamais basculer (verticale seulement, iPhone seulement).
Les mises à jour du jeu passent toujours par le site : l'appli n'est à refaire que pour elle-même (icône, nom, exigence d'Apple).

- `capacitor.config.json` : nom, identifiant (com.bivite.squadlock), adresse du jeu.
- `ios/App` : projet Xcode (Info.plist : UISupportedInterfaceOrientations = Portrait seulement).
- `www/index.html` : page affichée si internet manque.
- `essai/` : test d'interface (XcodeGen) qui tourne l'iPhone simulé devant Safari puis devant l'appli.
- `.github/workflows/appli-ios.yml` (racine du dépôt) : fabrication sur un Mac de GitHub + essai ; captures et vidéo poussées dans `resultats/run-N/`.
