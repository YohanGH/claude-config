---
phase: 03-tasks
slug: <SLUG>
status: drafted
author: <modèle constructeur / mode>
date: <AAAA-MM-JJ>
---

# 03 · Tâches — <SLUG>

> Dérivées de la carte d'impact de `02-analysis.md`, pas de la réflexion.
> Les identifiants `T1..Tn` sont permanents : toutes les phases suivantes, les
> pieds de commit et les lignes du récapitulatif les référencent. Ne les
> renumérotez jamais. Une tâche abandonnée garde son identifiant et est marquée
> abandonnée.

## Ordre

**Première tâche : <T?>**, parce que <ce qu'elle prouve ou réfute>. Si elle
échoue, le design de `01-reflection.md` est faux et on aura dépensé une tâche pour
le découvrir.

<Deux lignes sur le principe d'ordonnancement. Si l'ordre est « le plus facile
d'abord », dites-le et justifiez-le — ordonner par confort cache le risque
derrière des jours de travail.>

## Les tâches

| Id | Tâche | Finie quand (observable) | Phase propriétaire | Dépend de | Est. |
|----|-------|--------------------------|--------------------|-----------|------|
| T1 | | `<nom du test>` passe / `<commande>` affiche `<x>` / `file:line` existe | 06 | — | ~<n> lignes |
| T2 | | | 06 | T1 | |
| T3 | <chemin de bout en bout> | | 07 | T2 | |
| T4 | <surface de doc> | | 08 | T2 | |
| T5 | <diagramme / carte> | | 09 | T2 | |

Phase propriétaire : `06` implémentation **et ses tests unitaires** · `07`
bout-en-bout et trous de couverture · `08` doc · `09` carte.

Deux règles sur ce tableau :

- Une condition de fin qui reformule la tâche (« X est implémenté ») n'est pas une
  condition de fin.
- Une tâche `06` porte ses propres tests unitaires. Ne créez pas une ligne `07`
  séparée pour « écrire les tests unitaires de T1 » — cette ligne est le symptôme
  d'une T1 qui n'a pas été finie.

## Dépendances

Uniquement les vraies — deux tâches qui touchent le même fichier ne sont pas
dépendantes ; une qui lit ce que l'autre écrit, si.

| Tâche | Bloquée par | Nature de la dépendance |
|-------|-------------|-------------------------|
| | | donnée / contrat / ordonnancement / migration |

## Découpages

| D'origine | Découpée en | Pourquoi |
|-----------|-------------|----------|
| | | |

**N'a pas été découpée.** <La tâche, et pourquoi elle est réellement atomique —
un fichier généré, un renommage mécanique. Différent d'avoir renoncé à essayer.>

## Chemin d'abandon

Si on s'arrête après chaque tâche, dans quel état est le dépôt ?

| Arrêt après | État du dépôt | Livrable ? | Nettoyage nécessaire |
|-------------|---------------|------------|----------------------|
| T1 | | oui / non | |
| T2 | | | |

<Si une ligne dit « non », dites ce qui la rendrait « oui ». Un plan dont le
milieu n'est pas livrable doit être fini sous pression, et c'est de là que
viennent les raccourcis.>

## Pas des tâches

Les choses qui ressemblent à du travail dans ce changement et n'en font pas
partie.

| Ressemble à une tâche | Pourquoi ça n'en est pas une | Où c'est parti |
|-----------------------|------------------------------|----------------|
| | | non-objectif / ticket de suite / existe déjà |

## Estimation

| | |
|---|---|
| Tâches | <n> |
| Estimation totale | ~<N> lignes |
| Estimation de la phase 02 | ~<N> lignes |
| Divergence | <si les deux diffèrent de plus de ~30 %, expliquez laquelle est fausse> |

## Questions ouvertes

| # | Question | Bloque | Qui peut répondre |
|---|----------|--------|-------------------|
| Q<n> | | T<n> | |
