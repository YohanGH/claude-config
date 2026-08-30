# Le contrat du pipeline

Chaque commande, agent et hook de ce template lit ce fichier. Il définit **où
vivent les artefacts**, **comment ils s'appellent**, et **ce que signifie le
statut d'une phase**. Changez-le ici et tout le reste suit ; changez-le ailleurs
et le pipeline dérive.

## Langue

Les artefacts, les entrées de journal, les commentaires de code et les rapports
sont **rédigés en français**. Ce qui reste en anglais est délibéré : les noms de
commandes, de fichiers et d'agents, les statuts de phase, les verdicts et les
niveaux de sévérité sont des **identifiants**, pas de la prose. Ils sont parsés
par les commandes et cités par la documentation — les traduire casse le pipeline.

Restent donc en anglais, tels quels : `todo`, `drafted`, `challenged`,
`resolved`, `stale`, `accept`, `revise`, `reject`, `blocker`, `major`, `minor`,
`nit`, `pending`, `done`, `skipped`, `SCAFFOLD:`, les noms de fichiers
(`01-reflection.md`…), les noms de commandes (`/spec-reflect`…) et les noms
d'agents (`challenger`, `scout`).

Les messages de commit suivent la convention du dépôt hôte. Si celui-ci écrit ses
commits en anglais, continuez en anglais — c'est son historique, pas celui de ce
template.

## Deux axes de fichiers

Le workflow se gère sur deux fichiers au niveau du pilotage, et deux fichiers par
phase au niveau du travail.

### Axe 1 — pilotage (2 fichiers, un jeu par fonctionnalité)

| Fichier | Nature | Écrit par |
|---------|--------|-----------|
| `INDEX.md` | **État mutable.** Où on en est, le statut de chaque phase, le verdict du challenge, les questions ouvertes qui bloquent encore. Reflète toujours *maintenant*. | Chaque commande de phase, à l'entrée et à la sortie |
| `JOURNAL.md` | **Historique append-only.** Les décisions avec leur raison, les écarts par rapport à un artefact approuvé, les retours en arrière. Jamais édité, jamais réordonné, jamais supprimé. | Chaque commande de phase, plus l'étape de réconciliation |

La séparation est délibérée. `INDEX.md` répond à *où en sommes-nous* ;
`JOURNAL.md` répond à *comment on en est arrivé là, et à quoi on a décidé de
renoncer*. Un seul fichier ne peut pas faire les deux : un fichier d'état qui
accumule un historique devient illisible, et un historique qu'on réécrit cesse
d'être une preuve.

### Axe 2 — par phase (2 fichiers)

| Fichier | Rôle | Auteur |
|---------|------|--------|
| `NN-<phase>.md` | L'**artefact**. La proposition, puis la version amendée après réconciliation. C'est la sortie de la phase et l'entrée de la suivante. | Constructeur (IA A) |
| `NN-<phase>.challenge.md` | La **contradiction**. Ce qui est faux, manquant, supposé ou invérifiable dans l'artefact — avec un verdict. | Contradicteur (IA B) |

L'artefact est amendé sur place après réconciliation ; le fichier de challenge
n'est jamais réécrit. L'artefact montre donc toujours la vérité du moment, et le
fichier de challenge conserve ce qu'il a fallu argumenter pour y arriver.

## Arborescence

```text
.claude/specs/<slug>/
├── INDEX.md                       pilotage : état
├── JOURNAL.md                     pilotage : historique append-only
├── 01-reflection.md               + 01-reflection.challenge.md
├── 02-analysis.md                 + 02-analysis.challenge.md
├── 03-tasks.md                    + 03-tasks.challenge.md
├── 04-pseudocode.md               + 04-pseudocode.challenge.md
├── 05-comments.md                 + 05-comments.challenge.md
├── 06-implementation.md           + 06-implementation.challenge.md
├── 07-tests.md                    + 07-tests.challenge.md
├── 08-docs.md                     + 08-docs.challenge.md
├── 09-map.md                      + 09-map.challenge.md
└── 10-recap.md                    + 10-recap.challenge.md
```

`<slug>` est en kebab-case et reste stable toute la vie de la fonctionnalité — il
apparaît dans les pieds de commit et dans le récapitulatif. Utilisez l'identifiant
du ticket quand il y en a un (`PROJ-1234`), le nom de la fonctionnalité sinon
(`rate-limit-login`).

## Les dix phases

| # | Slug | Question à laquelle elle répond | Définition de « fini » |
|---|------|--------------------------------|------------------------|
| 01 | `reflection` | Quel problème résout-on réellement, et qu'est-ce qui rendrait ce build faux ? | Options pesées, une choisie avec sa raison, questions ouvertes listées comme questions |
| 02 | `analysis` | Quel code est touché, et qu'est-ce qui casse autour ? | Chaque affirmation est un `file:line` vérifié ; jumeaux et références dynamiques couverts |
| 03 | `tasks` | Quel est le plus petit ensemble ordonné d'étapes vérifiables ? | Chaque tâche a une condition de fin observable et une phase propriétaire |
| 04 | `pseudocode` | Quel est l'algorithme, avant toute syntaxe ? | Flot de contrôle, formes de données, chemins d'erreur — aucun code spécifique à un langage |
| 05 | `comments` | La forme prévue survit-elle au contact des vrais fichiers ? | Commentaires d'intention écrits dans les vrais fichiers source ; pas encore de logique |
| 06 | `implementation` | Est-ce que ça marche, et est-ce couvert là où ça a été écrit ? | Commentaires remplis ; chaque tâche commitée au vert **avec ses tests unitaires dans le même commit** |
| 07 | `tests` | Le saurait-on si ça cassait ? | Couverture de bout en bout, trous laissés par les tests unitaires de 06, et sortie d'exécution réelle collée |
| 08 | `docs` | Qu'a-t-on appris à la personne suivante ? | Chaque changement visible par l'utilisateur reflété dans la doc, avec le diff qui le prouve |
| 09 | `map` | À quoi ressemble le projet maintenant ? | Diagramme et cartographie régénérés, dérive nommée par rapport à la version précédente |
| 10 | `recap` | Qu'est-ce qui était promis, livré, abandonné ? | Construit uniquement à partir des artefacts, du diff et de la sortie des tests — jamais de mémoire |

Les phases 01 à 04 n'écrivent aucun code source. La phase 05 n'écrit que des
commentaires. C'est cette frontière qui rend les checkpoints précoces bon marché
à rejeter.

Les tests unitaires s'écrivent en **06**, dans le même commit que le code qu'ils
couvrent — une tâche n'est pas verte sans eux. La phase 07 n'écrit pas le premier
test unitaire : elle couvre les chemins qui traversent des frontières de
processus, traque les trous laissés par 06, et produit la sortie d'exécution qui
prouve tout ça. La doc (08) et la carte (09) restent après l'implémentation :
elles décrivent ce qui a été construit, et le décrire avant que ça existe est
exactement la façon dont une doc commence à mentir.

**Le challenge est obligatoire sur 01, 02, 03, 06 et 07.** Trois phases de
direction — là où une mauvaise réponse coûte le moins cher à corriger — et deux de
conséquence, là où une mauvaise réponse devient du code livré. Sur 04, 05, 08, 09
et 10 le challenge est proposé et peut être sauté ; le saut est enregistré dans
`INDEX.md` sous la forme `challenge: skipped (<raison>)`, jamais laissé vide.
Voir [`conventions/challenge.md`](challenge.md).

## Statut de phase

Enregistré dans `INDEX.md`, un par phase :

| Statut | Signification |
|--------|---------------|
| `todo` | Pas commencée |
| `drafted` | Artefact écrit, pas encore contredit |
| `challenged` | Fichier de challenge écrit, verdict en attente de réconciliation |
| `resolved` | Réconciliée et approuvée par un humain — la phase suivante peut démarrer |
| `stale` | Une phase amont a changé après la résolution de celle-ci ; relancer ou justifier |

Seul un humain fait passer une phase à `resolved`. C'est ça, le checkpoint, et
c'est la seule chose de ce pipeline qui ne soit pas automatisée.

## Verdicts de challenge

Chaque `*.challenge.md` se termine par exactement un verdict :

| Verdict | Signification | Conséquence |
|---------|---------------|-------------|
| `accept` | Aucun constat ne change la phase suivante | L'artefact tient tel qu'écrit |
| `revise` | Des constats changent l'artefact mais pas sa direction | Le constructeur amende l'artefact et journalise chaque changement |
| `reject` | La prémisse est fausse — la phase suivante construirait la mauvaise chose | La phase est relancée de zéro ; l'ancien artefact est journalisé, pas supprimé |

Un challenge sans aucun constat est un `accept` valide. Un contradicteur qui
fabrique des constats pour paraître utile est pire que pas de contradicteur du
tout — voir [`conventions/challenge.md`](challenge.md).

## Obsolescence

Quand l'artefact d'une phase `resolved` est édité, toutes les phases `resolved`
en aval passent `stale`. Le pipeline ne les relance pas en silence : il les
marque et s'arrête. Relancer est une décision, et elle va au journal.

C'est la règle qui garde les artefacts dignes de confiance six mois plus tard.
Sans elle, un répertoire de spec devient un tas de documents qui décrivent trois
versions différentes de la même fonctionnalité, sans que personne puisse dire
laquelle.

## Règles qui ne plient pas

1. **L'artefact sur disque est la source de vérité, pas la conversation.** Les
   longues sessions se compactent. Relisez le fichier ; ne travaillez pas depuis
   un résumé.
2. **`JOURNAL.md` est append-only.** Corriger une entrée de journal, c'est en
   ajouter une nouvelle qui la remplace, datée.
3. **Aucune phase ne démarre avant que la précédente soit `resolved`.** Toute la
   valeur du pipeline tient à ce qu'une mauvaise direction soit attrapée en phase
   01, pas en phase 06.
4. **Les affirmations invérifiables sont marquées, pas lissées.** `file:line` ou
   ça n'a pas eu lieu ; une sortie de commande collée ou la vérification n'a pas
   tourné.
5. **Une question ouverte reste ouverte.** Une question résolue par une hypothèse
   est une décision — elle passe dans les Décisions avec sa raison, ou elle reste
   une question.
