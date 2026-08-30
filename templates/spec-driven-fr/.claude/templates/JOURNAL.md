# <SLUG> — journal

> **Append-only.** N'éditez jamais une entrée, ne réordonnez jamais, ne
> supprimez jamais. Pour corriger une entrée, ajoutez-en une nouvelle qui la
> remplace et qui pointe vers elle.
>
> Une entrée par : décision prise, écart par rapport à un artefact approuvé,
> challenge réconcilié, phase résolue, phase marquée `stale`.

Format d'entrée — copiez le bloc, remplissez-le, ajoutez-le **en bas** :

```markdown
## <AAAA-MM-JJ HH:MM> · <phase> · <décision|écart|réconciliation|résolution|obsolescence>

**Quoi.** Une phrase, au passé, disant ce qui a changé.

**Pourquoi.** La contrainte ou la preuve qui l'a imposé — pas la préférence.

**Au lieu de.** L'option non retenue, et ce qu'elle aurait coûté.

**Répond à.** `<identifiant du constat de challenge>` en cas de réconciliation, sinon `—`.

**Remplace.** Lien vers l'entrée que celle-ci remplace, sinon `—`.
```

---

## <AAAA-MM-JJ HH:MM> · 00-init · résolution

**Quoi.** Ouverture du répertoire de spec pour `<SLUG>`.

**Pourquoi.** <Le déclencheur : ticket, incident, demande. Une ligne.>

**Au lieu de.** —

**Répond à.** —

**Remplace.** —
