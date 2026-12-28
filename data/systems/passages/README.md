# Passagens

Os lugares do mapa que levam a outro lugar: portais, cachoeiras, poços, degraus, estátuas de cidadania. Em `passages.toml`, cada linha é uma passagem:

```toml
{ at = [32600, 31866, 9], to = [32600, 31862, 9], level = 250, refusal = "You need level 250 to enter." },
```

| Campo | O que faz |
|---|---|
| `at` | Onde ela fica: x, y e andar. Pode ser uma lista de lugares |
| `to` | Para onde leva |
| `town` | No lugar de `to`, o número da cidade: leva ao templo dela |
| `citizen` | Com `town`: o jogador passa a morar lá |
| `use` | `true` para algo que se usa, em vez de pisar |
| `effect` | O efeito que se vê: `"teleport"` se não disser, `"none"` para nenhum |
| `says`, `tells` | O que aparece sobre a cabeça do jogador, ou como mensagem para ele |
| `achievement`, `times` | A conquista e quantas passagens ela pede |

Quem pode passar:

| Campo | O que pede |
|---|---|
| `level` | Este nível ou mais |
| `premium` | Conta premium |
| `vocations` | Só estas vocações, promovidas ou não: `["sorcerer", "druid"]` |
| `quest`, `least` | Uma missão e até onde ela precisa ter chegado (1 se não disser) |
| `refusal` | O que os outros leem |
| `back` | Para onde os outros vão. Se não disser, voltam de onde vieram |

Sem `to` nem `town`, a passagem só barra quem não pode entrar.

O destino precisa ser um piso livre. Se um campo estiver errado, o servidor avisa ao abrir e diz qual linha é, contando de cima para baixo.

Passagem que depende de uma missão, de um item ou do dia tem o próprio script, em `data/scripts/quests` ou `data/scripts/world`.
