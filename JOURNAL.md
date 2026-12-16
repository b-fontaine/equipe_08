# Journal de l'équipe

Ce fichier garde la mémoire du projet : où l'on en est, ce que l'on a décidé et ce que l'on a appris. Il est écrit pour quelqu'un qui aurait tout oublié : vous dans quelques semaines, ou un coéquipier absent. Le gardien du harnais le tient à jour. Aucun nom complet, aucune adresse, aucune donnée réelle : le dépôt est public.

## État courant (16/12/2026, fin de séance)
- Où on en est : équipe n° 8, thème B (TRS), sujet **fonderie fictive** (3 presses = 3 postes, pièces A à E, équipes 05:00-13:00, 13:00-21:00 et 21:00-05:00, heure de Paris). CI complète active (PR n° 8), appli publiée sur https://b-fontaine.github.io/equipe_08/ (encore l'exemple du dé). Schéma des données (PR n° 9 et 14), glossaire (PR n° 11 et 15) et fiche de conformité (PR n° 12) fusionnés.
- Story 4 (disponibilité) : PR n° 13 **verte**, en attente d'une nouvelle relecture du code avant fusion (les approbations existantes datent d'avant le code). Elle contient les 3 scénarios d'acceptation, la règle, un rangement provisoire en mémoire, le cas d'usage, le Cubit et l'écran : 132 tests au vert.
- Prochaine étape : relire et fusionner la PR n° 13 (briandnoe-png ou Dilarty, pas l’auteur du code) ; relire la PR n° 16 (critères de la story 4 dans `PROJET.md`) ; rendre l'écran de disponibilité accessible depuis l'appli ; remplacer le rangement en mémoire par des tables drift (Dilarty).
- En attente de l'enseignant : rendre obligatoires les contrôles `analyse-et-tests`, `securite` et `site-web` sur `main` (point 3 de l'atelier de la séance 4). D'ici là, ne jamais fusionner une PR rouge.
- Commandes clés : flutter pub get · dart run build_runner build --delete-conflicting-outputs · flutter test · flutter run -d chrome.
- Décisions : stories 4, 1 et 2 pour commencer (détail dans `PROJET.md`).
- Reste à faire : écran accessible et tables drift pour la story 4, scénario de la nuit du changement d'heure (540 min), stories 1 et 2, énoncé à partager.

## Décisions et apprentissages

Une entrée par décision ou par apprentissage : date, ce qui a été décidé ou appris, pourquoi.

- 04/12/2026 : poste de LaVaDrouille-step prêt (Flutter 3.50.1). 108 tests au vert, analyse sans erreur, appli d'exemple lancée. Prochaine étape : répartir les rôles, choisir les stories, commencer la disponibilité.
- 04/12/2026 : les rôles de l'équipe (briandnoe-png, Dilarty, LaVaDrouille-step, Antoinecarpentier622) ont bien été validés (PR #2).
- 16/12/2026 : CI complète de la séance 4 activée (PR #8) : analyse et tests avec couverture, recherche de dépendances vulnérables et de secrets, build web, publication sur GitHub Pages depuis `main`. Les 4 contrôles sont verts. `.github/CODEOWNERS` demande la relecture de briandnoe-png et LaVaDrouille-step sur `test/acceptance/`, pour que les cas d'acceptation restent écrits par des humains.
- 16/12/2026 : Dilarty propose de passer à une fonderie fictive (3 presses de 3000 t, pièces A à E, 3 équipes de 8 h), après échange avec l'enseignant, avec un brouillon de schéma dans `docs/schema_donnees.md`. À valider en équipe dans la PR #9 ; les questions ouvertes sont listées dans l'issue n° 5. Appris : avec plusieurs empreintes par outil, un cycle sort plusieurs pièces, la règle de performance devra en tenir compte.
- 16/12/2026 : sujet fonderie validé (PR #9 et #14) : 1 presse = 1 poste ; équipes 05:00-13:00, 13:00-21:00, 21:00-05:00 ; préchauffage et maintenance préventive comptés comme arrêts planifiés ; un OF peut être réparti sur plusieurs presses ; les pièces de démarrage sont des rebuts. Glossaire (PR #11 et #15) et fiche de conformité (PR #12) fusionnés. Reste à confirmer avec l'enseignant : jeu de démonstration à 3 presses au lieu de 6 postes.
- 16/12/2026 : contrôle du site publié (point 5 de l'atelier) : aucun secret, aucune adresse électronique, aucun nom ni chemin local dans le bundle web ; seul asset, un shader de Flutter. À refaire quand le jeu de démonstration sera publié.
- 16/12/2026 : scénarios de la disponibilité écrits par briandnoe-png (PR #13), relus par LaVaDrouille-step (CODEOWNERS), puis horaire du scénario 2 aligné sur les nouvelles équipes (05:00-13:00, panne de 12:30 à 13:30, toujours 93,8 %). Appris : une PR de scénarios est rouge exprès tant que le code n'existe pas, et ne se fusionne pas dans cet état.
- 16/12/2026 : story 4 codée en test d'abord par LaVaDrouille-step avec l'agent, sur la branche de la PR #13 : règle `calculerDisponibilite` (durée réelle en UTC, arrêts tronqués aux bornes du quart, « non calculable » si le temps requis est nul, nuit à 540 min), puis rangement provisoire en mémoire, cas d'usage, Cubit, écran et étapes des scénarios. Choix : un rangement en mémoire derrière le contrat `QuartsRepository`, pour ne pas empiéter sur les tables drift tenues par Dilarty. Aucun test existant modifié, `test/acceptance/` non touché par l'agent.
- 16/12/2026 : appris (remarque de l'enseignant) : faire tester par la CI coûte de l'argent dans un cas réel (minutes de machine facturées sur un dépôt privé) ; 16 passages ce matin, environ 72 minutes de machine. Méthode adoptée : tout vérifier en local (format, analyse, tests), commits en local, puis un seul envoi ; la CI confirme au lieu de découvrir les erreurs. Résultat : la PR #13 est passée au vert en un seul passage. Question à poser à l'enseignant : peut-on éviter de lancer toute la CI sur les PR qui ne touchent que des documents ?
- 16/12/2026 : appris : une approbation donnée sur une PR n'est pas annulée quand on y ajoute du code ensuite ; il faut redemander une relecture avant de fusionner.

