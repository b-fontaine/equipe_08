# Glossaire métier (équipe n° 8 — thème B : TRS)

Ce glossaire pose les définitions communes utilisées dans les scénarios, le modèle de données et le code du projet. Toutes les données du dépôt sont fictives.

## Termes de la disponibilité (story 4)

- **Poste (presse)** : Équipement de production sur lequel sont planifiés les quarts et mesuré le TRS (`presse 1`, `presse 2`, `presse 3` : une presse correspond à un poste).
- **Quart** : Plage horaire de production sur un poste (équipes Matin `05:00–13:00`, Après-midi `13:00–21:00`, Nuit `21:00–05:00` en heure de Paris), définie par un horodatage de début et un horodatage de fin stockés en **UTC**. Sa durée d'ouverture réelle est `fin - debut`, sans constante fixe de 480 minutes (par exemple, la nuit du changement d'heure du 24 au 25 octobre 2026 dure 540 minutes).
- **Arrêt** : Interruption déclarée sur un quart, bornée par un début et une fin en UTC et rattachée à une catégorie. Un arrêt qui dépasse les bornes du quart est **tronqué** à l'intersection avec le quart.
  - **Arrêt planifié** : arrêt prévu (ex. pause, maintenance préventive, préchauffage de l'outil) qui réduit le **temps requis**.
  - **Arrêt non planifié** : arrêt subi ou imprévu (ex. panne, changement d'outil/série, manque de métal, attente contrôle qualité) qui réduit le **temps de marche**.
- **Temps requis** : Temps d'ouverture du quart diminué de la durée des **arrêts planifiés** (ex. `480 - 30 = 450` minutes).
- **Temps de marche** : **Temps requis** diminué de la durée des **arrêts non planifiés** (ex. `450 - 45 - 15 = 390` minutes).
- **Disponibilité** : Part du temps requis pendant laquelle le poste a effectivement tourné : `(temps de marche / temps requis) × 100`, affichée en pourcentage à une décimale (ex. `86,7 %`, `93,8 %`, `100,0 %`). Si le temps requis vaut `0`, l'indicateur est non calculable.
