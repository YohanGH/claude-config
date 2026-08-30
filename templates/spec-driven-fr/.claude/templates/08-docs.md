---
phase: 08-docs
slug: <SLUG>
status: drafted
author: <modèle constructeur / mode>
date: <AAAA-MM-JJ>
---

# 08 · Documentation — <SLUG>

> D'abord ce que ce changement a rendu **faux**, ensuite ce qui **manque**, puis
> ce qui est **mort**. Dans cet ordre — une doc périmée induit en erreur, une doc
> manquante se contente de ne pas aider.

## Surfaces inventoriées

Tout ce qu'un humain ou un modèle lit pour apprendre comment ça marche.

| Surface | Chemin | Touchée par ce changement | Vérifiée |
|---------|--------|---------------------------|----------|
| README | | oui / non | oui |
| Référence d'API | | | |
| CHANGELOG | | | |
| Runbook / exploitation | | | |
| Onboarding | | | |
| ADR | | | |
| Docstrings | | | |
| Exemples de code | | | |
| Texte des messages d'erreur | | | |
| Exemples de configuration | | | |
| `CLAUDE.md` | | | |

<Une surface avec « Vérifiée : non » est une surface qui ment peut-être en ce
moment même. Dites pourquoi elle n'a pas été vérifiée.>

## Passe 1 — rendu faux par ce changement

La passe qui compte. Une ligne par occurrence trouvée en grepant les symboles
renommés, signatures changées, options retirées, valeurs par défaut modifiées et
formes de réponse changées listées dans `02-analysis.md`.

| Ce qui a changé | Affirmation de la doc, désormais fausse | `file:line` | Corrigé | Commit |
|-----------------|------------------------------------------|-------------|---------|--------|
| <symbole renommé / défaut changé / option retirée> | <citez la phrase fausse> | | oui / **laissé, parce que** | `<sha>` |

**Couverture du grep.** <Les termes que vous avez cherchés, pour que la personne
suivante puisse relancer la recherche.>

```text
$ git grep -n -e "<terme>" -e "<terme>" -- <chemins de doc>
<coller>
```

## Passe 2 — manquant

Une entrée par chose qu'un utilisateur peut désormais faire, ou ne peut plus
faire. Pas par fonction.

| Changement visible par l'utilisateur | Documenté où | `file:line` | Commit |
|--------------------------------------|--------------|-------------|--------|
| | | | |

## Passe 3 — devenu mort

Les docs décrivant un comportement qui n'existe plus. Supprimées, pas archivées —
une page gardée « au cas où » est une page que quelqu'un trouve dans un an et
suit.

| Doc | Décrivait | Action | Commit |
|-----|-----------|--------|--------|
| | | supprimée / redirigée vers `<chemin>` | |

## CHANGELOG

Écrit pour quelqu'un qui met à jour : ce qui casse d'abord, quoi faire ensuite.

```markdown
<l'entrée, dans le format existant du dépôt>
```

## Affirmations vérifiées

Un exemple de code qu'on n'a pas exécuté est une supposition avec de la
coloration syntaxique.

| Affirmation / exemple | `file:line` | Vérifié comment | Résultat |
|-----------------------|-------------|-----------------|----------|
| | | exécuté / testé / lu le code | pass / **non vérifié** |

## Conditions de péremption

La ligne que tout le monde saute, et celle qui rend possible le grep du prochain
mainteneur.

| Doc touchée | Redevient fausse quand | Greper |
|-------------|------------------------|--------|
| `fichier` | <le changement qui l'invaliderait> | `<terme>` |

## Préexistant, délibérément laissé

Les problèmes de doc antérieurs à cette spec. Signalés, pas corrigés — les
corriger ici enterre le diff de ce changement dans un nettoyage que personne n'a
demandé à relire.

| Problème | `file:line` | Pourquoi laissé | Suite à donner |
|----------|-------------|-----------------|----------------|
| | | | |

## Questions ouvertes

| # | Question | Bloque | Qui peut répondre |
|---|----------|--------|-------------------|
| Q<n> | | | |
