---
phase: 06-implementation
slug: <SLUG>
status: drafted
author: <modèle constructeur / mode>
date: <AAAA-MM-JJ>
base_sha: <sha depuis lequel cette branche a démarré>
---

# 06 · Implémentation — <SLUG>

> Rempli **par tâche, au fur et à mesure** — pas à la fin. Un compte rendu écrit
> de mémoire après coup est de la fiction, et c'est la fiction dont le
> récapitulatif hériterait.

## Tâches

| Id | Commit | État | Preuve de la condition de fin | A dévié |
|----|--------|------|-------------------------------|---------|
| T1 | `<sha>` | vert / bloquée / abandonnée | `<nom du test>` passe · `<commande>` → `<sortie>` | non / D<n> |
| T2 | | | | |

L'état est `vert` uniquement si les vérifications ont tourné et sont passées sur
ce commit. Pas « devrait passer ». Pas « passe en local sauf ». Si un test a été
affaibli, sauté ou supprimé pour atteindre le vert, ce n'est pas du vert — c'est
une tâche bloquée avec une note.

## Écarts par rapport au plan

La section pour laquelle ce fichier existe. Une divergence silencieuse, c'est
comme ça qu'un pipeline devient du théâtre.

### D1 · T<n> · <une ligne>

**Le plan disait.** `04-pseudocode.md` T<n> étape <k> : <citation>
**Réalité.** `file:line` — <ce qu'il en est réellement>
**Retenu.** <ce que vous avez fait à la place>
**Coût.** <ce à quoi ça renonce, ou ce que ça reporte>
**Artefact mis à jour.** `04-pseudocode.md` → <oui, comment> · entrée `JOURNAL.md` du `<date>`

## Tests unitaires écrits

Une ligne par tâche. Une tâche sans ligne de test est une tâche qui n'est pas
finie.

| Tâche | Test | Couvre | Mode de défaillance de 04 |
|-------|------|--------|---------------------------|
| T<n> | `<nom du test>` (`file:line`) | chemin heureux / borne / erreur | F<n> · faux-silencieux |

**Faux-silencieux couvert ?** oui / non — <si non, nommez la tâche à laquelle il
appartient. C'est celui-là qu'il ne faut pas reporter à la phase 07.>

## Couverture des modes de défaillance de la phase 04

| Mode de défaillance (04) | Branche dans le code | Test | Notes |
|--------------------------|----------------------|------|-------|
| | `file:line` | `<nom>` | |

<Toute ligne sans branche signifie que le code atteindra ce cas et fera quelque
chose d'indéfini. Toute ligne sans test signifie que personne ne remarquera quand
ça cessera de marcher.>

## Échafaudage retiré

```text
$ grep -rn "SCAFFOLD:" <chemins>
<coller — doit être vide>
```

## Vérifications

Sortie réelle, collée. Pas un résumé, pas « tout est vert ».

```text
$ .claude/scripts/checks.sh
<coller>
```

| Vérification | Résultat | Sur le commit |
|--------------|----------|---------------|
| format | pass / fail / **skip** | `<sha>` |
| lint | | |
| typecheck | | |
| tests unitaires | | |

Une ligne `skip` signifie qu'aucune commande n'est configurée pour cette
vérification — lancez `/spec-init`. Sauté n'est pas passé, et une tâche dont les
tests sont sautés n'est pas verte.

## Bloqué

| Tâche | Ce qui la bloque | Ce qui a été essayé | Besoin |
|-------|------------------|---------------------|--------|
| T<n> | | | décision / accès / correction en amont |

## Pas fait

| Prévu | Pourquoi non | Où c'est parti |
|-------|--------------|----------------|
| T<n> | | abandonné avec raison / suite à donner / phase 07 |

## Questions ouvertes

| # | Question | Bloque | Qui peut répondre |
|---|----------|--------|-------------------|
| Q<n> | | | |
