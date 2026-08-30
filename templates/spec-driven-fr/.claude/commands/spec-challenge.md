---
description: Faire tourner le côté B contre un artefact de phase — constats et verdict, aucune édition
argument-hint: <SLUG> <NN-phase>
arguments: slug phase
disable-model-invocation: true
allowed-tools: Read Grep Glob Bash(git log:*) Bash(git diff:*) Bash(git show:*) Task
---

Contredis `.claude/specs/$slug/$phase.md`.

Le contrat est `.claude/conventions/challenge.md`. Il définit le format des
constats, l'échelle de sévérité, les quatre passes et les trois verdicts.
N'improvise pas une autre structure — la réconciliation parse ces titres.

1. Vérifie que l'artefact existe et que sa phase est `drafted` dans `INDEX.md`.
   Si elle est déjà `challenged` ou `resolved`, arrête-toi et préviens-moi — un
   second challenge est une décision, pas un comportement par défaut.

2. Délègue au sous-agent `challenger` avec `context: fork`, pour que l'artefact
   et les lectures de fichiers qu'il déclenche restent hors de cette conversation.
   Le contradicteur reçoit le chemin de l'artefact et le dépôt ; il ne reçoit
   **pas** mon raisonnement pour l'avoir écrit. Cette absence est le principe même.

3. Écris le résultat mot pour mot dans
   `.claude/specs/$slug/$phase.challenge.md`. Ne l'adoucis pas, ne le réordonne
   pas, ne supprime ni les `nits` ni la section « Non vérifié ».

4. Mets `INDEX.md` à jour : phase → `challenged`, challenge → `done`, verdict →
   celui du contradicteur.

5. Rends compte :
   - le verdict, en une ligne,
   - chaque `blocker` et chaque `major` en une ligne,
   - le nombre de `minor` et de `nit`, pas leur contenu.

**Arrête-toi là.** Ne réconcilie pas. N'amende pas l'artefact. Je lis la
contradiction avant que tu y répondes — un constructeur qui réconcilie dans le
même souffle qu'il reçoit les constats se convaincra d'écarter ceux qui dérangent.

> Faire tourner le côté B en dehors de Claude — une seconde session sur un autre
> modèle, ou un autre fournisseur entièrement — est plus indépendant que ce
> sous-agent, et c'est le mode recommandé pour les phases 01 à 03. Colle la sortie
> de ce modèle dans `$phase.challenge.md` en suivant le même contrat, renseigne sa
> ligne `Contradicteur.` en conséquence, puis fais l'étape 4 à la main. Voir
> `docs/dual-ai-challenge.md`.
