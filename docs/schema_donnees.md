# Schéma des données (brouillon à valider par l’équipe)

Proposition du gardien des données, avant tout code. **Toutes les données sont fictives** : le dépôt est public.

## Contexte proposé : un atelier de fonderie

- 3 presses de 3000 t : presse 1, presse 2, presse 3.
- 5 pièces : A, B, C, D, E.
- Production en 3 équipes de 8 h.

> Changement de sujet vu avec l’enseignant : la fonderie remplace les sous-ensembles électroniques de la « ligne 4 ».

## Nom d'un outil

`pièce` - `n° de carcasse` - `n° de jeu d'empreintes` - `nombre d'empreintes`

Exemple : `A-1-2-2` = pièce A, carcasse 1, jeu d'empreintes 2, 2 empreintes.

Le nom se calcule à partir de ces quatre colonnes : il n'est pas saisi à la main.

## Relations

```mermaid
erDiagram
    postes ||--o{ quarts : "a"
    pieces ||--o{ outils : "est moulée par"
    outils ||--o{ ofs : "sert à"
    quarts ||--o{ declarations : "contient"
    ofs ||--o{ declarations : "est produit dans"
    declarations ||--o{ rebuts : "a"
    motifs_rebut ||--o{ rebuts : "explique"
    quarts ||--o{ arrets : "subit"
    motifs_arret ||--o{ arrets : "explique"
```

## Tables

Chaque table a un `id`. Les colonnes `*_id` renvoient à une autre table. Toutes les dates sont en **UTC**.

| Table | Colonnes | Règles |
|---|---|---|
| `postes` | `nom`, `tonnage` | nom unique |
| `pieces` | `code` | code unique (A à E) |
| `outils` | `piece_id`, `numero_carcasse`, `numero_jeu_empreinte`, `nombre_empreintes` | les quatre ensemble sont uniques ; `nombre_empreintes` ≥ 1 |
| `ofs` | `numero`, `outil_id`, `temps_cycle_ideal_s`, `quantite_prevue` | temps de cycle > 0, pour une injection |
| `quarts` | `poste_id`, `equipe`, `debut`, `fin` | `fin` après `debut` ; un seul quart par presse à un instant donné |
| `declarations` | `quart_id`, `of_id`, `pieces_produites` | rebuts compris ; ≥ 0 |
| `motifs_rebut` | `libelle`, `famille` | famille : `defaut_fonderie` ou `demarrage` |
| `rebuts` | `declaration_id`, `motif_id`, `quantite` | total des rebuts ≤ pièces produites |
| `motifs_arret` | `libelle`, `categorie`, `planifie` | |
| `arrets` | `quart_id`, `motif_id`, `debut`, `fin` | `fin` après `debut` ; pas de chevauchement |

## Motifs de rebut (liste de départ)

| Famille | Motifs |
|---|---|
| Défaut de fonderie | porosité, retassure, manque de matière, reprise (soudure froide), bulle ou cloque, crique ou fissure, collage ou grippage, bavure, inclusion, déformation |
| Démarrage | pièce de démarrage (mise en température de l'outil) |

## Motifs d'arrêt (liste de départ)

| Motif | Catégorie | Planifié (réduit le temps requis) |
|---|---|---|
| Pause | pause | oui |
| Changement d'outil | changement de série | non |
| Panne presse | panne | non |
| Panne périphérique (robot, poteyage, four) | panne | non |
| Intervention sur l'outil (broche cassée, nettoyage) | panne | non |
| Préchauffage de l'outil | changement de série | à décider |
| Manque de métal | attente | non |
| Attente contrôle qualité | attente | non |
| Maintenance préventive | maintenance | à décider |

## Équipes (horaires à confirmer, heure de Paris)

| Équipe | Horaire |
|---|---|
| Matin | 06:00 à 14:00 |
| Après-midi | 14:00 à 22:00 |
| Nuit | 22:00 à 06:00 |

La nuit du 24 au 25 octobre 2026 dure 9 h (changement d'heure) : la durée se calcule à partir de `debut` et `fin`, jamais avec une constante de 480 minutes.

## Confidentialité

Aucun nom ni identifiant d'opérateur, dans aucune table. Pas de commentaire libre pour l'instant.

## Questions pour l'équipe

1. Les stories du socle (dont le jeu de démonstration à 6 postes) sont-elles à adapter aux 3 presses ?
2. Une presse = un « poste » ? Le jeu de démonstration prévu parle de 6 postes.
3. Quels sont les vrais horaires des équipes ?
4. Le préchauffage et la maintenance préventive sont-ils planifiés ?
5. Un OF peut-il changer d'outil ou de presse en cours de route ?
6. Les pièces de démarrage comptent-elles dans le taux de qualité ?
