---
description: Phase 06 — remplir les commentaires, un commit vert par tâche avec ses tests unitaires
argument-hint: <SLUG> [id-tache]
arguments: slug task
disable-model-invocation: true
allowed-tools: Read Grep Glob Edit Write Bash(git status) Bash(git diff:*) Bash(git log:*) Bash(git add:*) Bash(git commit:*) Bash(${CLAUDE_PROJECT_DIR}/.claude/scripts/checks.sh:*)
---

Phase 06 — implémentation, pour **$slug**. Si `$task` est donnée, ne fais que
cette tâche.

Lis `.claude/specs/$slug/05-comments.md`, `04-pseudocode.md` et `03-tasks.md`. La
phase 05 doit être `resolved` ; si elle ne l'est pas, arrête-toi et dis-le.

Les commentaires sont déjà dans les fichiers. Tu les remplis, dans l'ordre que
liste `03-tasks.md` — qui est l'ordre qui invalide le design le plus tôt, pas
l'ordre confortable.

## La règle qui garde tout ça honnête

**Relis les artefacts. Ne travaille pas de mémoire.** Cette session peut être
compactée avant la dernière tâche. Un plan qui n'existe que dans la conversation
disparaît ; celui sur disque non. Avant chaque tâche, rouvre son bloc de
pseudo-code.

**Si la réalité contredit le plan, mets à jour l'artefact et dis-le.** Ne diverge
jamais en silence. Un pipeline où la phase 06 fait discrètement autre chose est un
pipeline qui produit quatre documents décrivant une chose qui n'a pas été
construite.

## Par tâche

1. **Remplis les commentaires.** Les commentaires d'intention restent ; ceux en
   `SCAFFOLD:` sont supprimés au fur et à mesure que tu les consommes.
2. **Les invariants deviennent des assertions.** Les lignes `require`/`ensure` de
   la phase 04 sont des vérifications dans le code là où le langage le permet, et
   des noms de tests là où il ne le permet pas.
3. **Écris les tests unitaires dans le même commit.** Une tâche n'est pas verte
   sans eux. Pour une correction de bug, le test qui échoue vient en premier et tu
   le montres échouer avant de corriger.
4. **Chaque mode de défaillance de la phase 04 obtient une branche et un test** —
   à commencer par le cas faux-silencieux. C'est celui-là la raison d'être de la
   phase.
5. **Lance les vérifications, puis commite.** Une seule commande, la même que
   lancent les humains et les hooks git :

   ```bash
   .claude/scripts/checks.sh
   ```

   Si le code de retour est `2`, ce n'est pas configuré — lance `/spec-init`
   plutôt que d'attraper `npm test` directement. Une vérification rapportée en
   `skip` n'est pas une vérification qui est passée, et elle ne rend pas une tâche
   verte.

   Puis commite. Conventional Commits, avec l'identifiant de tâche et le slug dans
   le pied de message :

   ```text
   feat(<scope>): <ce qui a changé>

   Spec: <SLUG>
   Task: T<n>
   ```

   Écris le message de commit dans la langue de l'historique du dépôt hôte.

6. **Consigne-le** dans `06-implementation.md` avant de démarrer la tâche
   suivante — sha, preuve, écarts. Écrit à la fin de mémoire, ce fichier est de la
   fiction.

## Quand une tâche refuse de passer au vert

Arrête-toi à cette tâche. Ne passe pas à la suivante et n'affaiblis pas un test
pour la contourner. Écris ce qui l'a bloquée dans l'artefact et dans
`JOURNAL.md`, et préviens-moi. Une liste de tâches où la 4 est bloquée et où les
5 à 8 sont faites est pire qu'une liste qui s'arrête à la 4.

## Sortie

Écris `.claude/specs/$slug/06-implementation.md` depuis
`.claude/templates/06-implementation.md`, mis à jour par tâche, pas à la fin.
Rédige en français.

Mets `INDEX.md` à jour : phase 06 → `drafted` une fois chaque tâche commitée ou
explicitement bloquée.

Rends compte, et rien d'autre :
- une ligne par tâche : identifiant, sha, vert / bloqué,
- chaque écart par rapport au plan, et ce que tu en as fait,
- la sortie de `grep -rn "SCAFFOLD:"` — elle doit être vide,
- ce qu'il reste.

**Arrête-toi là.** Pas de push, pas de PR, pas de tag.

Ensuite : `/spec-challenge $slug 06-implementation` — obligatoire sur cette phase.
C'est là qu'une mauvaise réponse cesse d'être un document et devient du code livré.
