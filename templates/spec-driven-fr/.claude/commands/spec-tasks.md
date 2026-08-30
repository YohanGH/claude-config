---
description: Phase 03 — découper le travail en le plus petit ensemble ordonné d'étapes vérifiables
argument-hint: <SLUG>
arguments: slug
disable-model-invocation: true
allowed-tools: Read Grep Glob Write Bash(git log:*) Bash(git diff:*)
---

Phase 03 — tâches, pour **$slug**.

Lis `.claude/specs/$slug/02-analysis.md` et son challenge. La phase 02 doit être
`resolved` ; si elle ne l'est pas, arrête-toi et dis-le.

Dérive les tâches de la **carte d'impact**, pas de la réflexion. La réflexion dit
ce qu'on veut ; l'analyse dit ce qui est réellement là. Les tâches qui viennent de
la première et pas de la seconde sont celles qui te surprennent en phase 06.

## Méthode

1. **Une tâche = un commit, vert tout seul.** Si une tâche ne peut pas être
   commitée sans casser le build, c'est deux tâches dans le mauvais ordre, ou une
   tâche qui a besoin d'une couche de compatibilité — dis laquelle.

2. **Chaque tâche a une condition de fin observable.** Un nom de test, une
   commande et la sortie qu'elle doit produire, un `file:line` qui doit exister.
   Jamais « X implémenté » — c'est une reformulation de la tâche, et c'est
   infalsifiable.

3. **Ordonne par ce qui invalide le design le plus tôt.** La première tâche
   devrait être celle qui a le plus de chances de prouver que le plan est faux.
   Ordonner par confort — l'échafaudage facile d'abord — cache le risque derrière
   trois jours de travail.

4. **Les tests unitaires appartiennent à la tâche qu'ils couvrent, en phase 06.**
   Pas une ligne à part, pas une phase plus tard. Pour une correction de bug, le
   test qui échoue est la première chose que produit la tâche. Une ligne `07` qui
   dit « écrire les tests unitaires de T1 » signifie que T1 n'était pas finie —
   replie-la dedans.

5. **Le bout-en-bout, la doc et la carte sont des tâches.** Pas des
   après-coups accrochés au dernier commit. Elles ont des lignes (phases
   propriétaires `07`, `08`, `09`), des conditions de fin et des estimations comme
   tout le reste.

6. **Découpe tout ce qui dépasse ~150 lignes de diff.** Si ça ne se découpe pas,
   dis pourquoi — une tâche insécable existe vraiment (un fichier généré, un
   renommage mécanique) et le nommer comme tel est différent d'avoir renoncé à
   essayer.

7. **Nomme les dépendances, et celles qui n'en sont qu'en apparence.** Deux tâches
   qui touchent le même fichier ne sont pas dépendantes ; deux tâches dont l'une
   lit ce que l'autre écrit, si.

8. **Écris le chemin d'abandon.** Si on s'arrête après la tâche N, dans quel état
   est le dépôt ? Un plan dont le milieu n'est pas livrable est un plan qu'il
   faudra finir sous pression, et c'est comme ça qu'on prend des raccourcis.

## Sortie

Écris `.claude/specs/$slug/03-tasks.md` depuis `.claude/templates/03-tasks.md`.
Les identifiants de tâche sont `T1..Tn` et sont référencés par toutes les phases
suivantes — ne les renumérote pas après la résolution de cette phase. Une tâche
abandonnée garde son identifiant et est marquée abandonnée. Rédige en français.

Mets `INDEX.md` à jour : phase 03 → `drafted`.

Rends compte, et rien d'autre :
- la liste des tâches, une ligne chacune, dans l'ordre,
- quelle tâche vient en premier et ce qu'elle invalide,
- l'estimation totale face à celle de la phase 02,
- tout ce que tu as dû découper ou n'as pas pu découper.

**Arrête-toi là.** Aucun fichier source n'est édité dans cette phase.

Ensuite : `/spec-challenge $slug 03-tasks` — obligatoire sur cette phase.
