# Conteúdo do jogo

Tudo o que o servidor usa fica nesta pasta. O `config.toml` só diz onde ela está e o nome do mapa.

| Pasta | O que tem |
|---|---|
| `scripts/`, `lib/` | Scripts escritos para o Kinetix. Respondem antes dos outros. Por onde começar: [scripts/README.md](scripts/README.md). Uma magia: [scripts/spells/README.md](scripts/spells/README.md). Um item ou objeto: [scripts/items/README.md](scripts/items/README.md). Uma luta por etapas: [scripts/fights/README.md](scripts/fights/README.md) |
| `store/` | A loja: páginas, produtos, preços e promoções: [guia](store/README.md) |
| `task-board/` | O Task Board: regras, entregas e loja de pontos: [guia](task-board/README.md) |
| `cyclopedia-map/` | O mapa da Cyclopedia: áreas, pontos de interesse e doações: [guia](cyclopedia-map/README.md) |
| `daily-reward/` | O prêmio diário: [guia](daily-reward/README.md) |
| `events/` | Os eventos do ano, com datas e bônus: [guia](events/README.md) |
| `anniversary-calendar/` | O calendário de aniversário e a montaria: [guia](anniversary-calendar/README.md) |
| `base/` | Biblioteca, janelas e comandos que ainda não passaram para `scripts/` |
| `global/` | Missões, alavancas, chefes e acontecimentos do mundo |
| `monsters/`, `npcs/`, `raids/` | Monstros, NPCs e invasões. Como escrever um monstro: [monsters/README.md](monsters/README.md). Um NPC: [npcs/README.md](npcs/README.md). Uma invasão: [raids/README.md](raids/README.md) |
| `items/` | Regras dos itens, roupas, montarias, familiares e imbuements. O que se come fica em `foods.xml`, o que cada poção faz, em `potions.xml`, e onde a corda e a pá funcionam, em `digging.xml` |
| `world/` | Mapa e o que nasce nele |
| `settings.lua` | Opções que os scripts de `base` e `global` consultam |

## Arquivos que você traz

Estes não estão no repositório:

| Arquivo | De onde vem |
|---|---|
| `items/appearances.dat` | Pasta `assets` do seu cliente 15.40, com o nome `appearances-….dat` |
| `items/proficiencies.json` | A mesma pasta, com o nome `proficiencies-….json`. Sem ele, as armas não têm proficiência |
| `world/<nome>.otbm` | O mapa que você escolher. O conteúdo foi feito para o [otservbr.otbm](https://github.com/opentibiabr/canary/releases/download/v3.6.1/otservbr.otbm), com cerca de 185 MB, grande demais para o GitHub |

O mapa pode trazer junto, com o mesmo nome dele: `-monster.xml` (onde nascem os monstros), `-npc.xml` e `-house.xml`. Para `world.otbm`, por exemplo, `world-monster.xml`.

Os mapas pequenos, usados por missões e eventos, já vêm nas pastas de `world/`. Os de `world/custom/` são áreas a mais e só entram se estiverem na configuração:

```toml
map = ["otservbr.otbm", "custom/otservbr-custom.otbm", "custom/make-believe.otbm"]
```

## Créditos

`base`, `global`, `monsters`, `npcs`, `items` e `world` vêm do [Canary](https://github.com/opentibiabr/canary), da OpenTibiaBR e seus colaboradores, sob GPL-2.0. A cópia foi feita em 25 de dezembro de 2026, a partir de uma versão modificada dele. O que mudou aqui:

- as pastas têm outra organização e os scripts apontam para ela;
- saiu o que o servidor já faz sozinho ou não usa;
- erros encontrados são corrigidos nesta cópia;
- as invasões (`raids/`) foram refeitas para o Kinetix;
- os monstros e os NPCs foram reescritos em tabelas, com uma base só;
- as portas são as de `scripts/doors`; as antigas saíram;
- escadas, comida, poções, corda e pá são do servidor; os scripts delas saíram;
- os itens de uso e os objetos do mapa são os de `scripts/items` e `scripts/objects`; os antigos saíram;
- os pisos, as armas com efeito especial e as rotinas de jogadores e do servidor são os de `scripts/`; os antigos saíram;
- os comandos dos jogadores e da equipe são os de `scripts/commands` e `scripts/staff`; os antigos saíram, menos os que esperam os seus sistemas;
- os preparados, os charms, o Tibiadrome e as lutas por etapas são os de `scripts/`; os antigos saíram;
- a loja, o Task Board, o mapa da Cyclopedia, o prêmio diário e os calendários são do servidor, com os valores nas pastas deles; os scripts antigos saíram.

Aos poucos, cada parte passa para `scripts/`, na linguagem do Kinetix.
