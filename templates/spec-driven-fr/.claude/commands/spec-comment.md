---
description: Phase 05 — écrire les commentaires d'intention dans les vrais fichiers source, sans logique
argument-hint: <SLUG>
arguments: slug
disable-model-invocation: true
allowed-tools: Read Grep Glob Edit Write Bash(git diff:*) Bash(git status) Bash(git log:*)
---

Phase 05 — échafaudage par commentaires, pour **$slug**.

Lis `.claude/specs/$slug/04-pseudocode.md`, `03-tasks.md` et `02-analysis.md`. La
phase 04 doit être `resolved` ; si elle ne l'est pas, arrête-toi et dis-le.

C'est la première phase qui ouvre un fichier source. Tu écris **uniquement des
commentaires** — pas d'instructions, pas de signatures que tu laisses vides
ensuite, pas de stubs `TODO: implement` qui cassent le build. L'arbre de travail
reste vert et reste non commité.

La valeur de cette phase n'est pas les commentaires. C'est ce que le fait de les
écrire dans les *vrais* fichiers t'apprend : que la fonction que tu avais prévue
existe déjà sous un autre nom, que le fichier n'a pas d'endroit sensé pour ça,
que le pseudo-code supposait une frontière que le code n'a pas. Ce décalage coûte
peu ici et cher en phase 06.

## Ce que doit être un commentaire

Chaque bloc répond au **pourquoi** et au **ce qui doit être vrai**. Jamais à ce
que fait la ligne suivante.

```text
bon :    // On ne réessaie que sur 5xx — un 429 ici signifie que le tenant a
         // dépassé son quota, et réessayer aggrave la situation. C'est à
         // l'appelant de le remonter.
mauvais : // Boucler sur les éléments et appeler le handler
```

Le test : si le commentaire resterait vrai après une réécriture du code, c'est un
commentaire d'intention. S'il faudrait le réécrire avec le code, c'est une
reformulation — supprime-le maintenant, pas en relecture.

## Méthode

1. **Place le commentaire là où ira le code**, dans la structure existante. Ne
   crée pas de nouveaux fichiers sauf si `03-tasks.md` dit qu'un nouveau fichier
   est une tâche.

2. **Un bloc par invariant et par mode de défaillance** issus du pseudo-code. Les
   chemins d'erreur reçoivent leurs commentaires avant le chemin heureux — cet
   ordre est toute la discipline.

3. **Si tu ne peux pas écrire un commentaire sans nommer l'implémentation,** le
   pseudo-code était incomplet. Arrête-toi, dis quel bloc, et marque la phase 04
   `stale` plutôt que d'inventer ici la décision manquante.

4. **Consigne chaque décalage** que tu rencontres entre le plan et les vrais
   fichiers. C'est la sortie qui compte. N'adapte pas le plan en douce — une
   adaptation que personne ne voit est une décision que personne n'a approuvée.

5. **Marque ce qui est de l'échafaudage.** Certains commentaires existent pour
   guider la phase 06 et ne devraient pas lui survivre. Préfixe-les `// SCAFFOLD:`
   pour que 06 puisse les supprimer par grep, et pour que la relecture distingue un
   reste d'un commentaire d'intention.

6. **Ne commite pas.** L'arbre reste sale jusqu'à ce que la phase 06 commite par
   tâche, au vert, avec ses tests. Un commit contenant uniquement des commentaires
   casse le build ou produit un commit qui ne dit rien — les deux sont pires qu'un
   arbre sale pendant une phase.

## Sortie

Écris `.claude/specs/$slug/05-comments.md` depuis
`.claude/templates/05-comments.md` : la carte fichier par fichier, les
commentaires cités, les décalages, et ce qui est de l'échafaudage. Rédige en
français — commentaires de code compris.

Mets `INDEX.md` à jour : phase 05 → `drafted`.

Rends compte, et rien d'autre :
- `git diff --stat` (commentaires uniquement — dis-le si autre chose a bougé),
- chaque décalage entre le plan et les vrais fichiers,
- tout bloc de pseudo-code que tu n'as pas pu transformer en commentaire, et
  pourquoi.

**Arrête-toi là.** Pas de logique. Pas une seule instruction.

Ensuite : `/spec-challenge $slug 05-comments` — optionnel. Vaut le coup quand la
liste des décalages est longue : un plan qu'il a fallu adapter à cinq endroits
aurait généralement dû être rejeté à un seul.
