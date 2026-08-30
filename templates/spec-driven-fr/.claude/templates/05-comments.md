---
phase: 05-comments
slug: <SLUG>
status: drafted
author: <modèle constructeur / mode>
date: <AAAA-MM-JJ>
tree_state: uncommitted
---

# 05 · Échafaudage par commentaires — <SLUG>

> Des commentaires écrits dans les vrais fichiers source. Pas de logique, pas de
> signatures vides, pas de stubs `TODO: implement`. L'arbre reste vert et non
> commité jusqu'à la phase 06.
>
> Les commentaires ne sont pas le livrable. [Décalages](#décalages) l'est.

## Où sont allés les commentaires

| Tâche | Fichier | `ligne` | Type | Survit à 06 ? |
|-------|---------|---------|------|---------------|
| T<n> | `chemin` | | intention · invariant · chemin d'erreur · `SCAFFOLD` | oui / non |

Les commentaires `SCAFFOLD:` sont supprimés par la phase 06 — ils existent pour
guider l'implémentation, pas pour la décrire. Tout le reste demeure et est relu
comme de la documentation.

## Les commentaires

Cités pour que le contradicteur les lise sans ouvrir dix fichiers, et pour que la
relecture puisse comparer l'intention à ce qui a réellement été construit.

### `chemin/vers/fichier.ext`

```text
// <le bloc de commentaire, mot pour mot>
```

**Tâche.** T<n>
**Énonce.** pourquoi / ce qui doit être vrai — <une ligne>
**Survivrait à une réécriture du code en dessous ?** oui / non
<Si non, c'est une reformulation. Supprimez-le maintenant plutôt qu'en relecture.>

## Décalages

**La sortie qui compte.** Chaque endroit où le plan et les vrais fichiers se sont
contredits. Ne les résolvez pas en silence — une adaptation que personne ne voit
est une décision que personne n'a approuvée.

| # | Le plan disait | Le code fait en réalité | Sévérité | Résolution |
|---|----------------|-------------------------|----------|------------|
| M1 | `04-pseudocode.md` T<n> : <affirmation> | `file:line` : <réalité> | bloque 06 / change la forme / cosmétique | adapté ici / phase 04 marquée `stale` / question ouverte |

**Existe déjà.** <Fonctions, utilitaires ou comportements entiers que le plan
comptait écrire et qui sont déjà dans la base de code, avec `file:line`. Cette
ligne remplie, c'est cette phase qui se rentabilise.>

## Pseudo-code qui n'a pas pu devenir un commentaire

Si un bloc n'a pas pu être commenté sans nommer l'implémentation, la phase 04
était incomplète. Dites lequel — n'inventez pas ici la décision manquante.

| Bloc | Ce qui manquait | Action |
|------|-----------------|--------|
| T<n> étape <k> | | phase 04 → `stale` / question ouverte |

## Couverture par rapport à la phase 04

| Élément du pseudo-code | Commenté | Où |
|------------------------|----------|-----|
| Invariants | <n>/<n> | |
| Modes de défaillance | <n>/<n> | |
| Cas faux-silencieux | oui / non | |

<Un mode de défaillance sans commentaire n'aura pas de branche dans le code et
n'aura pas de test. Ce tableau est là où ça se rattrape.>

## État de l'arbre

```text
$ git diff --stat
<coller>
```

**Autre chose que des commentaires dans ce diff ?** non / <quoi, et pourquoi>

## Questions ouvertes

| # | Question | Bloque | Qui peut répondre |
|---|----------|--------|-------------------|
| Q<n> | | T<n> | |
