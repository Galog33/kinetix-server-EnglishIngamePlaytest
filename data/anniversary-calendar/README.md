# Calendário de aniversário

Uma janela com um presente por dia, de 1º de dezembro a 7 de janeiro, e uma montaria para quem pegou muitos. Tudo fica em `anniversary-calendar.toml`: mude, salve e abra o servidor de novo. Um valor errado aparece no console com o dia e o motivo, e o servidor não abre até ser corrigido.

Dar cada presente e a montaria uma vez só é com o servidor. O dia muda no server save.

## O que se costuma mudar

- **As datas:** `first_day` e `until`. Mudar `first_day` começa um calendário novo, do zero para todos. O cliente escreve "December 01" no primeiro dia, seja qual for a data.
- **Os presentes:** cada `[[day]]` dá uma ou mais coisas:

| Na hora | Por algum tempo, em porcentagem |
|---|---|
| `cosmetic_tokens`, `prey_wildcards`, `hunting_points`, `bounty_points`, `presents` | `loot`, `bestiary`, `weapon_experience`, `bounty_experience`, `onslaught`, `ruse`, `momentum`, `transcendence`, `amplification` |

- **Quanto os bônus duram:** `favor_minutes`. Só conta o tempo em luta. Um bônus novo troca o anterior, e o cliente pergunta antes.
- **Experiência:** cada presente pego soma `experience`, até `most_experience`.
- **A montaria:** quantos presentes ela pede, desde quando e quais são, em `[mount]`. O NPC Desmond Cheers, no depósito de Thais, usa estes valores.
- **Desligar:** apague a pasta, ou todos os `[[day]]`.

O cliente mostra até 40 dias.

## Nos seus scripts

```lua
player:open("calendar")
world.calendar_is_on()
player:calendar_mount() -- "claims", "waits", "ready", "chosen" ou "over"
player:choose_calendar_mount("horse", "red")
```
