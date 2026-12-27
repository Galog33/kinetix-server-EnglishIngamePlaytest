# Scripts do Kinetix

Cada arquivo `.lua` desta pasta é lido sozinho quando o servidor abre. Para tirar algo, apague o arquivo; para criar, faça outro. Os nomes das pastas servem só para você se achar.

| Pasta | O que tem |
|---|---|
| `spells/` | Magias e runas: [guia](spells/README.md) |
| `items/`, `objects/` | Itens de uso e objetos do mapa: [guia](items/README.md) |
| `floors/` | Pisos: água, armadilhas, placas, neve, forno |
| `weapons/` | Munição e armas de arremesso com efeito especial |
| `players/` | O que acontece quando alguém entra, sai ou sobe de nível: itens iniciais, bênçãos, descanso, treino fora do jogo, familiar |
| `monsters/` | O que acontece quando certos monstros morrem |
| `world/` | O servidor: salvamento diário e recorde de jogadores |
| `doors/`, `staff/` | Portas e comandos da equipe |

## Pisos

```lua
on.step_in({
	type = { 1000, 1002 }, -- numbers of your items
	run = function(step)
		if step.creature:is_player() then
			step.item:become(step.item:type() + 1)
		end
	end,
})
```

`step` traz `creature`, `item`, `position` e `from`. `on.step_out` é igual, para quem sai. No lugar de `type` pode ir `action_id`, `unique_id` ou `position`.

| Evento | Quando | O que chega |
|---|---|---|
| `on.laid` | Um jogador põe algo sobre o item | `moved`, `item`, `position` |
| `on.lifted` | Um jogador tira o item do chão | `moved`, `position` |
| `on.worn`, `on.taken_off` | O item é vestido ou tirado | `player`, `item`, `slot` |

## Jogadores, monstros e servidor

```lua
on.advance(function(event)
	if event.skill == "level" and event.to >= 100 then
		event.player:message("Welcome to the big ones!")
	end
end)

on.death({
	monster = "Rat",
	run = function(event)
		world.monster("Cave Rat", event.position)
	end,
})

on.daily(20, 30, function()
	world.announce("The arena is open!")
end)
```

| Evento | Quando |
|---|---|
| `on.login`, `on.logout` | Um jogador entra ou sai |
| `on.advance` | Sobe de nível ou de habilidade: `player`, `skill`, `from`, `to` |
| `on.death` | Um monstro com esse nome morre: `creature`, `corpse`, `killer`, `worst`, `position` |
| `on.kept(nome, ...)` | Muda algo guardado com `player:set_data(nome, valor)` |
| `on.every(segundos, ...)` | De tempos em tempos |
| `on.daily(hora, minuto, ...)` | Todo dia. No lugar da hora pode ir o nome de uma opção de `settings.lua` |

## Armas

As duas do exemplo já estão em `weapons/ammunition.lua`. Ataque, alcance e quem pode usar ficam em `items/items.xml`. Aqui só vai o que foge do comum, e nenhum script roda a cada tiro:

```lua
local areas = include("areas")

weapon(3449, { area = areas.square1, effect = "fire area", black_skull = false })
weapon(3448, { over_time = { condition = "poison", every = 4, hits = { 3, 3, 2, 2, 1 } } })
```

`area` acerta também quem está em volta do alvo e nunca erra. `over_time` é o dano que vem aos poucos. Com `black_skull = false`, quem tem caveira preta não usa.
