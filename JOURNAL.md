# Journal de l'équipe

Ce fichier garde la mémoire du projet : où l'on en est, ce que l'on a décidé et ce que l'on a appris. Il est écrit pour quelqu'un qui aurait tout oublié : vous dans quelques semaines, ou un coéquipier absent. Le gardien du harnais le tient à jour. Aucun nom complet, aucune adresse, aucune donnée réelle : le dépôt est public.

## État courant (16/12/2026)
- Où on en est : équipe n° 8, thème B (TRS). CI complète active (PR n° 8) et appli publiée sur https://b-fontaine.github.io/equipe_08/ (encore l'exemple du dé). Changement de sujet proposé (fonderie à 3 presses) et brouillon du schéma des données sur la branche `docs/schema-donnees`, en attente de PR.
- Prochaine étape : PR du schéma et réponses à ses questions, puis scénarios et règle de disponibilité (story 4). Répartition détaillée dans l'issue n° 5 (point du 16/12).
- Commandes clés : flutter pub get · dart run build_runner build --delete-conflicting-outputs · flutter test · flutter run -d chrome.
- Décisions : stories 4, 1 et 2 pour commencer (détail dans `PROJET.md`).
- Reste à faire : valider le sujet fonderie et le schéma, scénarios de disponibilité, fiche de conformité, énoncé à partager.

## Décisions et apprentissages

Une entrée par décision ou par apprentissage : date, ce qui a été décidé ou appris, pourquoi.

- 04/12/2026 : poste de LaVaDrouille-step prêt (Flutter 3.50.1). 108 tests au vert, analyse sans erreur, appli d'exemple lancée. Prochaine étape : répartir les rôles, choisir les stories, commencer la disponibilité.
- 04/12/2026 : les rôles de l'équipe (briandnoe-png, Dilarty, LaVaDrouille-step, Antoinecarpentier622) ont bien été validés (PR #2).
- 16/12/2026 : CI complète de la séance 4 activée (PR #8) : analyse et tests avec couverture, recherche de dépendances vulnérables et de secrets, build web, publication sur GitHub Pages depuis `main`. Les 4 contrôles sont verts. `.github/CODEOWNERS` demande la relecture de briandnoe-png et LaVaDrouille-step sur `test/acceptance/`, pour que les cas d'acceptation restent écrits par des humains.
- 16/12/2026 : Dilarty propose de passer à une fonderie fictive (3 presses de 3000 t, pièces A à E, 3 équipes de 8 h), après échange avec l'enseignant, avec un brouillon de schéma dans `docs/schema_donnees.md`. À valider en équipe par une PR ; les questions ouvertes sont listées dans l'issue n° 5. Appris : avec plusieurs empreintes par outil, un cycle sort plusieurs pièces, la règle de performance devra en tenir compte.

