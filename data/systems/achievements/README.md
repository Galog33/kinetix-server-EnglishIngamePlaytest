# Conquistas

`achievements.toml` tem a lista: nome, texto, pontos e se é secreta. `number` é o que o cliente e o personagem guardam: nunca mude nem use de novo.

`rules.toml` diz como se ganha. Cada regra tem `achievement`, com o nome da conquista, e o que ela pede:

| Regra | O que pede |
|---|---|
| `[[outfit]]` | Uma das roupas de `looks`, com `addons`: 0 nenhum, 1 o primeiro, 2 o segundo, 3 os dois |
| `[[mount]]` | Uma das montarias de `mounts` |
| `[[bestiary]]` | `count` criaturas completas no bestiário; com `stars`, só as dessa dificuldade |
| `[[kill]]` | Matar `times` vezes os monstros de `monsters`, somados |
| `[[each]]` | Matar cada um de `monsters` pelo menos uma vez |
| `[[trip]]` | Viajar `times` vezes com os NPCs de `npcs`, ou com qualquer um |
| `[[quest]]` | Chegar aos valores de `steps` nas missões; com `monster`, também matar esse monstro |
| `[[repeated]]` | Cada missão de `quests` feita `times` vezes |

Mais uma, por exemplo:

```toml
[[kill]]
achievement = "Rat Hunter"
monsters = ["rat", "cave rat"]
times = 500
```

A conquista precisa estar em `achievements.toml`. Um nome ou campo errado é avisado ao abrir o servidor.

As que dependem de um gesto só, como usar um item, ficam no script dele: `player:count_toward("Bluebarian", 500)`.
