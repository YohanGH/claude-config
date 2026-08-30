---
phase: 10-recap
slug: <SLUG>
status: drafted
author: <modèle constructeur / mode>
date: <AAAA-MM-JJ>
base_sha: <sha>
head_sha: <sha>
---

# 10 · Récapitulatif — <SLUG>

> Construit à partir des artefacts, du diff et de sorties de commandes collées.
> Rien ici ne vient de la mémoire. Fait aussi office de description de pull
> request — écrit pour quelqu'un qui n'était pas là.

## Écarts

**En premier, avant le résumé.** Ce qui a été promis et pas construit, ce qui a
été construit et jamais planifié. Sans les adoucir.

| # | Écart | Type | Décidé par | Journal |
|---|-------|------|------------|---------|
| | | promis-non-construit / construit-non-planifié / forme-changée | | `<date>` |

<Si ce tableau est vide, écrivez « aucun » explicitement. Une section vide se lit
comme un oubli ; « aucun » se lit comme une affirmation, ce qui est bien ce que
c'est.>

## Ce que ça fait

<Trois lignes. Ce qu'un utilisateur peut désormais faire, ou ne peut plus faire.
Pas l'implémentation.>

## Promesse contre livraison

`03-tasks.md` face à `06-implementation.md` et au diff.

| Tâche | Promis | État | Preuve | Commit |
|-------|--------|------|--------|--------|
| T1 | | livrée / partielle / **abandonnée** | `<test>` passe · `<commande>` → `<sortie>` | `<sha>` |

**Tâches abandonnées.** <Identifiant, pourquoi, qui a décidé. Une tâche
abandonnée garde son identifiant pour toujours.>

## Dérive de périmètre

Dans les deux sens.

```text
$ git diff --name-only <base_sha>..HEAD
<coller>
```

| Sens | Fichier / changement | Expliqué par | Note |
|------|----------------------|--------------|------|
| modifié mais non planifié | `chemin` | aucun artefact | |
| planifié mais absent | | `03-tasks.md` T<n> | |

## Réponse à la réflexion

`01-reflection.md` a écrit ce qui rendrait ce build faux. Le seul endroit où ce
pipeline boucle sur lui-même.

| Condition de 01 | Toujours vraie ? | Preuve |
|-----------------|------------------|--------|
| <si ceci est vrai, la direction est mauvaise> | non / **oui** | |

<Une ligne « oui » ne bloque pas nécessairement le merge. Elle doit en revanche
être dite à voix haute, ici, là où quelqu'un peut agir dessus.>

## Confiance

Héritée de la section d'honnêteté de chaque phase. C'est la réponse à « à quel
point puis-je faire confiance à ça », et c'est pour ça que les phases précédentes
se sont donné la peine.

| Source | Ce qui n'est pas certain | Impact si c'est faux |
|--------|--------------------------|----------------------|
| `02-analysis.md` → Non vérifié | | |
| `07-tests.md` → `not verified` (<n> tests sur <n>) | | |
| `09-map.md` → arêtes sans preuve | | |
| Trous laissés ouverts dans `07-tests.md` | | |
| Challenges sautés | <phase>, parce que <raison> | |

**En une phrase.** <Ce sur quoi vous ne parieriez pas, et pourquoi.>

## Vérifications

```text
$ .claude/scripts/checks.sh --all
<coller — l'exécution réelle, au head_sha>
```

| Vérification | Résultat |
|--------------|----------|
| format · lint · typecheck · tests | |

<Une vérification en échec est rapportée en `fail` avec son erreur. Un
récapitulatif qui présente une suite en échec comme « globalement au vert » est le
seul mode de défaillance qui rend sans valeur tous les autres artefacts de ce
répertoire.>

## Encore ouvert

| # | Question | Pourquoi livrer n'y a pas répondu | Qui peut |
|---|----------|-----------------------------------|----------|
| Q<n> | | | |

## Suites à donner

Actionnables sans cette conversation.

| Quoi | Où | Pourquoi pas ici | Taille |
|------|-----|------------------|--------|
| | `file:line` / nouveau ticket | | |

## Piste des artefacts

| Phase | Statut | Challenge | Verdict |
|-------|--------|-----------|---------|
| 01 reflection … 09 map | | | |

<Recopié depuis `INDEX.md` à la clôture. Tout ce qui n'est pas `resolved` est
nommé ici avec sa raison.>
