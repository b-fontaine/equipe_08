# Fiche de conformité : Le TRS des presses de fonderie (ex-ligne 4, brouillon)
Équipe n° 8 (identifiants GitHub : @Antoinecarpentier622, @briandnoe-png, @Dilarty, @LaVaDrouille-step) · Thème : B · Version : 0.1 (brouillon) · Date : 16/12/2026
(Dépôt public : aucun nom civil, aucune adresse de courriel dans cette fiche.)

1. Finalité (une phrase) :
   Calculer de manière uniforme le Taux de Rendement Synthétique (TRS) et sa décomposition (disponibilité, performance, qualité) par poste/presse et par quart pour une campagne de mesure, uniquement à partir de données fictives et sans jamais évaluer une personne.

2. Données traitées (liste ; réelles ou fictives ; sensibles oui/non) :
   Toutes les données sont **fictives** et **non sensibles** (aucune donnée réelle d'entreprise, aucune donnée personnelle) :
   - Données de production fictives (modèle fonderie proposé par `@Dilarty` dans `docs/schema_donnees.md` sur la branche `docs/schema-donnees`) : 3 presses de 3000 t (`postes`), 5 pièces A–E (`pieces`), `outils`, ordres de fabrication (`ofs`), `quarts` (horodatages en UTC, 3 équipes de 8 h), `declarations` de production, `rebuts` et `motifs_rebut`, `arrets` (début/fin en UTC) et `motifs_arret`, jeu de démonstration à graine fixe et fichiers CSV d'essai.
   - Compte simulé en mémoire uniquement : un rôle fictif (`responsable` ou `operateur`, en remplacement de `meneur`/`joueur` du squelette) et un pseudonyme fictif (ex. `pseudo-demo-1`).
   - Vérification du schéma proposé par `@Dilarty` (`docs/schema_donnees.md`) : aucune des 10 tables ne contient de nom, de prénom ni d'identifiant d'opérateur, et aucun champ de commentaire libre n'est prévu.

3. Personnes concernées (qui ? combien ?) :
   Aucune personne physique réelle dans les données métier (0 personne réelle). L'application simule uniquement des rôles génériques (`responsable`, `operateur`) dans un cadre pédagogique. Les membres de l'équipe n'apparaissent sur le dépôt public que par leur identifiant GitHub.

4. Base légale ou justification (art. 6 RGPD) / justification « données fictives » :
   Hors champ d'application du RGPD pour les données de l'outil, car toutes les données (jeu de démonstration, CSV de test, rôles simulés) sont **exclusivement fictives** et ne permettent d'identifier aucune personne réelle.
   Une éventuelle mise en usage réelle nécessiterait une base légale conforme à l'art. 6 du RGPD, une nouvelle fiche de conformité, une nouvelle validation du RSSI et l'information-consultation du CSE.

5. Durée de conservation et date de suppression :
   Durée limitée à la campagne de mesure pédagogique (un trimestre / durée du projet). En fin de campagne : export CSV des résultats fictifs, archivage du dépôt GitHub et arrêt de l'application publiée. Les données stockées localement dans le navigateur peuvent être supprimées à tout moment par l'utilisateur (*Effacer les données du site*).

6. Hébergement et sous-traitants (ex. : build web publié sur GitHub Pages, public, données fictives uniquement ; stockage local drift/SQLite non chiffré dans l'application ; dont le fournisseur de modèle d'IA ; pays) :
   - **Code source et hébergement web** : GitHub et GitHub Pages (GitHub, Inc., États-Unis) ; dépôt et build web **publics**, données fictives uniquement. La CI complète activée par la PR #8 (`.github/workflows/ci.yml`) embarque le moteur de rendu (CanvasKit) via `--no-web-resources-cdn` afin d'éviter les requêtes tierces vers `www.gstatic.com` et publie depuis `main` (une fois *Settings → Pages → Source: GitHub Actions* activé).
   - **Stockage côté client** : base locale SQLite/IndexedDB dans le navigateur via `drift` et `sqlite3.wasm`, **non chiffrée**.
   - **Développement assisté par IA** : fournisseurs de modèles d'IA utilisés sur les postes de développement (sans impact sur l'application exécutée par l'utilisateur).

7. Ce qui part dans les prompts (rien de personnel : confirmer) :
   Confirmé : **aucune donnée personnelle, aucun nom civil, aucun mot de passe, aucun fichier `.env` ni aucune donnée réelle d'usine** n'est envoyé dans les prompts. Seul le code du dépôt public et des exemples fictifs sont utilisés, avec blocage technique de la lecture de `.env*` par les garde-fous (`.claude/settings.json` et `.agents/hooks.json`).

8. Décision automatisée (art. 22) ? Humain dans la boucle (qui ?) :
   Non. L'outil ne prend aucune décision individuelle automatisée (art. 22 RGPD) : il calcule uniquement des indicateurs techniques agrégés **par poste et par quart** (jamais par personne) pour aider l'utilisateur jouant le rôle `responsable` à analyser la production.

9. Rôle AI Act : fournisseur ou déployeur ? (justification) :
   Non applicable pour l'application livrée, qui n'embarque aucun composant d'IA (l'équipe est simplement utilisatrice d'outils d'aide au développement pendant la phase de code).
   Classement AI Act, une case : [x] hors champ  [ ] minimal  [ ] obligations de transparence (art. 50)  [ ] haut risque  [ ] interdit
   Justification (commencer par : est-ce un système d'IA au sens de l'art. 3, point 1 ?) : Non, l'application n'est **pas un système d'IA au sens de l'art. 3, point 1** de l'AI Act : elle n'effectue aucune inférence ni apprentissage automatique, et applique uniquement des formules arithmétiques déterministes (disponibilité, performance, qualité, TRS).

10. Droits : comment une personne accède, corrige, efface ses données :
    Sans objet pour des personnes réelles puisque toutes les données sont fictives. L'utilisateur peut consulter, corriger ou supprimer les données locales de démonstration via l'application (story S1) ou effacer toute la base locale dans les paramètres du navigateur. En cas d'ajout accidentel d'une donnée personnelle dans le dépôt public, celle-ci doit être retirée immédiatement (et signalée à l'enseignant/RSSI si un nettoyage d'historique Git est nécessaire).

11. Mesures (minimisation, pseudonymes, accès par rôle, journaux sans données personnelles, tests d'autorisation ; contrôles de l'import CSV via file_picker : taille max, rejet motivé, pas de donnée réelle) :
    - **Minimisation et anonymisation** : aucun nom ni identifiant d'opérateur dans les tables métier (vérifié sur `docs/schema_donnees.md`), absence de champ commentaire libre dans le schéma actuel, agrégation uniquement par poste et par quart.
    - **Contrôle d'accès par rôle (S2)** : vérification des permissions dans la couche `domain` via la garde `RequireRole` (`responsable` vs `operateur`), accompagnée de tests unitaires de refus.
    - **Import CSV via `file_picker` (S5)** : contrôle prévu de la taille maximale du fichier, validation stricte du format et des colonnes, rejet motivé des lignes invalides et refus de toute donnée réelle/nominative.
    - **Hygiène du dépôt et CI** : garde-fous agents (`.claude/settings.json`, `.agents/hooks.json`), relecture obligatoire par PR avec `.github/CODEOWNERS` sur `/test/acceptance/` (`@briandnoe-png` et `@LaVaDrouille-step`), et contrôles automatiques actifs dans `.github/workflows/ci.yml` (`osv-scanner` pour les dépendances vulnérables et `gitleaks` pour la détection de secrets, activés via la PR #8).

12. Risques résiduels et limites d'usage (« n'utilisez pas cet outil pour... ») :
    - **N'utilisez pas cet outil** avec de vraies données d'usine, de clients ou de salariés : le code, l'historique Git et le site web publié sont publics, et la base navigateur est non chiffrée.
    - **N'utilisez pas cet outil** pour évaluer, noter ou comparer des opérateurs.
    - **N'utilisez pas cet outil** comme système de pilotage temps réel (MES) ni comme outil sécurisé par authentification : le sélecteur de rôle est une simulation sans mot de passe.

13. Validation RSSI (rôle : enseignant simulant le RSSI, ou RSSI de l'établissement ; pas de nom) :
    À compléter lors de la validation RSSI : date, décision (`go` / `go sous conditions` / `no-go`), conditions.

## Questions pour le RSSI (à poser lors de la revue)

1. **Suppression du champ de commentaire libre sur les arrêts** : `PROJET.md` mentionne une consigne « aucun nom dans le commentaire d'arrêt », mais le brouillon `docs/schema_donnees.md` propose de ne prévoir aucun champ de commentaire libre. Confirmez-vous que supprimer complètement le champ commentaire libre est préférable pour éviter tout risque de saisie nominative ?
2. **Contrôles attendus sur l'import CSV (`file_picker`, S5)** : quelle taille maximale de fichier CSV (ex. 1 Mo ou 5 Mo) et quels contrôles de rejet attendez-vous pour valider la conformité de l'import ?
3. **Évolution du contexte métier (fonderie vs ligne 4)** : le schéma de données proposé adapte l'atelier vers une fonderie (3 presses, pièces A–E). Y a-t-il des précautions particulières à documenter si l'équipe aligne `PROJET.md` et le jeu de démonstration (3 presses vs 6 postes) ?
4. **Publication GitHub Pages et requêtes tierces** : le recours à `--no-web-resources-cdn` dans le build web suffit-il pour considérer qu'il n'y a aucun appel vers des CDN tiers (comme `www.gstatic.com`), en dehors de l'hébergement GitHub Pages ?
