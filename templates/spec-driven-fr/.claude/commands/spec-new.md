---
description: Ouvrir un répertoire de spec pour une fonctionnalité — crée ses deux fichiers de pilotage puis s'arrête
argument-hint: <SLUG> [intention en une ligne]
arguments: slug intent
disable-model-invocation: true
allowed-tools: Read Glob Write Bash(mkdir:*) Bash(date:*) Bash(git log:*) Bash(git branch:*) Bash(gh issue view:*)
---

Ouvre le répertoire de spec pour **$slug**.

Le contrat est `.claude/conventions/pipeline.md`. Lis-le d'abord — il définit
l'arborescence, la liste des phases, les valeurs de statut que tu vas écrire, et
la règle de langue (prose en français, identifiants en anglais).

1. Si `.claude/specs/$slug/` existe déjà, **arrête-toi** et montre-moi son
   tableau de phases dans `INDEX.md`. N'écrase jamais un répertoire de spec
   vivant.

2. Crée `.claude/specs/$slug/` et écris ses deux fichiers de pilotage :
   - `INDEX.md` depuis `.claude/templates/INDEX.md`
   - `JOURNAL.md` depuis `.claude/templates/JOURNAL.md`

   Remplis le frontmatter avec la date du jour (`date +%F`), le slug et un titre.
   Chaque phase démarre à `todo`.

3. Écris l'**intention en une ligne** dans `INDEX.md` : ce que cette
   fonctionnalité doit rendre vrai. Utilise `$intent` si je l'ai donnée. Si je ne
   l'ai pas donnée, ou si ce que j'ai donné n'est qu'une reformulation du slug,
   pose-moi une question et arrête-toi — une spec qui part d'une intention floue
   produit dix artefacts flous.

4. Amorce l'entrée de journal `00-init` avec le vrai déclencheur : le ticket,
   l'incident, la demande. Si un identifiant de ticket est dans `$slug` ou dans le
   nom de la branche, résous-le (`gh issue view`) et cite son résumé en une ligne.

5. Rends compte, et rien d'autre :
   - le chemin de la spec,
   - l'intention en une ligne telle que tu l'as écrite,
   - tout ce que tu as dû deviner.

**Arrête-toi là.** Ne démarre pas la phase 01 — je lis l'intention avant que tu
raisonnes à partir d'elle. Une mauvaise intention est la seule erreur de ce
pipeline que toutes les phases suivantes amplifient fidèlement.
