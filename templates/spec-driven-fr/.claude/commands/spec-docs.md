---
description: Phase 08 — trouver la doc que ce changement a rendue fausse, puis celle qui manque, avec le diff qui le prouve
argument-hint: <SLUG>
arguments: slug
disable-model-invocation: true
allowed-tools: Read Grep Glob Edit Write Bash(git status) Bash(git diff:*) Bash(git log:*) Bash(git add:*) Bash(git commit:*) Bash(${CLAUDE_PROJECT_DIR}/.claude/scripts/checks.sh:*)
---

Phase 08 — documentation, pour **$slug**.

Lis `06-implementation.md`, `07-tests.md`, `02-analysis.md` (les contrats) et
`01-reflection.md` (ce qui est visible par l'utilisateur). La phase 07 doit être
`resolved`.

## L'ordre compte

**D'abord, trouver ce qui est devenu faux. Ensuite seulement, ce qui manque.**

Une doc périmée induit activement en erreur : quelqu'un la lit, la croit, et
construit dessus. Une doc manquante se contente de ne pas aider. Les équipes
passent cette phase à écrire de nouvelles pages pendant que trois anciennes
décrivent tranquillement le comportement qu'on vient de retirer — c'est à
l'envers, et c'est pour ça que la documentation cesse d'être crue.

## Méthode

1. **Inventorie les surfaces.** README, référence d'API, CHANGELOG, runbooks,
   onboarding, ADR, docstrings, exemples de code, texte des messages d'erreur,
   exemples de configuration, les fichiers `CLAUDE.md`. Tout ce qu'un humain ou un
   modèle lit pour apprendre comment ça marche.

2. **Passe 1 — devenu faux.** Grep chaque symbole renommé, signature changée,
   option retirée, valeur par défaut modifiée et forme de réponse changée de
   `02-analysis.md` à travers les surfaces de doc. Chaque occurrence est soit mise
   à jour, soit listée avec une raison. Cette passe n'est pas optionnelle et ce
   n'est pas celle qu'il faut bâcler.

3. **Passe 2 — manquant.** Une entrée par changement visible par l'utilisateur
   issu de `01-reflection.md`. Pas par fonction — par chose qu'un utilisateur peut
   désormais faire, ou ne peut plus faire.

4. **Passe 3 — devenu mort.** Les docs décrivant un comportement qui n'existe
   plus. Supprime-les. Une page gardée « au cas où » est une page que quelqu'un
   trouvera dans un an et suivra.

5. **Vérifie chaque affirmation que tu écris.** Un exemple de code qu'on n'exécute
   pas est une supposition avec de la coloration syntaxique. Exécute-le, ou marque-le
   non vérifié dans l'artefact.

6. **Entrée de CHANGELOG** dans le format existant du dépôt, écrite pour
   quelqu'un qui met à jour — ce qui casse, quoi faire, dans cet ordre.

7. **Écris la condition de péremption.** Pour chaque doc que tu as touchée : qu'est-ce
   qui la rendrait fausse à nouveau ? Cette unique ligne est ce qui rend possible le
   grep du prochain mainteneur, et c'est la partie que tout le monde saute.

## Discipline de périmètre

Uniquement ce que ce changement a touché. Une doc qui était déjà fausse avant
cette spec est signalée comme préexistante, avec le `file:line`, et laissée telle
quelle — la corriger ici enterre le diff de ce changement dans un nettoyage de
documentation que personne n'a demandé à relire.

## Sortie

Écris `.claude/specs/$slug/08-docs.md` depuis `.claude/templates/08-docs.md`.
Commite les changements de doc en référençant leurs identifiants de tâche. Rédige
en français ; la doc du projet hôte suit la langue de ce projet.

Mets `INDEX.md` à jour : phase 08 → `drafted`.

Rends compte, et rien d'autre :
- les docs qui étaient fausses, et sont désormais corrigées,
- les docs ajoutées, une ligne chacune,
- les docs supprimées,
- les affirmations que tu n'as pas pu vérifier,
- les problèmes de doc préexistants que tu as délibérément laissés.

**Arrête-toi là.**

Ensuite : `/spec-challenge $slug 08-docs` — optionnel. Vaut le coup quand le
changement a un contrat public : le contradicteur lit la doc contre le code et
trouve où les deux se contredisent déjà.
