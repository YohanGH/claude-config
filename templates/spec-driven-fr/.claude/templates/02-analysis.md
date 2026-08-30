---
phase: 02-analysis
slug: <SLUG>
status: drafted
author: <modèle constructeur / mode>
date: <AAAA-MM-JJ>
verified_against: <sha git>
---

# 02 · Analyse — <SLUG>

> La réalité, pas le plan. Chaque affirmation ci-dessous est un `file:line`
> vérifié, ou elle est listée sous [Non vérifié](#non-vérifié). Il n'y a pas de
> troisième catégorie.
>
> Direction analysée : <l'option choisie dans `01-reflection.md`>

## Points d'entrée

Là où le changement commence. Lisez-les, eux et leurs tests, avant tout le reste.

| Point d'entrée | `file:line` | Ses tests | Contrat que les tests énoncent |
|----------------|-------------|-----------|--------------------------------|
| | | | |

**Écart entre l'énoncé et le réel.** <Là où les tests décrivent un contrat que le
code n'honore pas, ou l'inverse. Cet écart est un constat, pas un détail.>

## Carte d'impact

Une ligne par symbole qui sera touché.

| Symbole | `file:line` | Appelants | Tests | Contrats | Jumeaux |
|---------|-------------|-----------|-------|----------|---------|
| | | | | | |

**Jumeaux.** <Le même motif implémenté ailleurs. Si ce tableau est vide, dites
comment vous les avez cherchés — une case jumeaux vide est généralement une
recherche qui n'a pas eu lieu, pas une absence.>

## Références dynamiques

Ce qu'aucun compilateur et aucun renommage ne fera apparaître.

| Type | Valeur | `file:line` | Casse si |
|------|--------|-------------|----------|
| clé en chaîne / jeton DI / route / événement / flag / réflexion | | | |

## Contrats à risque

Tout ce qui a un consommateur en dehors de ce diff.

| Contrat | Type | Consommateur | Cassant ? | Migration nécessaire |
|---------|------|--------------|-----------|----------------------|
| | HTTP · type partagé · colonne en base · payload de file · clé de config · variable d'env | | oui/non | |

## Historique

`git log -S"<symbole>"` — le dernier changement nomme généralement la contrainte
que la réflexion a oubliée.

| Symbole | Dernier changement | Date | Contrainte qu'il nomme |
|---------|--------------------|------|------------------------|
| | `<sha>` <sujet> | | |

## Rayon d'impact

<Cinq lignes. Ce qui casse, où, et comment ça se manifesterait — un test en échec,
une 500, une valeur fausse en silence, une migration qui verrouille une table.>

## Délibérément pas modifié

Consigné pour que la relecture n'y lise pas des oublis.

| Code | `file:line` | Pourquoi non | À reconsidérer quand |
|------|-------------|--------------|----------------------|
| | | | |

## Estimation de taille

| | |
|---|---|
| Fichiers touchés | |
| Diff estimé | ~<N> lignes |
| Au-delà de ~400 lignes ? | oui / non |

**Découpage proposé.** <Si au-delà du seuil : les deux ou trois morceaux
livrables indépendamment, dans l'ordre, chacun vert tout seul. Si en dessous,
écrivez « pas nécessaire ».>

## Non vérifié

Tout ce que vous n'avez pas pu ouvrir, exécuter ou confirmer. L'existence de
cette section est ce qui rend le reste du document digne de confiance.

| Affirmation | Pourquoi non vérifiée | Comment la vérifier |
|-------------|----------------------|---------------------|
| | | |

## Questions ouvertes

| # | Question | Pourquoi ça change le build | Qui peut répondre |
|---|----------|-----------------------------|-------------------|
| Q<n> | | | |
