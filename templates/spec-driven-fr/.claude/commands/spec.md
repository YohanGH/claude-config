---
description: Dérouler le pipeline spec-driven — dix phases, un checkpoint entre chacune
argument-hint: <SLUG> [phase-de-depart]
arguments: slug from
disable-model-invocation: true
---

Déroule le pipeline pour **$slug**, à partir de `$from` si donné, sinon à partir
de là où `INDEX.md` dit qu'on en est.

Dix phases. **Ne franchis aucun checkpoint sans mon feu vert.** À chacun tu
t'arrêtes, tu rends compte, et tu attends — ce n'est pas une formalité, c'est le
seul endroit où un humain décide quoi que ce soit dans ce pipeline.

Tous les artefacts sont **rédigés en français** ; les identifiants restent en
anglais (voir `.claude/conventions/pipeline.md`, section Langue).

| # | Commande | Écrit | Challenge |
|---|----------|-------|-----------|
| 00 | `/spec-new $slug` | `INDEX.md` + `JOURNAL.md` | — |
| 01 | `/spec-reflect $slug` | `01-reflection.md` | **obligatoire** |
| 02 | `/spec-analyze $slug` | `02-analysis.md` | **obligatoire** |
| 03 | `/spec-tasks $slug` | `03-tasks.md` | **obligatoire** |
| 04 | `/spec-pseudo $slug` | `04-pseudocode.md` | optionnel |
| 05 | `/spec-comment $slug` | `05-comments.md` + les commentaires dans le source | optionnel |
| 06 | `/spec-implement $slug` | `06-implementation.md` + le code et ses tests unitaires | **obligatoire** |
| 07 | `/spec-test $slug` | `07-tests.md` + les tests de bout en bout | **obligatoire** |
| 08 | `/spec-docs $slug` | `08-docs.md` + la doc | optionnel |
| 09 | `/spec-map $slug` | `09-map.md` + `docs/architecture/map.md` | optionnel |
| 10 | `/spec-recap $slug` | `10-recap.md` | optionnel, sauté par défaut |

## La boucle, par phase

1. Lancer la commande de phase. Elle s'arrête d'elle-même.
2. **Checkpoint** — je lis l'artefact.
3. Là où le challenge est obligatoire : `/spec-challenge $slug <NN-phase>`. Il
   écrit la contradiction et s'arrête **avant** de réconcilier.
4. **Checkpoint** — je lis le challenge.
5. Réconcilier : amender l'artefact pour chaque `blocker` et chaque `major`, ou
   écrire pourquoi non. Journaliser chaque amendement avec l'identifiant du
   constat auquel il répond. Lister ceux laissés intacts.
6. Je passe la phase à `resolved` dans `INDEX.md`. C'est moi seul qui le fais.

## Règles qui tiennent sur toute la durée

- **Aucune phase ne démarre avant que la précédente soit `resolved`.** Toute la
  valeur de ce pipeline tient à ce qu'une mauvaise direction soit attrapée en 01,
  pas en 06.
- **Relis les artefacts ; ne travaille pas de mémoire.** Cette session sera
  compactée avant la phase 10. Les fichiers sur disque y survivent ; les résumés
  non.
- **Si la réalité contredit un artefact approuvé, mets à jour l'artefact et
  dis-le.** Une divergence silencieuse, c'est comme ça qu'un pipeline devient du
  théâtre.
- **Éditer un artefact `resolved` marque `stale` toutes les phases `resolved` en
  aval.** Ne les relance pas de ton propre chef — marque-les, arrête-toi, et
  préviens-moi.
- **N'affaiblis jamais une vérification pour avancer.** Pas de skip, pas
  d'assertion relâchée, pas de `--no-verify`. Une phase bloquée est un résultat ;
  une phase verte achetée n'en est pas un.
- **Sauter un challenge optionnel est très bien. Le sauter en silence, non** —
  `INDEX.md` enregistre `challenge: skipped (<raison>)`.

## Quand arrêter tout le déroulé

Si à n'importe quelle phase le travail se révèle nettement plus gros ou différent
de ce que décrit `01-reflection.md`, **arrête-toi là et dis-le**. Ne continue pas
en te promettant de le mentionner dans le récapitulatif.

Terminer soigneusement une mauvaise spec est pire que l'abandonner en phase 02,
parce que les artefacts lui donnent l'air d'avoir été réfléchie.

## À la fin

Affiche le chemin du récapitulatif et les suites à donner. **Pas de push, pas de
PR, pas de merge, pas de tag** — ça, c'est à moi.
