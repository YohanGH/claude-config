---
description: Phase 01 — réfléchir au problème avant toute solution, et écrire ce qui rendrait ce build faux
argument-hint: <SLUG>
arguments: slug
disable-model-invocation: true
allowed-tools: Read Grep Glob Write Bash(git log:*) Bash(git show:*) Bash(git diff:*) Bash(gh issue view:*)
---

Phase 01 — réflexion, pour **$slug**.

Contrat : `.claude/conventions/pipeline.md`. Lis d'abord
`.claude/specs/$slug/INDEX.md` — l'intention en une ligne qui s'y trouve est ce
sur quoi tu réfléchis. Si elle est vide ou n'est qu'une reformulation du slug,
arrête-toi et demande.

Tu ne conçois **pas** une solution. Tu établis qu'on est sur le point de résoudre
le bon problème, et tu écris ce qui prouverait le contraire.

## Méthode

1. **Sépare le symptôme du problème.** L'intention décrit ce que quelqu'un a
   remarqué. Trouve ce qu'il y a en dessous. Cite la preuve : le cas qui échoue,
   la ligne de log, le comportement visible par l'utilisateur, la phrase du
   ticket. Si tu ne peux rien citer, c'est ça le constat — dis que le problème
   est sans preuve et arrête-toi.

2. **Vérifie que ça n'existe pas déjà.** `Grep` les noms du domaine, cherche une
   implémentation jumelle, et lance `git log -S"<symbole>"` sur le code qui serait
   touché. Une fonctionnalité à moitié construite il y a deux ans puis abandonnée
   est de loin ce que cette phase attrape le plus souvent.

3. **Trouve la contrainte qui décide du design.** Pas la liste de tout ce qui est
   vrai du système — le ou les deux faits qui éliminent des options.
   Rétrocompatibilité, un client déjà déployé, un volume de données, une échéance,
   une équipe qui possède l'autre côté de la frontière.

4. **Pèse au moins trois options,** et inclus les honnêtes : *ne rien faire*, et
   *la plus petite chose qui supprime le symptôme*. Pour chacune, nomme ce à quoi
   elle renonce. Une liste d'options dont une entrée est manifestement la bonne a
   été écrite à rebours depuis la conclusion — dis-le et recommence.

5. **Écris les conditions de falsification.** Que faudrait-il qu'il soit vrai pour
   que ce soit la mauvaise chose à construire ? Rends-les vérifiables : un nombre,
   un comportement, un fait que quelqu'un pourrait aller vérifier aujourd'hui.
   « S'il s'avère que les utilisateurs font X » n'est pas vérifiable ; « si moins
   de 5 % des sessions atteignent cet écran » l'est.

6. **Laisse les questions ouvertes ouvertes.** Une question à laquelle tu as
   répondu en supposant quelque chose est une décision — déplace-la dans les
   Décisions avec sa raison, ou laisse-la comme une question qui bloque cette
   phase.

## Sortie

Écris `.claude/specs/$slug/01-reflection.md` depuis
`.claude/templates/01-reflection.md`. Garde les titres — la phase 02 et le
contradicteur les parsent. Rédige en français.

Puis mets `INDEX.md` à jour : phase 01 → `drafted`, et recopie chaque question
ouverte dans le tableau des questions ouvertes avec `Bloque : 01`.

Rends compte, et rien d'autre :
- le problème en une phrase,
- la direction choisie et l'option qu'elle a battue,
- les conditions de falsification,
- les questions ouvertes qui bloquent la phase 02.

**Arrête-toi là.** N'ouvre pas la phase 02. Ne touche à aucun fichier source —
cette phase écrit un fichier markdown et rien d'autre.

Ensuite : `/spec-challenge $slug 01-reflection` — obligatoire sur cette phase.
