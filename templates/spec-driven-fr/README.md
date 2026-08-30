<!-- Langue : [English](../spec-driven/README.md) · Français -->

# Template — spec-driven (FR)

La configuration Claude Code de [`spec-driven`](../spec-driven/README.md), dont
**toute la prose est en français** : les commandes, les agents, les conventions
et les treize squelettes d'artefacts. Claude lit ses instructions en français et
rédige les artefacts en français.

Ce n'est pas une traduction de la présentation — c'est la config elle-même. La
présentation traduite, elle, est dans
[`docs/fr/template-spec-driven.md`](../../docs/fr/template-spec-driven.md).

## Quand ça vaut le coup

| Ça vaut le coup | Ça ne le vaut pas |
|-----------------|-------------------|
| Construire la mauvaise chose coûterait cher | Une coquille, un texte, une montée de version |
| Quelqu'un d'autre maintiendra ça | Vous le supprimerez la semaine prochaine |
| La décision devra être défendable plus tard | La décision est évidente |
| Le travail dépasse une fenêtre de contexte | Ça tient en une séance |

Ne lancez pas dix phases sur un changement de deux lignes. L'honnêteté du
pipeline repose sur le fait que les gens le croient digne d'être rempli, et rien
ne détruit ça plus vite que d'écrire une réflexion sur un bump de dépendance.

## Ce qui est traduit, ce qui ne l'est pas

C'est la seule chose à comprendre avant de l'utiliser.

| Traduit en français | Reste en anglais |
|---------------------|------------------|
| Le corps des commandes, des agents et des conventions | Les noms de commandes : `/spec`, `/spec-reflect`, `/spec-analyze`… |
| Les `description:` du frontmatter (ce que Claude lit pour choisir) | Les clés de frontmatter : `name`, `tools`, `model`, `allowed-tools` |
| Les titres et le contenu des squelettes d'artefacts | Les noms de fichiers : `01-reflection.md`, `INDEX.md`, `JOURNAL.md` |
| Les messages humains de `checks.sh` | Les statuts : `todo`, `drafted`, `challenged`, `resolved`, `stale` |
| Les artefacts produits, les entrées de journal, les commentaires de code | Les verdicts : `accept`, `revise`, `reject` |
| Les rapports de fin de phase | Les sévérités : `blocker`, `major`, `minor`, `nit` |
| | Le marqueur `SCAFFOLD:` et le jeton `CHECKS_RESULT` |

La raison est simple : ces valeurs-là sont des **identifiants**, pas de la prose.
Les commandes les parsent, `INDEX.md` les stocke, et
[`docs/`](../../docs/) les cite. Les traduire casserait la réconciliation et
désynchroniserait les deux templates de leur documentation commune.

La règle est écrite dans
[`.claude/conventions/pipeline.md`](.claude/conventions/pipeline.md), section
*Langue* — c'est le fichier que chaque commande lit.

**Les messages de commit** suivent la langue du dépôt hôte, pas celle de ce
template. Si votre historique est en anglais, il le reste.

## Le pipeline, en une table

Identique au template anglais — dix phases, un artefact par phase, un arrêt entre
chacune.

| # | Commande | Répond à | Challenge |
|---|----------|----------|-----------|
| 01 | `/spec-reflect` | Quel est vraiment le problème, et qu'est-ce qui rendrait ce build faux ? | **obligatoire** |
| 02 | `/spec-analyze` | Quel code est touché, et qu'est-ce qui casse autour ? | **obligatoire** |
| 03 | `/spec-tasks` | Quel est le plus petit ensemble ordonné d'étapes vérifiables ? | **obligatoire** |
| 04 | `/spec-pseudo` | Quel est l'algorithme, avant toute syntaxe ? | optionnel |
| 05 | `/spec-comment` | La forme prévue survit-elle au contact des vrais fichiers ? | optionnel |
| 06 | `/spec-implement` | Est-ce que ça marche, et est-ce couvert ? | **obligatoire** |
| 07 | `/spec-test` | Le saurait-on si ça cassait ? | **obligatoire** |
| 08 | `/spec-docs` | Qu'est-ce que ce changement a rendu *faux* ? | optionnel |
| 09 | `/spec-map` | À quoi ressemble le projet maintenant ? | optionnel |
| 10 | `/spec-recap` | Qu'est-ce qui était promis, livré, abandonné ? | sauté par défaut |

`/spec <slug>` les enchaîne avec un arrêt entre chacune.

Le raisonnement derrière ce découpage — les deux axes de fichiers, la propagation
de l'obsolescence, pourquoi seul un humain pose `resolved` — est dans
[`docs/fr/template-spec-driven.md`](../../docs/fr/template-spec-driven.md).

## Arborescence

```text
spec-driven-fr/
└── .claude/
    ├── settings.json               # permissions — refuse --no-verify d'office
    ├── conventions/
    │   ├── pipeline.md             # LE contrat : arborescence, phases, statuts, langue
    │   └── challenge.md            # ce qu'est une contradiction légitime
    ├── commands/
    │   ├── spec.md                 # l'orchestrateur
    │   ├── spec-init.md            # à lancer une fois, dans le projet hôte
    │   ├── spec-new.md             # ouvre un répertoire de spec
    │   ├── spec-challenge.md       # fait tourner le côté B
    │   └── spec-{reflect,analyze,tasks,pseudo,comment,
    │              implement,test,docs,map,recap}.md
    ├── agents/
    │   ├── challenger.md           # modèle B — disallowedTools: Edit, Write
    │   └── scout.md                # lit beaucoup de fichiers, rend une petite carte
    ├── templates/
    │   ├── INDEX.md  JOURNAL.md  challenge.md
    │   └── 01-reflection.md … 10-recap.md
    ├── scripts/
    │   └── checks.sh               # l'unique batterie qualité, câblée par /spec-init
    └── specs/
        └── <slug>/                 # les artefacts atterrissent ici
```

## Démarrer

```bash
cp -r templates/spec-driven-fr/.claude/* votre-projet/.claude/
```

Puis, dans ce projet :

```text
/spec-init
```

Il détecte la stack, câble `checks.sh` (la CI gagne tous les désaccords), vous
demande si les artefacts vont dans git, et laisse un pointeur de trois lignes dans
`CLAUDE.md` — pas une copie des règles, parce que `CLAUDE.md` est relu à chaque
session et que chaque ligne se paie à chaque tour.

Puis, par fonctionnalité :

```text
/spec rate-limit-login
```

Le `<slug>` reste en kebab-case ASCII, sans accent : il finit dans des noms de
répertoires, des pieds de commit et des noms de branches.

## Deux modèles, pas deux avis

Un modèle ne voit pas ses propres omissions, et une fois qu'il a argumenté pour
un design, cet argument est dans son contexte. Donc le constructeur construit, le
contradicteur contredit, et **un humain arbitre** — le pipeline n'a délibérément
aucune étape d'arbitrage.

`/spec-challenge` s'arrête *avant* la réconciliation, pour que le constructeur ne
reçoive jamais les constats et ne les résolve pas dans le même souffle.

Trois modes, par indépendance croissante : le sous-agent `challenger`, une seconde
session sur un autre modèle, ou le modèle d'un fournisseur externe avec un
aller-retour manuel. Utilisez le troisième sur les phases 01 à 03, là où un mauvais
cadrage est l'erreur que toutes les phases suivantes amplifient fidèlement.

Les modes de défaillance de ce dispositif — convergence complaisante, constats
fabriqués, angles morts partagés, arbitrage par la partie intéressée — et la
contre-mesure intégrée pour chacun sont dans
[`docs/fr/dual-ai-challenge.md`](../../docs/fr/dual-ai-challenge.md).

## Faire tourner le côté B sur un modèle externe

C'est le mode le plus indépendant, et le seul point où la langue demande une
attention particulière : demandez explicitement au modèle externe de **répondre en
français en conservant les identifiants anglais** du contrat, sinon il vous rendra
un challenge en anglais que la réconciliation lira quand même, mais qui rompra la
cohérence du répertoire de spec.

Le contrat que sa sortie doit suivre est
[`.claude/conventions/challenge.md`](.claude/conventions/challenge.md).

## Rapport avec le template anglais

Ce sont **deux copies indépendantes**, pas une source et sa traduction générée.
Un template se copie *en entier* dans un projet ; il ne peut pas dépendre de la
présence d'un autre.

Conséquence à connaître : si vous modifiez une règle dans l'un, l'autre ne suit
pas. Choisissez celui que votre équipe utilise et faites-y vos ajustements —
maintenir les deux en parallèle n'a d'intérêt que si vous publiez les deux.

## Adapter

| Votre contexte | Changement |
|----------------|------------|
| La doc n'est pas dans `docs/` | Le chemin de la carte dans `commands/spec-map.md` et `templates/09-map.md` — changez les deux |
| Les artefacts ne doivent pas être dans git | `/spec-init` demande ; gitignorez `.claude/specs/` |
| Moins de phases | Supprimez 04, 05, 09. Gardez 01 à 03 et 10 — ce sont elles qui portent l'essentiel de la valeur |
| Une barrière au commit | Enveloppez `checks.sh` dans un hook `PreToolUse` — voir [`enterprise-monorepo`](../enterprise-monorepo/.claude/hooks/pre-commit-gate.sh) pour le protocole de code de sortie |
| Un autre modèle contradicteur | `model:` dans `agents/challenger.md`, ou faites-le tourner entièrement hors session |
| Vous voulez aussi les identifiants en français | Renommez les fichiers de `templates/` et les commandes de manière cohérente, et mettez à jour `conventions/pipeline.md` — les statuts et verdicts sont parsés à quatre endroits : `spec-challenge.md`, `spec.md`, `INDEX.md` et `challenge.md` |

## Ce que ce n'est pas

Ce n'est pas une façon de déléguer le jugement. Chaque checkpoint existe parce
qu'un humain décide : est-ce le bon problème, est-ce le bon plan, est-ce
mergeable. Le pipeline supprime la variance dans *la façon dont le travail est
préparé, contredit et rapporté* — pas la décision de savoir s'il est correct.

## Voir aussi

- [`templates/spec-driven/`](../spec-driven/README.md) — la version anglaise du
  même template
- [`docs/fr/template-spec-driven.md`](../../docs/fr/template-spec-driven.md) — la
  présentation détaillée, en français
- [`docs/fr/dual-ai-challenge.md`](../../docs/fr/dual-ai-challenge.md) — la
  méthode à deux modèles et ses modes de défaillance
- [`docs/fr/ticket-workflow.md`](../../docs/fr/ticket-workflow.md) — le pipeline
  plus léger en quatre étapes, pour le travail piloté par tickets
- [`docs/fr/choosing-a-primitive.md`](../../docs/fr/choosing-a-primitive.md) —
  pourquoi chaque étape ici est une commande, un agent ou une convention
