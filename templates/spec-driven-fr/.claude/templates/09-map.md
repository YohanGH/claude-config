---
phase: 09-map
slug: <SLUG>
status: drafted
author: <modèle constructeur / mode>
date: <AAAA-MM-JJ>
canonical_map: docs/architecture/map.md
---

# 09 · Carte — <SLUG>

> La carte canonique est `docs/architecture/map.md` et elle survit à cette spec.
> Ce fichier porte la **dérive** et les **preuves**.

## Dérive

Ce que ce changement a fait à la forme du projet. Si la carte canonique n'existait
pas avant cette exécution, dites-le — ce tableau est alors la carte entière.

| Changement | Élément | Avant | Après | Commit |
|------------|---------|-------|-------|--------|
| déplacé / ajouté / supprimé / renommé | `<module ou chemin>` | | | `<sha>` |

**Déjà de la fiction.** Les boîtes et les flèches que la carte précédente montrait
et qui n'avaient rien derrière *avant* ce changement. Les trouver est la chose la
plus précieuse que fait cette phase, et ça n'arrive que quand quelqu'un ouvre les
arêtes.

| Élément sur l'ancienne carte | Réalité | `file:line` | Action |
|------------------------------|---------|-------------|--------|
| | n'a jamais existé / supprimé en `<sha>` / renommé | | corrigé / supprimé |

## Le flux que ce changement a touché

De bout en bout, un seul flux. Pas tout le système.

```mermaid
flowchart LR
  A["<nœud — chemin/vers/module>"] -->|"<appel / HTTP / file>"| B["<nœud — chemin>"]
  B --> C["<nœud — chemin>"]
```

## Preuves des arêtes

Une flèche signifie un vrai import, appel, requête HTTP, message de file ou clé
étrangère. Une flèche dessinée parce qu'elle a du sens architecturalement est le
mensonge qu'un lecteur ne peut pas détecter.

| Arête | Type | Preuve | Vérifiée |
|-------|------|--------|----------|
| A → B | import / appel / HTTP / file / clé étrangère | `file:line` | oui / **sans preuve** |

<Toute ligne « sans preuve » : retirez la flèche, ou déplacez-la dans « Non
dessiné » avec une raison. Ne la livrez pas en trait plein.>

## Inventaire des nœuds

Une boîte sans répertoire derrière est un souhait.

| Nœud | Chemin | Possède | Surface publique |
|------|--------|---------|------------------|
| | `<répertoire>` | | |

## Non dessiné

| Laissé de côté | Pourquoi | Où c'est décrit à la place |
|----------------|----------|----------------------------|
| | trop loin de ce changement / déjà dans `<doc>` / pas encore stable | |

## Carte canonique mise à jour

| | |
|---|---|
| Fichier | `docs/architecture/map.md` |
| Commit | `<sha>` |
| Niveaux présents | contexte · modules · flux |
| Dernière mise à jour avant celle-ci | `<date>` par `<slug>` |

<Un long écart depuis la dernière mise à jour signifie que la carte a été
régénérée, pas maintenue. Dites-le — le tableau de dérive ci-dessus est alors
moins fiable qu'il n'en a l'air.>

## Péremption

| Partie de la carte | Devient fausse quand |
|--------------------|----------------------|
| | |

## Questions ouvertes

| # | Question | Bloque | Qui peut répondre |
|---|----------|--------|-------------------|
| Q<n> | | | |
