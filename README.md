# Gestion financière scolaire — version Web 1.0.0

© 2026 Amadou Top — Développé par Amadou Top  
Support : topcours@gmail.com

## Architecture
- Frontend statique HTML/CSS/JavaScript, publiable sur GitHub Pages.
- Stockage local IndexedDB : les opérations sont conservées sur l'appareil.
- Synchronisation cloud facultative avec Supabase.
- PWA installable et cache des fichiers applicatifs.

## Mise en ligne GitHub Pages
1. Créez un dépôt GitHub, par exemple `gestion-financiere-scolaire`.
2. Décompressez le dossier et placez `index.html`, `app.js`, `styles.css`, `sw.js`, `manifest.webmanifest`, `assets/` et `supabase-schema.sql` à la racine du dépôt.
3. Sur GitHub : Settings > Pages.
4. Dans Build and deployment, choisissez `Deploy from a branch`.
5. Choisissez `main` et `/ (root)`, puis Save.
6. Attendez la publication. L'adresse sera du type `https://VOTRE-COMPTE.github.io/gestion-financiere-scolaire/`.

## Synchronisation Supabase
GitHub Pages ne fournit pas de base de données. Pour synchroniser plusieurs appareils :
1. Créez un projet Supabase.
2. Dans SQL Editor, exécutez `supabase-schema.sql`.
3. Copiez Project URL et la clé `anon` publique dans Paramètres > Synchronisation.
4. Testez la connexion puis utilisez Synchroniser.

**Important sécurité :** le frontend actuel est un prototype fonctionnel de synchronisation. Le schéma SQL fourni n'active volontairement aucune politique permissive. Il faut ajouter une authentification et des politiques RLS strictes avant d'y stocker des données nominatives d'élèves ou des données financières. Ne publiez jamais la clé `service_role` dans le code.

## Fonctionnalités disponibles
- Tableau de bord et calcul recettes/dépenses/solde.
- Informations établissement.
- Élèves et classes.
- Paiements partiels et reçus imprimables.
- Autres recettes et dépenses.
- Rapports imprimables en PDF via le navigateur.
- Export CSV.
- Sauvegarde/restauration JSON.
- Stockage local IndexedDB et cache PWA.
- Connexion et synchronisation Supabase facultative.

## Limites de cette première version
- Les reçus sont imprimés depuis le navigateur (choisir « Enregistrer au format PDF »).
- Export Excel natif XLSX et Word DOCX non encore intégré ; CSV est disponible et ouvrable dans Excel.
- Les données locales d'un navigateur ne se partagent pas automatiquement avec un autre appareil.
- La synchronisation est une première base technique : conflits simultanés, authentification multi-utilisateurs, isolation par établissement et résolution des suppressions doivent être renforcés avant production.
- Le stockage local du navigateur peut être effacé par l'utilisateur ; faites des sauvegardes régulières.

## Tests recommandés
1. Créer un élève.
2. Enregistrer plusieurs paiements pour cet élève.
3. Vérifier le reste à payer.
4. Enregistrer une recette et une dépense.
5. Vérifier le solde.
6. Exporter puis restaurer une sauvegarde sur un profil de test.
7. Tester sur Android et Windows.
8. Tester le mode hors ligne après un premier chargement.

## Identité
GESTION FINANCIÈRE SCOLAIRE — Version 1.0.0  
© 2026 Amadou Top — topcours@gmail.com
