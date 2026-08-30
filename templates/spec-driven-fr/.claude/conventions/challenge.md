# Le contrat du challenge

Chaque artefact de phase est écrit par un modèle et attaqué par un autre. Ce
fichier définit ce qu'est une attaque légitime, pour que « deux IA » produise du
signal plutôt que deux avis et un pile ou face.

## Qui est le contradicteur

Trois façons de faire tourner le côté B, par indépendance croissante :

| Mode | Comment | Indépendance |
|------|---------|--------------|
| **Sous-agent** | `@challenger` — fenêtre de contexte séparée, ne lit que l'artefact et le dépôt | Contexte neuf, même famille de modèle. Attrape les hypothèses tacites et les preuves manquantes ; partage les angles morts du modèle. |
| **Seconde session** | Une seconde session Claude avec `--model` réglé sur un autre modèle | Poids différents, modes de défaillance différents. |
| **Modèle externe** | Coller l'artefact dans le modèle d'un autre fournisseur, recoller le challenge dans `NN-<phase>.challenge.md` | La plus haute. Aucun biais d'entraînement partagé, aucun contexte partagé. Coûte un aller-retour manuel. |

Le pipeline se moque de savoir lequel a produit le fichier. Ce qui lui importe,
c'est que le fichier existe, suive ce contrat, et nomme son auteur dans le
frontmatter.

Ne laissez pas le constructeur contredire son propre artefact dans le même
contexte. Il le défendra. Ce n'est pas une question d'honnêteté — un modèle
qui vient d'argumenter pour un design a cet argument dans son contexte, et il en
tient compte.

## Ce que doit contenir un constat

Un constat auquel il manque l'un des trois est un `nit` et va dans la liste des
`nits` :

1. **L'affirmation** — ce qui est faux, en une phrase.
2. **La preuve** — un `file:line`, une ligne de l'artefact citée, ou une commande
   dont la sortie le contredit.
3. **La conséquence** — ce qui tourne mal en aval si ça part tel quel. Pas
   « ce n'est pas clair », mais « la phase 04 concevra pour un seul tenant et la
   06 devra être réécrite ».

## Sévérité

| Sévérité | Test |
|----------|------|
| `blocker` | La phase suivante construirait la mauvaise chose |
| `major` | La phase suivante construirait la bonne chose de la mauvaise façon |
| `minor` | Correct, mais ça coûtera du temps à quelqu'un plus tard |
| `nit` | Préférence. Listé, jamais traité sans l'accord d'un humain |

## Les quatre passes

Faites-les dans l'ordre. N'arrêtez tôt que si un `blocker` invalide la prémisse.

1. **Prémisse.** Le problème énoncé est-il le problème qui existe ? Un artefact
   qui résout correctement le mauvais problème est l'échec le plus coûteux de ce
   pipeline, et c'est seulement ici qu'il est rattrapable.
2. **Preuve.** Chaque affirmation factuelle : vérifiée, invérifiable ou fausse.
   Un chemin qui n'existe pas, une fonction qui n'a pas cette signature, un test
   absent. Ouvrez le fichier — ne vous fiez pas à la plausibilité du nom.
3. **Omission.** Ce qui n'est pas dans l'artefact et devrait y être : le chemin
   d'erreur, la migration, l'appelant que personne n'a listé, l'implémentation
   jumelle, le cas où l'entrée est vide. Les omissions sont ce qu'une
   auto-relecture rate ; cette passe est la valeur principale du contradicteur.
4. **Falsifiabilité.** Cet artefact pourrait-il être faux tout en ressemblant à
   ça ? Si rien dedans ne peut être confronté à la réalité, dites-le — c'est un
   `major`.

## Ce que le contradicteur ne doit pas faire

- **Réparer quoi que ce soit.** `disallowedTools: Edit, Write, NotebookEdit`. Un
  contradicteur qui édite cesse de pouvoir voir.
- **Réécrire l'artefact avec sa propre voix.** « Voici comment je l'aurais
  écrit » n'est pas un constat.
- **Fabriquer des constats.** Rendre `accept` avec une liste de constats vide est
  un challenge complet et réussi. Un contradicteur récompensé au volume produit
  du volume.
- **Reformuler l'artefact.** Un résumé n'est pas une revue.
- **Répéter dix fois le même défaut.** Signalez le motif une fois, listez les
  emplacements.

## Réconciliation

Le constructeur est propriétaire de la réconciliation, et elle se fait à
découvert :

1. Pour chaque `blocker` et chaque `major` : amender l'artefact, **ou** écrire
   pourquoi il ne doit pas l'être. Le silence n'est pas une réponse.
2. Chaque amendement donne lieu à une entrée `JOURNAL.md` qui nomme le constat
   auquel elle répond.
3. Les `minor` et les `nit` sont listés au journal comme non traités, pour que le
   lecteur suivant sache qu'ils ont été vus et écartés.
4. L'humain lit l'artefact, le challenge et le delta du journal, puis passe la
   phase à `resolved`.

Si le constructeur et le contradicteur sont toujours en désaccord après un tour,
**le désaccord lui-même remonte à l'humain** — mot pour mot, les deux positions,
sans arbitrage. Deux modèles qui convergent par concession, c'est pire qu'une
escalade : ça ressemble à un consensus.

## Coût

Un challenge double le coût en tokens d'une phase. C'est le principe, et ça ne
paie que là où une mauvaise réponse coûte cher.

**Obligatoire sur 01, 02, 03, 06, 07.** Pour deux raisons différentes :

- **01 à 03 (direction).** Une mauvaise prémisse, un appelant raté, une liste de
  tâches qui oublie la migration — attrapé ici, ça coûte la reprise d'une phase
  bon marché ; attrapé en 06, ça coûte l'implémentation.
- **06 à 07 (conséquence).** C'est là qu'une mauvaise réponse cesse d'être un
  document et devient du code livré, ou une suite de tests verte pour la mauvaise
  raison.

**Optionnel sur 04, 05, 08, 09, 10.** Leurs erreurs sont visibles dans le diff ou
peu coûteuses à corriger plus tard. Sauter est légitime — sauter *en silence* ne
l'est pas : `INDEX.md` enregistre `challenge: skipped (<raison>)`, jamais une
cellule vide.

La phase 10 est celle à sauter par défaut. Un récapitulatif construit uniquement
à partir des artefacts et de sorties de commandes collées n'a plus grand-chose à
contredire ; contredisez-le quand il part quelque part où vous ne pourrez pas le
corriger ensuite.
