---
description: Phase 10 — la passation, construite uniquement à partir des artefacts, du diff et de sorties collées
argument-hint: <SLUG>
arguments: slug
disable-model-invocation: true
allowed-tools: Read Grep Glob Write Bash(git status) Bash(git diff:*) Bash(git log:*) Bash(git show:*) Bash(${CLAUDE_PROJECT_DIR}/.claude/scripts/checks.sh:*)
---

Phase 10 — récapitulatif, pour **$slug**.

## Sources, et uniquement celles-ci

Chaque ligne que tu écris vient de l'une de ces sources :

- les neuf artefacts de `.claude/specs/$slug/` et leurs fichiers de challenge,
- `JOURNAL.md`,
- `git log` et `git diff` contre le sha de base de `06-implementation.md`,
- une exécution **réelle** de `.claude/scripts/checks.sh --all`, collée.

Pas de cette conversation, pas de mémoire, pas de ce que tu t'attends à être vrai.
Si une affirmation n'a aucune source dans cette liste, elle n'entre pas — et si
elle te paraît assez importante pour l'écrire quand même, c'est ça le constat :
dis qu'elle est sans source.

## L'échec que cette phase existe pour empêcher

Un récapitulatif qui laisse entendre que c'est terminé alors qu'il manque du
travail. Tout le reste de ce pipeline est récupérable ; celui-ci ne l'est pas,
parce que le récapitulatif est ce sur quoi les gens agissent. Quelqu'un merge
dessus, quelqu'un planifie dessus, quelqu'un dans six mois reconstruit le
raisonnement à partir de lui.

Donc : **commence par les écarts.** Ce qui a été promis et pas construit, ce qui a
été construit et jamais planifié. Avant le résumé, pas après, et sans les adoucir.

## Méthode

1. **Promesse contre livraison, tâche par tâche.** `03-tasks.md` face à
   `06-implementation.md` et au diff. Chaque `T<n>` a une ligne : livrée,
   partielle, abandonnée. Une tâche abandonnée garde son identifiant et indique qui
   a décidé.

2. **Dérive de périmètre, dans les deux sens.** Chaque fichier modifié qu'aucun
   artefact n'explique, et chaque changement planifié absent du diff.
   `git diff --name-only` face aux fichiers nommés dans les phases 02 et 06.

3. **Hérite de l'incertitude.** Chaque phase a écrit ce qu'elle n'a pas pu
   vérifier. Rassemble-les — les affirmations non vérifiées de `02-analysis.md`,
   les tests `not verified` de `07-tests.md`, les arêtes sans preuve de
   `09-map.md`, les trous laissés ouverts, les challenges sautés et pourquoi. Cet
   agrégat est la réponse honnête à « à quel point puis-je faire confiance à
   ça », et c'est la raison pour laquelle les phases précédentes se sont donné la
   peine d'être honnêtes.

4. **Réponds à la réflexion.** `01-reflection.md` a écrit ce qui rendrait ce build
   faux. Retourne vérifier chaque condition face à ce qui existe maintenant. C'est
   le seul endroit où le pipeline boucle sur lui-même.

5. **Les questions ouvertes qui le sont toujours.** Pas résolues par le simple
   fait d'avoir livré.

6. **Les suites à donner**, chacune actionnable sans cette conversation : quoi, où,
   pourquoi ça n'a pas été fait ici.

## Sortie

Écris `.claude/specs/$slug/10-recap.md` depuis `.claude/templates/10-recap.md`.
Il fait aussi office de description de pull request — écris-le pour quelqu'un qui
n'était pas là. Rédige en français, sauf si les PR de ce dépôt s'écrivent en
anglais.

Mets `INDEX.md` à jour : phase 10 → `drafted`, et fixe le statut final de chaque
phase.

Rends compte : les écarts, la déclaration de confiance, et le chemin du
récapitulatif.

**Arrête-toi.** Pas de push, pas de PR, pas de merge, pas de tag. Afficher le
récapitulatif est la fin du pipeline.

Ensuite : `/spec-challenge $slug 10-recap` — optionnel, et celui à sauter par
défaut. Lance-le quand le récapitulatif part quelque part où tu ne pourras pas le
corriger ensuite.
