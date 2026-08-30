---
phase: 04-pseudocode
slug: <SLUG>
status: drafted
author: <modèle constructeur / mode>
date: <AAAA-MM-JJ>
---

# 04 · Pseudo-code — <SLUG>

> L'algorithme, pas l'implémentation. Pas d'imports, pas de noms de frameworks,
> pas d'idiomes de langage. Si un nom de framework apparaît ci-dessous, cette
> phase a cessé de faire son travail.
>
> Un bloc par tâche de `03-tasks.md` ayant une logique non triviale. Les tâches
> triviales disent « pas d'algorithme » et tiennent en une ligne.

## T<n> — <titre de la tâche>

### Données

| | Forme | Peut être vide / null ? | Notes |
|---|-------|-------------------------|-------|
| Entrée | | | |
| Sortie | | | |
| Persisté | | | |

**Invariants.** Vrais avant, pendant et après. Ils deviennent des assertions en
06 et des noms de tests en 07.

- <invariant>

### Étapes

```text
soit     <entrée, avec sa forme>
exige    <précondition, et ce qui se passe quand elle ne tient pas>

1. <étape>
2. pour chaque <élément> dans <collection>      # note : la collection peut être vide
     a. <étape>
     b. si <condition> alors <étape> sinon <étape>
3. <étape>

rend     <sortie, avec sa forme>
garantit <postcondition>
```

### Modes de défaillance

Autant de place que le chemin heureux, sinon la phase n'est pas finie. Une ligne
par façon dont ça peut mal tourner — y compris celles que le code ne peut pas
empêcher.

| Ce qui échoue | Ce que voit l'appelant | Ce qui reste derrière | Récupérable |
|---------------|------------------------|-----------------------|-------------|
| | erreur / résultat partiel / valeur par défaut silencieuse | écriture partielle / verrou / fichier temporaire / rien | oui / non |

**Faux-silencieux.** <La défaillance qui produit une réponse fausse plausible au
lieu d'une erreur. S'il n'y en a pas, dites-le et pourquoi. S'il y en a une, c'est
elle qui doit avoir un test en phase 07.>

### Concurrence et ordonnancement

| Hypothèse | Tient parce que | Casse si |
|-----------|-----------------|----------|
| ex. mono-thread, pas d'état partagé | | |

### Idéal contre ce que le code permet

| | Forme | Coût |
|---|-------|------|
| Idéal | | |
| Retenu | | |

**Pourquoi la différence.** <La contrainte de `02-analysis.md` qui l'impose, avec
son `file:line`. S'il n'y a pas de différence, écrivez « aucune » — n'en inventez
pas une.>

### Non spécifié ici

Délibérément laissé à la phase 06. Listé pour que 06 les décide par choix, pas
par accident.

- <nommage / agencement des fichiers / quel utilitaire réutiliser>

---

## T<n+1> — <titre de la tâche>

<répéter, ou : **Pas d'algorithme.** <une ligne disant pourquoi — changement de
config, renommage mécanique, fichier généré>>

---

## Questions ouvertes

| # | Question | Bloque | Qui peut répondre |
|---|----------|--------|-------------------|
| Q<n> | | T<n> | |
