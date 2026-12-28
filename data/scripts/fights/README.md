# Salas de chefe e lutas por etapas

Cada arquivo é uma quest ou uma luta. Nele ficam as salas com alavanca e, em algumas, as fases da luta.

| Arquivo | O que é |
|---|---|
| `tibiadrome.lua` | A arena do Tibiadrome, onda por onda. Pontos, níveis e prêmios: `../../lib/tibiadrome.lua` |
| `the_monster.lua`, `timira.lua`, `magma_bubble.lua` | Sala com alavanca e luta em fases |
| `brain_head.lua`, `claustrophobic_inferno.lua` | Luta em fases, sem alavanca |
| `cults_of_tibia.lua`, `elemental_spheres.lua`, `order_of_the_lion.lua` | Salas em que algo acontece enquanto se luta |
| Os outros | Só salas com alavanca |

O que cada chefe faz ao apanhar ainda está, em parte, em `data/global/scripts/quests`.

## Criar uma sala com alavanca

```lua
local at = world.position

world.boss_room({
	boss = "Rat King", at = at(1010, 1007, 7),
	lever = at(1030, 1007, 7),
	places = world.between(at(1031, 1007, 7), at(1035, 1007, 7)),
	arrives = at(1010, 1012, 7),
	area = { 1000, 1000, 1020, 1015, 7 }, exit = at(1025, 1007, 7), -- oeste, norte, leste, sul, andar
	level = 100,
	monsters = {
		{ "Rat", at = { at(1008, 1007, 7), at(1012, 1007, 7) } },
		{ "Cave Rat", at = at(1010, 1003, 7), after = 15 }, -- 15 segundos depois
	},
})
```

Quem estiver nos lugares vai junto. O servidor confere o nível e a espera de cada um, diz quem impede a luta, não deixa entrar com a sala ocupada, dá o tempo, avisa quando o chefe cai e tira todo mundo no fim.

| Opção | O que faz | Se não disser |
|---|---|---|
| `boss` | Nome do chefe, ou uma função que o diz, para mudar com o dia | obrigatória |
| `at` | Onde ele nasce | um script o traz com `room:bring` |
| `lever`, `action_id` ou `unique_id` | A alavanca | uma delas é obrigatória |
| `places` | Onde o grupo fica | obrigatória |
| `arrives` | Onde todos chegam, ou um lugar para cada um. Com `scatters = true`, o lugar é sorteado | obrigatória |
| `area`, `areas` ou `region` | A sala | uma delas é obrigatória |
| `exit` | Para onde se sai | obrigatória |
| `portal` | Lugar da sala que leva à saída | nenhum |
| `monsters` | Quem vem com o chefe: uma lista, ou uma função que a devolve | ninguém |
| `level`, `least` | Nível mínimo e número mínimo de jogadores | qualquer nível, 1 jogador |
| `may` | Função que recebe o jogador e devolve se ele pode ir e, se não, o motivo | todos podem |
| `wait` | Segundos até poder lutar de novo; `0` é sem espera | 20 horas |
| `time` | Segundos para vencer | 20 minutos |
| `time_after` | Segundos para sair depois da vitória; `0` mantém o tempo da luta | 60 |
| `ends_with` | Nome de quem encerra a luta, quando não é o próprio chefe | o chefe |
| `difficulty` | `true` abre a janela de dificuldade | sem janela |
| `closed` | `true` fecha a sala | aberta |
| `began(room, fight, team)`, `ended(room, won)` | Suas funções, no começo e no fim | |

| Na sala | O que faz |
|---|---|
| `room:bring("Rat", lugar)` | Traz um monstro que some com a luta |
| `room:later(segundos, função)` | Faz algo depois, só se a mesma luta continuar |
| `room:leaves_in(segundos)` | Recomeça o tempo para todos saírem |
| `room:empty()` | Acaba agora e tira todos |
| `room.region` | A região da sala, como em "Regiões", abaixo |

Um chefe, um monstro ou um lugar escrito errado aparece no console assim que o servidor abre.

## Criar uma luta em fases

```lua
local fights = include("fights")

local fight
fight = fights.new({
	region = world.region({ areas = { { 1000, 1000, 1020, 1015, 7 } } }), -- oeste, norte, leste, sul, andar
	stages = {
		{ clears = true, says = "The ground shakes!", lasts = 5 },
		{ monsters = { { "Rat", amount = 5 } }, lasts = 30 },
		{
			waits = true,
			monsters = {
				{ "Rat King", at = { world.position(1010, 1007, 7) }, when = { death = function() fight:advance() end } },
			},
		},
	},
})
```

`fight:start()` começa. Numa sala com alavanca, use a mesma região nas duas e `began = function() fight:start() end`.

Cada etapa faz o que diz e passa para a próxima: na hora, depois de `lasts` segundos ou, com `waits`, só quando você chamar `fight:advance()`. Depois da última, a luta está vencida. Se não sobrar nenhum jogador na sala, ela termina sozinha e os monstros somem.

| Na etapa | O que faz |
|---|---|
| `clears = true` | Tira os monstros da sala |
| `says` | Avisa todos que estão nela |
| `monsters` | Traz monstros: `amount` em lugares sorteados ou `at` com os lugares |
| `run` | Uma função sua, que recebe a luta |

| Na luta | O que faz |
|---|---|
| `every = { { 4, função } }` | Roda a cada 4 segundos, só enquanto a luta durar |
| `warning` | Segundos de aviso no chão antes de cada monstro; o normal é 3 |
| `fight:spawn(...)`, `fight:count("nome")`, `fight:later(segundos, função)` | Traz mais monstros, conta os que restam, faz algo depois |

## O que acontece a uma criatura

```lua
monster:when("hurt", function(event)
	return 0.5 -- metade do dano
end)
```

| Quando | O que chega | O que devolver |
|---|---|---|
| `hurt` | `creature`, `by`, `damage`, `melee` | Quantas vezes o dano: 0 é nenhum. Nada: igual |
| `dying` | `creature`, `by` | `false` para não morrer |
| `death` | `creature`, `corpse`, `killer`, `worst` | |

## Regiões

`world.region` também serve sozinha: `region:players()`, `region:monsters("nome")`, `region:message("texto")`, `region:places(3)`, `region:contains(lugar)`, `region:on_enter(função)` e `region:on_leave(função)`. Com `keeps_monsters = true` nenhum monstro sai dela, e com `bars_servants = true` nenhuma invocação de jogador entra.
