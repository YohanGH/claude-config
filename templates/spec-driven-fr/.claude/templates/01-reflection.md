---
phase: 01-reflection
slug: <SLUG>
status: drafted
author: <modèle constructeur / mode>
date: <AAAA-MM-JJ>
---

# 01 · Réflexion — <SLUG>

> La phase 01 n'écrit aucun code et ne propose aucun design. Elle établit que le
> problème est réel, qu'il n'est pas déjà résolu, et énonce ce qui prouverait que
> c'est la mauvaise chose à construire.

## Le problème

<Un paragraphe. Le problème, pas le symptôme, pas la demande de fonctionnalité.>

**Preuve.** Citez-la — vous n'avez pas le droit de l'affirmer sans preuve.

| Ce qui a été observé | Où | Source |
|----------------------|-----|--------|
| <cas en échec, ligne de log, comportement utilisateur, phrase du ticket> | `file:line` / ticket / incident | |

**Symptôme contre problème.** <Ce que quelqu'un a signalé, et ce qu'il y a
réellement en dessous. Si c'est la même chose, dites-le — parfois c'est le cas.>

## Est-ce que ça existe déjà ?

La sortie la plus précieuse de cette phase quand la réponse est oui.

| Vérifié | Comment | Résultat |
|---------|---------|----------|
| Implémentation existante | `Grep <nom du domaine>` | |
| Motif jumeau ailleurs | | |
| Tentative précédente | `git log -S"<symbole>"` | |
| Code abandonné / mort | | |

## Contraintes qui décident du design

Uniquement celles qui **éliminent une option**. Une liste de tout ce qui est vrai
du système appartient à la phase 02.

| Contrainte | Dure ou souple | Élimine |
|------------|----------------|---------|
| | | |

## Options

Au moins trois, dont *ne rien faire* et *la plus petite chose qui supprime le
symptôme*. Si une option est manifestement la bonne, ce tableau a été écrit à
rebours depuis la conclusion — recommencez.

### Option A — <nom>

**Ce que c'est.** <deux lignes>
**Coût.** <effort, risque, ce que ça verrouille>
**Renonce à.** <ce qu'on n'a plus>

### Option B — <nom>

**Ce que c'est.**
**Coût.**
**Renonce à.**

### Option C — ne rien faire

**Ce que c'est.** Laisser tel quel. <Ce qui se passe alors, concrètement.>
**Coût.** <Le coût récurrent du statu quo — c'est ce que les autres options
doivent battre.>
**Renonce à.**

## Direction choisie

**<Option X>**, parce que <la contrainte ou la preuve qui l'a imposée — pas la
préférence>.

**Ce à quoi ça nous engage.** <La porte que ça ferme. Dites-le maintenant, tant
que c'est bon marché.>

## Ce qui rendrait ce build faux

Des conditions vérifiables — un nombre, un comportement, un fait que quelqu'un
pourrait vérifier aujourd'hui. « S'il s'avère que les utilisateurs veulent X »
n'est pas vérifiable.

| Si ceci est vrai | Alors | Comment vérifier |
|------------------|-------|------------------|
| | la direction choisie est mauvaise | |
| | le problème ne vaut pas la peine d'être résolu | |

## Non-objectifs

Consignés pour que la phase 02 ne les analyse pas et que la relecture n'y lise
pas des oublis.

| Pas fait | Pourquoi | À reconsidérer quand |
|----------|----------|----------------------|
| | | |

## Questions ouvertes

Les questions qui changent ce qui sera construit. Chacune bloque cette phase
jusqu'à ce qu'un humain y réponde. Une hypothèse n'est pas une réponse — si vous
avez supposé, déplacez la ligne dans les Décisions et écrivez la raison.

| # | Question | Pourquoi ça change le build | Qui peut répondre |
|---|----------|-----------------------------|-------------------|
| Q1 | | | |

## Décisions prises dans cette phase

Recopiées dans `INDEX.md` → Décisions en vigueur, et journalisées.

| Décision | Raison | Alternative écartée |
|----------|--------|---------------------|
| | | |
