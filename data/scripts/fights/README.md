# Lutas por etapas

Salas em que a luta muda de fase: o chefe foge, chama ajuda ou abre uma porta. Cada arquivo é uma luta.

| Arquivo | O que é |
|---|---|
| `tibiadrome.lua` | A arena do Tibiadrome, onda por onda. Pontos, níveis e prêmios: `../../lib/tibiadrome.lua` |
| `the_monster.lua` | The Monster, de Cradle of Monsters |
| `brain_head.lua` | Brain Head, de Feaster of Souls |
| `timira.lua` | Timira the Many-Headed, de Marapur |
| `magma_bubble.lua` | Magma Bubble, da Primal Ordeal |
| `claustrophobic_inferno.lua` | As três invasões do Claustrophobic Inferno, da Soul War |

## Criar uma luta

```lua
local fights = include("fights")

local fight
fight = fights.new({
	region = world.region({ areas = { { 1000, 1000, 1020, 1015, 7 } } }), -- oeste, norte, leste, sul, andar
	exit = world.position(1025, 1007, 7),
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
	ended = function(fight, won)
		if won then
			fight:send_out(60)
		end
	end,
})

on.fight("Rat King", function() fight:start() end)
```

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

`on.fight` é o nome que a alavanca do chefe chama, em `encounter = "Rat King"`.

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
