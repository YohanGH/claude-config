---
phase: 07-tests
slug: <SLUG>
status: drafted
author: <modèle constructeur / mode>
date: <AAAA-MM-JJ>
---

# 07 · Tests — <SLUG>

> Les tests unitaires ont été écrits en phase 06, dans le commit de la tâche
> qu'ils couvrent. Cette phase ajoute la couverture de bout en bout, traque les
> trous laissés par 06, et produit la sortie d'exécution.
>
> La question ici n'est pas *est-ce que ça marche*. C'est **le saurait-on si ça
> cassait ?**

## Bout en bout

Un par chemin visible par l'utilisateur issu de `01-reflection.md`, pas par
fonction. Ce sont les tests qui doivent encore avoir du sens après un refactoring.

| Test | Chemin couvert | Frontières réellement traversées | Commit |
|------|----------------|----------------------------------|--------|
| `<nom>` (`file:line`) | | HTTP · base · file · système de fichiers · tiers | `<sha>` |

<Si tous les collaborateurs d'une ligne sont mockés, c'est un test unitaire avec
plus de mise en place. Dites-le et soit promouvez-le, soit abandonnez
l'affirmation.>

## Ce que chaque test attraperait

La colonne qui sépare la couverture de la décoration. Nommez le changement qui
fait échouer le test. Si vous n'y arrivez pas, le test n'affirme rien.

| Test | Le supprimer / le casser fait échouer |
|------|----------------------------------------|
| `<nom>` | |

## Trous bouchés

| Source | Trou | Test ajouté | Commit |
|--------|------|-------------|--------|
| mode de défaillance F<n> de `04-pseudocode.md` | | `<nom>` | `<sha>` |
| cas faux-silencieux | | | |
| borne : vide / un / plusieurs / max / null | | | |
| contrat à risque de `02-analysis.md` | | | |
| motif jumeau en `file:line` | | | |

## Trous laissés ouverts

Délibérés, avec une raison. Le trou qui mord est celui qui n'a pas été listé.

| Trou | Pourquoi laissé | Risque si ça casse | Suite à donner |
|------|-----------------|--------------------|----------------|
| | | | |

## Échec pour la bonne raison

Un test qui passe contre du code cassé est pire que pas de test. Casser le code
et regarder le test passer au rouge est la seule façon d'en trouver un.

**Recommandé, non bloquant.** Ça coûte un aller-retour par test. Ce qui n'est
pas optionnel, c'est l'honnêteté de ce tableau : chaque nouveau test a une ligne,
et un test que vous n'avez pas vérifié est `not verified` — jamais vide, jamais
`yes`.

| Test | Code cassé comment | A échoué comme prévu | Restauré |
|------|--------------------|----------------------|----------|
| `<nom>` | <le changement d'une ligne que vous avez fait> | yes / **no** / `not verified` | oui |

- Une ligne **`no`** est un constat, pas un détail — ce test affirme autre chose
  que ce que dit son nom.
- Une ligne **`not verified`** n'est pas un défaut. C'est une limite connue de ce
  que cette suite prouve, et elle voyage : dans le challenge, et dans la
  déclaration de confiance de `10-recap.md`.

| | |
|---|---|
| Nouveaux tests | <n> |
| Vérifiés comme échouant correctement | <n> |
| `not verified` | <n> |

## Instabilité

Nouveaux tests de bout en bout, lancés trois fois.

| Test | Exéc. 1 | Exéc. 2 | Exéc. 3 | Verdict |
|------|---------|---------|---------|---------|
| `<nom>` | pass | pass | pass | stable |

<Deux sur trois, c'est un test en échec qui n'a pas encore été diagnostiqué, pas
un test « qui passe la plupart du temps ».>

## Batterie complète

Sortie réelle. Pas un résumé, pas « tout est vert ».

```text
$ .claude/scripts/checks.sh --all
<coller>
```

| Vérification | Résultat | Notes |
|--------------|----------|-------|
| format | pass / fail / skip | |
| lint | | |
| typecheck | | |
| tests | | <n> passés / <n> échoués / <n> sautés |

## Échecs préexistants

Les échecs que ce changement n'a pas introduits. Prouvez-le — `git stash`,
relancer, restaurer — et dites que vous avez vérifié.

| Échec | Préexistant | Comment prouvé | Propriétaire |
|-------|-------------|----------------|--------------|
| | oui | `git stash` + relance au `<sha>` | |

## Rien n'a été affaibli

| | |
|---|---|
| Tests sautés ou supprimés pour atteindre le vert | aucun / **<lesquels, et pourquoi ce n'est pas un blocker>** |
| Assertions relâchées | aucune / |
| Règles de lint désactivées | aucune / |
| `--no-verify` utilisé | non / |

<Tout ce qui n'est pas « aucun » ici est un `blocker` pour le challenge,
systématiquement.>

## Questions ouvertes

| # | Question | Bloque | Qui peut répondre |
|---|----------|--------|-------------------|
| Q<n> | | | |
