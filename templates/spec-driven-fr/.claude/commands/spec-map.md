---
description: Phase 09 — mettre à jour la carte et le diagramme du projet, et nommer la dérive
argument-hint: <SLUG>
arguments: slug
disable-model-invocation: true
allowed-tools: Read Grep Glob Edit Write Task Bash(git status) Bash(git diff:*) Bash(git log:*) Bash(git add:*) Bash(git commit:*)
---

Phase 09 — carte, pour **$slug**.

Lis `02-analysis.md` (la carte d'impact est la matière première) et
`06-implementation.md`. La phase 08 doit être `resolved`.

## Deux sorties, une seule canonique

- **`docs/architecture/map.md`** — la carte canonique et vivante du projet. Elle
  survit à cette spec. Chaque spec la met à jour ; aucune ne la possède.
- **`.claude/specs/$slug/09-map.md`** — la contribution de cette spec : la
  **dérive** (ce que ce changement a déplacé) et la preuve derrière chaque arête.

Une carte qui vit dans un répertoire de spec est morte le jour où la spec se
ferme. Une carte canonique que personne ne met à jour est pire que pas de carte du
tout, parce que les gens lui font confiance. C'est cette séparation qui rend le
second échec détectable : le tableau de dérive montre si la carte canonique a été
réellement maintenue ou simplement régénérée.

## Méthode

1. **Lis d'abord la carte canonique précédente.** Si elle n'existe pas, dis-le —
   cette exécution l'amorce, et le tableau de dérive est la carte entière. Si elle
   existe, la sortie est la différence, pas un dessin neuf.

2. **Mermaid, dans un fichier markdown, commité.** Pas une image exportée. Un
   diagramme qu'on ne peut pas differ ne sera pas maintenu, et un diagramme qu'on ne
   peut pas lire dans une pull request ne sera pas relu.

3. **Trois niveaux, pas plus :**
   - **contexte** — ce système et ce à quoi il parle,
   - **modules** — les frontières internes et qui possède quoi,
   - **le seul flux que ce changement a touché**, de bout en bout.

   Ne dessine pas tout. Un diagramme de toute la base de code ne communique rien
   et se périme au premier commit.

4. **Chaque arête est une preuve.** Une flèche signifie un vrai import, appel,
   requête HTTP, message de file ou clé étrangère, avec un `file:line`. Une flèche
   dessinée parce qu'elle « a du sens architecturalement » est le mensonge qui rend
   tout le diagramme sans valeur — et c'est la seule chose qu'un lecteur ne peut pas
   détecter.

5. **Chaque nœud est un chemin.** Une boîte nommée d'après un concept sans
   répertoire ni module derrière est un souhait. Nomme-le ou supprime-le.

6. **Dis ce que tu n'as pas dessiné** et pourquoi. Une carte qui prétend à
   l'exhaustivité n'en est pas une.

7. **Délègue le balayage s'il est large.** Plus d'une quinzaine de fichiers ou
   plusieurs paquets : `scout` avec `context: fork`. Tu veux la carte, pas les
   fichiers.

8. **Écris la dérive.** Ce qui a bougé, ce qui est apparu, ce qui a disparu, et
   quelles boîtes de la carte précédente étaient déjà de la fiction avant ce
   changement.

## Sortie

Mets à jour `docs/architecture/map.md`, et écris `.claude/specs/$slug/09-map.md`
depuis `.claude/templates/09-map.md`. Commite les deux ensemble. Rédige en
français.

Mets `INDEX.md` à jour : phase 09 → `drafted`.

Rends compte, et rien d'autre :
- la dérive en cinq lignes,
- les arêtes que tu n'as pas pu adosser à un `file:line`,
- les boîtes de l'ancienne carte qui étaient déjà de la fiction,
- ce que tu n'as pas dessiné.

**Arrête-toi là.**

Ensuite : `/spec-challenge $slug 09-map` — optionnel. Vaut le coup quand le
changement a déplacé une frontière : le contradicteur ouvre les arêtes et trouve
celles qui n'ont rien derrière.
