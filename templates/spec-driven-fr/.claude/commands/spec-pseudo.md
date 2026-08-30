---
description: Phase 04 — écrire l'algorithme avant toute syntaxe, les chemins d'erreur d'abord
argument-hint: <SLUG>
arguments: slug
disable-model-invocation: true
allowed-tools: Read Grep Glob Write Bash(git log:*)
---

Phase 04 — pseudo-code, pour **$slug**.

Lis `.claude/specs/$slug/03-tasks.md` et `02-analysis.md`. La phase 03 doit être
`resolved` ; si elle ne l'est pas, arrête-toi et dis-le.

Un bloc par tâche ayant une logique non triviale. Une tâche sans algorithme — un
changement de config, un renommage mécanique — dit « pas d'algorithme » et passe
à la suivante. Bourrer ce fichier de pseudo-code pour des tâches triviales, c'est
comme ça qu'il cesse d'être lu.

## Méthode

1. **Les formes de données avant le flot de contrôle.** Ce qui entre, ce qui sort,
   ce qui doit rester vrai tout du long. La plupart des algorithmes qui se
   révèlent faux se sont trompés sur une forme — un optionnel jamais absent dans
   les fixtures, une liste qui peut être vide, un horodatage sans fuseau.

2. **Les chemins d'erreur ont droit à autant de place.** Pour chaque étape qui
   peut échouer : ce qui échoue, ce que voit l'appelant, ce qui reste derrière. Le
   chemin heureux est la partie que tout le monde écrit sans aide. Si ta section
   erreurs est plus courte que ton chemin heureux, tu n'as pas fini.

3. **Aucune syntaxe de langage.** Pas d'imports, pas de noms de frameworks, pas de
   décorateurs, pas d'idiomes propres à un langage. Des étapes indentées en clair.
   Dès qu'un nom de framework apparaît, la phase a cessé de parler de l'algorithme
   pour parler de l'implémentation — et le checkpoint perd son intérêt.

4. **Énonce les invariants.** Ce qui est vrai avant, pendant et après. Ils
   deviennent des assertions en phase 06 et des noms de tests en phase 07.

5. **Nomme les hypothèses de concurrence et d'ordonnancement,** même pour dire
   qu'il n'y en a pas. « Tourne en mono-thread, pas d'état partagé » est une vraie
   réponse, et elle est testable.

6. **Dis où le code existant impose une forme moins bonne.** L'algorithme idéal et
   celui qui rentre dans le code de `02-analysis.md` sont souvent différents. Écris
   les deux, dis lequel tu prends et pourquoi — c'est exactement l'arbitrage que le
   contradicteur devrait attaquer.

7. **Liste ce que ceci ne spécifie délibérément pas.** Le nommage, l'agencement
   des fichiers, quel utilitaire réutiliser. Les laisser ouverts est correct ; les
   laisser ouverts *en silence* signifie que la phase 06 les décidera sans que
   personne ne s'en aperçoive.

## Sortie

Écris `.claude/specs/$slug/04-pseudocode.md` depuis
`.claude/templates/04-pseudocode.md`. Chaque bloc référence son identifiant de
tâche de la phase 03. Rédige en français.

Mets `INDEX.md` à jour : phase 04 → `drafted`.

Rends compte, et rien d'autre :
- une ligne par bloc de tâche,
- les modes de défaillance que tu as trouvés et que la phase 03 n'avait pas
  anticipés,
- là où le code existant impose une forme moins bonne que l'idéale,
- les questions ouvertes.

**Arrête-toi là.** Aucun fichier source n'est édité dans cette phase.

Ensuite : `/spec-challenge $slug 04-pseudocode` — optionnel sur cette phase. Vaut
le coup quand l'algorithme a plus de deux modes de défaillance, ou quand se
tromper implique une migration.
