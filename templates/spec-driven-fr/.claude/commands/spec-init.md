---
description: Installer ce template dans le projet où il a été copié — détecter la stack, câbler les vérifications, vérifier que ça tourne
argument-hint: "[--force]"
arguments: force
disable-model-invocation: true
allowed-tools: Read Grep Glob Edit Write Bash(mkdir:*) Bash(git rev-parse:*) Bash(git status) Bash(git log:*) Bash(ls:*) Bash(cat:*) Bash(${CLAUDE_PROJECT_DIR}/.claude/scripts/checks.sh:*)
---

Installe le pipeline spec-driven dans **ce** projet. À lancer une seule fois,
après avoir copié le template.

Si `.claude/scripts/checks.sh` a déjà un bloc `CONFIGURE` rempli et que `$force`
n'est pas `--force`, arrête-toi et montre-moi la configuration actuelle à la
place. Relancer ça à l'aveugle écrase des commandes réglées à la main.

## 1 — Détecter la stack

Lis, dans cet ordre, et dis lesquels tu as trouvés :

| Regarder | Pour |
|----------|------|
| `package.json` → `scripts` | format, lint, typecheck, test |
| `Makefile` → cibles | `fmt`, `lint`, `check`, `test` |
| `pyproject.toml` / `tox.ini` / `noxfile.py` | ruff, black, mypy, pytest |
| `Cargo.toml` | `cargo fmt --check`, `cargo clippy`, `cargo test` |
| `go.mod` | `gofmt -l .`, `go vet`, `go test ./...` |
| `composer.json`, `Gemfile`, `build.gradle`, `*.csproj`, `mix.exs` | les équivalents |
| Config CI (`.github/workflows/`, `.gitlab-ci.yml`) | **l'autorité.** Ce que la CI lance est ce que la batterie doit lancer. |

**La CI gagne tous les désaccords.** Une batterie locale plus faible que la CI
produit des commits verts qui échouent au push, ce qui apprend à tout le monde à
ne plus lui faire confiance.

## 2 — Remplir le bloc CONFIGURE

Écris les quatre commandes dans `.claude/scripts/checks.sh` :

```bash
FORMAT_CMD=""
LINT_CMD=""
TYPECHECK_CMD=""
TEST_CMD=""
```

Règles :

- **Laisse une commande vide plutôt que de deviner.** Une commande vide est
  rapportée en `skip`, ce qui est honnête. Une mauvaise commande est rapportée en
  `fail`, et quelqu'un y passera un après-midi.
- Un langage sans étape de typecheck laisse `TYPECHECK_CMD` vide. C'est une
  configuration correcte, pas un manque.
- Préfère le wrapper du projet (`make lint`, `npm run lint`) à l'outil brut. Il
  survit à un changement d'outil ; l'invocation brute non.

## 3 — Vérifier que ça tourne vraiment

```bash
.claude/scripts/checks.sh --quick
```

Colle la sortie. Si le code de retour est `2`, rien n'a été configuré — dis-le
franchement plutôt que d'annoncer un succès. Si une vérification échoue sur un
arbre propre, cet échec est **préexistant** : signale-le, ne le corrige pas, ne
l'affaiblis pas.

## 4 — Câbler les chemins

| Élément | Par défaut | À ajuster vers |
|---------|-----------|----------------|
| Carte canonique | `docs/architecture/map.md` | là où ce projet range sa doc — mets à jour `commands/spec-map.md` et `templates/09-map.md` ensemble |
| Artefacts de spec | `.claude/specs/` | à garder, sauf si le projet a déjà une convention |

Crée `.claude/specs/` avec un `.gitkeep`.

## 5 — Me demander pour les artefacts dans git

Ne décide pas celle-là. Demande, et attends :

> **Commiter les artefacts de spec, ou les gitignorer ?**
> Commités : le raisonnement est relisible dans la PR et survit à la branche —
> et chaque spec ajoute dix fichiers au dépôt pour toujours.
> Ignorés : le dépôt reste propre — et `10-recap.md` devient la seule trace, sans
> rien derrière une fois la branche supprimée.

Applique la réponse au `.gitignore` et consigne-la dans le `CLAUDE.md` du projet.

## 6 — Laisser un pointeur, pas une copie

Ajoute au `CLAUDE.md` racine du projet — trois lignes, pas plus :

```markdown
## Pipeline spec-driven

Le travail de fonctionnalité passe par `/spec <slug>`. Le contrat est
`.claude/conventions/pipeline.md` ; les artefacts vivent dans
`.claude/specs/<slug>/`. Batterie qualité : `.claude/scripts/checks.sh`.
```

Ne colle pas les règles du pipeline dans `CLAUDE.md`. Ce fichier est relu à
chaque session et chaque ligne se paie à chaque tour — un pointeur coûte trois
lignes, une copie coûte les mêmes tokens indéfiniment.

## Sortie

Rends compte, et rien d'autre :

| | |
|---|---|
| Stack détectée | |
| Commandes câblées | format · lint · typecheck · tests — avec la valeur de chacune |
| Laissées vides | lesquelles, et pourquoi |
| `checks.sh --quick` | la ligne de résultat collée |
| Échecs préexistants | |
| Chemin de la carte | |
| Artefacts dans git | commités / ignorés — selon ma réponse |
| Deviné, non vérifié | **tout ce que tu as inféré sans le lire** |

Cette dernière ligne est celle qui compte. Une installation qui a deviné faux en
silence se découvre trois phases plus tard, au milieu d'autre chose.

**Arrête-toi là.** Ne démarre pas de spec. Ne commite pas — je regarde le
câblage d'abord.
