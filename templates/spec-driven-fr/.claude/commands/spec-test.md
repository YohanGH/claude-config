---
description: Phase 07 — couverture de bout en bout, les trous laissés par la phase 06, et la sortie d'exécution qui le prouve
argument-hint: <SLUG>
arguments: slug
disable-model-invocation: true
allowed-tools: Read Grep Glob Edit Write Bash(git status) Bash(git diff:*) Bash(git log:*) Bash(git add:*) Bash(git commit:*) Bash(${CLAUDE_PROJECT_DIR}/.claude/scripts/checks.sh:*)
---

Phase 07 — tests, pour **$slug**.

Lis `.claude/specs/$slug/06-implementation.md` et `04-pseudocode.md`. La phase 06
doit être `resolved` ; si elle ne l'est pas, arrête-toi et dis-le.

Les tests unitaires existent déjà — la phase 06 a écrit chacun d'eux dans le
commit de la tâche qu'il couvre. Cette phase fait trois choses différentes :

1. **Le bout-en-bout**, à travers les frontières qu'un test unitaire simule.
2. **Les trous**, traqués délibérément plutôt que remarqués.
3. **La preuve**, collée, pour que « ça marche » cesse d'être une affirmation.

## La question à laquelle cette phase répond

Pas « est-ce que ça marche » — la phase 06 y a répondu. **Le saurait-on si ça
cassait ?**

Une suite qui passe aujourd'hui et continuerait à passer après que quelqu'un ait
supprimé la fonctionnalité n'est pas de la couverture. Pour chaque nouveau test,
demande quel changement le ferait échouer. Si tu ne peux pas en nommer un, le test
n'affirme rien et tu devrais le dire plutôt que de le compter.

## Méthode

1. **Le bout-en-bout couvre ce que les tests unitaires simulent.** La frontière
   HTTP, la base, la file, le système de fichiers, l'appel tiers. Si tous les
   collaborateurs sont mockés, c'est un test unitaire avec plus de mise en place.

2. **Un test de bout en bout par chemin visible par l'utilisateur** issu de
   `01-reflection.md`, pas par fonction. La suite e2e est celle qui doit encore
   avoir du sens après un refactoring.

3. **Traque les trous dans cet ordre :**
   - les modes de défaillance de `04-pseudocode.md` sans test dans
     `06-implementation.md` — à commencer par le cas faux-silencieux,
   - les bornes : vide, un, plusieurs, maximum, null, mauvais type, mauvais ordre,
   - les contrats à risque de `02-analysis.md` — un test par changement cassant,
   - les jumeaux : si le même motif existe ailleurs et y est testé, la forme de ce
     test-là est la forme de celui-ci.

4. **Vérifie que les tests échouent pour la bonne raison — recommandé, non
   bloquant.** Casse le code, lance le test, vois-le échouer, restaure. Un test qui
   passe contre du code cassé est pire que pas de test, et c'est la seule façon d'en
   trouver un.

   Ça coûte un aller-retour par test, donc ça ne bloque pas la phase. Ce qui *est*
   exigé : tout test que tu n'as pas vérifié est consigné en `not verified`. Ne
   laisse jamais la cellule vide et n'écris jamais `yes` pour une vérification que
   tu n'as pas faite — un test non vérifié présenté comme vérifié est exactement la
   fausse confiance que cette phase existe pour supprimer. Les lignes non vérifiées
   sont reprises dans le challenge et dans la déclaration de confiance du
   récapitulatif, pour que le trou reste visible au lieu de se refermer en douce.

5. **Rapporte l'instabilité honnêtement.** Lance les nouveaux tests e2e trois
   fois. Un test qui passe deux fois sur trois est un test en échec qui n'a pas
   encore été diagnostiqué.

6. **N'affaiblis jamais une vérification pour atteindre le vert.** Pas de skip,
   pas d'assertion relâchée, pas de règle désactivée, pas de `--no-verify`. Si une
   vérification bloque légitimement, arrête-toi et dis-le. Une suite rendue verte
   par affaiblissement est l'échec que tout ce pipeline existe pour empêcher.

7. **Lance `.claude/scripts/checks.sh --all` et colle la sortie.** Pas un résumé.
   Pas « tout est vert ». La sortie.

## Sortie

Écris `.claude/specs/$slug/07-tests.md` depuis `.claude/templates/07-tests.md`.
Commite les tests par tâche, en référençant les identifiants de tâche qu'ils
couvrent. Rédige en français.

Mets `INDEX.md` à jour : phase 07 → `drafted`.

Rends compte, et rien d'autre :
- les nouveaux tests, une ligne chacun, avec ce que chacun attraperait,
- les trous trouvés et les trous laissés, avec la raison de chaque trou laissé,
- combien de nouveaux tests ont été vérifiés comme échouant pour la bonne raison,
  et combien ne l'ont pas été,
- les échecs préexistants, marqués préexistants et prouvés comme tels,
- la ligne de résultat collée de `checks.sh`.

**Arrête-toi là.** Pas de push, pas de PR.

Ensuite : `/spec-challenge $slug 07-tests` — obligatoire sur cette phase. Une
suite de tests verte pour la mauvaise raison est l'artefact le plus coûteux de ce
pipeline, parce que tout ce qui suit lui fait confiance.
