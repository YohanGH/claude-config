---
description: Phase 02 — cartographier le code touché et ce qui casse autour, chaque affirmation vérifiée
argument-hint: <SLUG>
arguments: slug
disable-model-invocation: true
allowed-tools: Read Grep Glob Write Task Bash(git log:*) Bash(git show:*) Bash(git diff:*) Bash(git grep:*)
---

Phase 02 — analyse, pour **$slug**.

Lis `.claude/specs/$slug/01-reflection.md` et son fichier de challenge. La phase
01 doit être `resolved` dans `INDEX.md` ; si elle ne l'est pas, arrête-toi et
dis-le.

Tu cartographies la réalité, tu ne planifies pas le travail. Chaque ligne que tu
écris est soit un `file:line` vérifié, soit marquée non vérifiée. Il n'y a pas de
troisième catégorie.

## Méthode

1. **Cherche avant de lire.** Grep les noms du domaine tirés de la réflexion et
   les chaînes visibles par l'utilisateur (messages d'erreur, libellés, chemins de
   route). Ne grep pas d'identifiants génériques — `handler`, `data`, `process`
   coûtent cent lectures et ne répondent à rien.

2. **Lis le point d'entrée et ses tests en premier.** Les tests énoncent le
   contrat que le code est censé honorer, qui n'est généralement pas le contrat
   que le code honore réellement. Les deux comptent, et l'écart entre les deux est
   un constat.

3. **`git log -S"<symbole>"` sur chaque symbole que tu vas toucher.** Le dernier
   changement sur ce code nomme généralement la contrainte que la réflexion a
   oubliée. Cite le sujet du commit et sa date.

4. **Construis la carte d'impact.** Pour chaque symbole : ses appelants, ses
   tests, les contrats auxquels il participe (forme d'une réponse HTTP, type
   partagé, colonne en base, payload de file, clé de config, variable
   d'environnement), et ses **jumeaux** — le même motif implémenté ailleurs. Les
   jumeaux sont ce que les relecteurs attrapent et que les auteurs ratent, à tous
   les coups.

5. **Traque les références dynamiques.** Clés en chaîne, jetons d'injection de
   dépendances, tables de routes, noms d'événements, feature flags, résolutions de
   templates, réflexion, noms de classes sérialisés. Un renommage ne les fait
   jamais apparaître et aucun compilateur ne te préviendra.

6. **Si la recherche dépasse un paquet ou que tu lis plus d'une quinzaine de
   fichiers, délègue au sous-agent `scout`** avec `context: fork`. Le contenu des
   fichiers reste hors de cette conversation ; tu récupères la carte. Ce n'est pas
   une optimisation — un contexte plein de source que tu as déjà résumée est un
   contexte qui sera compacté avant la phase 06.

7. **Consigne ce que tu ne changes délibérément pas, avec la raison.** Les
   omissions silencieuses sont ce qui fait passer un changement pour négligent en
   relecture trois semaines plus tard.

8. **Estime la taille du diff.** Au-delà d'environ 400 lignes, propose un
   découpage avant que la phase 03 n'en fasse des tâches. Cette proposition est
   souvent la sortie la plus précieuse de tout ce pipeline.

## Sortie

Écris `.claude/specs/$slug/02-analysis.md` depuis
`.claude/templates/02-analysis.md`. Chaque chemin vérifié sous forme
`file:line` — un chemin qui se lit de façon plausible n'est pas un chemin vérifié,
et le contradicteur l'ouvrira. Rédige en français.

Mets `INDEX.md` à jour : phase 02 → `drafted`, plus toute nouvelle question
ouverte.

Rends compte, et rien d'autre :
- le rayon d'impact en cinq lignes,
- les contrats à risque,
- tout ce que tu n'as pas pu vérifier,
- l'estimation de taille, et le découpage si ça dépasse ~400 lignes.

**Arrête-toi là.** Aucun fichier source n'est édité dans cette phase.

Ensuite : `/spec-challenge $slug 02-analysis` — obligatoire sur cette phase.
