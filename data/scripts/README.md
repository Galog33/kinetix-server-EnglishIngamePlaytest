# Scripts do Kinetix

Cada arquivo `.lua` desta pasta é lido sozinho quando o servidor abre. Para tirar algo, apague o arquivo; para criar, faça outro. Os nomes das pastas servem só para você se achar.

| Pasta | O que tem |
|---|---|
| `spells/` | Magias e runas: [guia](spells/README.md) |
| `items/`, `objects/` | Itens de uso e objetos do mapa: [guia](items/README.md) |
| `floors/` | Pisos: água, armadilhas, placas, neve, forno, e as passagens de [`data/systems/passages`](../systems/passages/README.md) |
| `weapons/` | Munição e armas de arremesso com efeito especial |
| `players/` | O que acontece quando alguém entra, sai ou sobe de nível: itens iniciais, bênçãos, descanso, treino fora do jogo, familiar |
| `fights/` | Salas de chefe com alavanca, Tibiadrome e lutas em fases: [guia](fights/README.md) |
| `monsters/` | O que acontece quando certos monstros morrem, e o que eles deixam além do loot |
| `quests/` | As missões, um arquivo para cada uma ([como escrever](quests/README.md)) |
| `world/` | O servidor (salvamento diário, recorde de jogadores) e os lugares do mapa que não são missão: alavancas, elevadores, vagões, altares, Dawnport |
| `doors/` | Portas |
| `commands/`, `staff/` | Comandos dos jogadores e da equipe |

## Comandos

```lua
on.say({
	words = "!cheer",
	about = "Lights fireworks on a player.", -- shown by "!commands"
	takes = {
		{ "player", "player" },
		{ "times", "number", least = 1, most = 5, otherwise = 1 },
	},
	run = function(player, given)
		for _ = 1, given.times do
			world.effect(given.player:position(), "holy")
		end
		player:message("You cheered for " .. given.player:name() .. ".")
	end,
})
```

Escreva em `takes` o que o comando recebe, na ordem e separado por vírgulas. O servidor lê, confere e explica ao jogador o que está errado: `run` só começa com tudo certo.

| Tipo | O que chega |
|---|---|
| `text` | O que foi escrito; `longest` é o limite de letras. No fim da lista, pode ter vírgulas |
| `number` | Número inteiro entre `least` e `most` |
| `choice` | Uma das opções de `of = { "on", "off" }` |
| `player` | Jogador que está no jogo |
| `character` | Personagem que pode estar fora: `character` (número), `name` e `vocation` |
| `creature` | Jogador, monstro ou NPC |
| `item`, `monster` | Número do item, por nome ou número; nome do monstro |
| `position` | `100, 200, 7` |

`optional = true` permite deixar de fora, `otherwise` diz o valor quando falta (`"oneself"` é quem falou) e `below = true` recusa alguém do mesmo cargo ou acima. Sem `takes`, o que veio depois da palavra está em `given.text`.

Para a equipe, ponha `access`: `tutor`, `senior tutor`, `gamemaster`, `community manager` ou `god`. Para os outros o comando nem existe, e cada uso fica anotado no banco, na tabela `staff_deeds`.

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
| `on.laid` | Um jogador põe algo sobre o item | `player`, `moved`, `item`, `position` |
| `on.lifted` | Um jogador tira o item do chão | `player`, `moved`, `position` |
| `on.sunk` | Um jogador joga algo onde se perde, como na água. Recebe só a função | `player`, `type`, `count`, `position` |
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

on.born({
	monster = "Rotworm",
	run = function(monster)
		monster:when("hurt", function(event)
			if event.element == "fire" then
				return 2 -- twice the damage
			end
		end)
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
| `on.born` | Um monstro com esse nome aparece. A função recebe o monstro |
| `on.kept(nome, ...)` | Muda algo guardado com `player:set_data(nome, valor)` |
| `on.every(segundos, ...)` | De tempos em tempos |
| `on.come_back` | Fecha a janela de morte sem ter morrido, como em certas missões |
| `on.choose_vocation` | O jogador confirma uma vocação na janela que `player:show_lesson(2)` abre: `player`, `vocation`. O cliente pode mandar a qualquer hora: o script confere quem pode |
| `on.packet(número, ...)` | Chega um pacote que o cliente oficial não tem. Só para quem mudou o cliente |
| `on.daily(hora, minuto, ...)` | Todo dia. No lugar da hora pode ir o nome de uma opção de `settings.toml` |

Para um monstro deixar algo a mais, sem mexer no arquivo dele:

```lua
on.startup(function()
	world.add_loot({ monster = "Dragon", item = "platinum coin", chance = 1 }) -- in percent
end)
```

Sem `monster`, vale para todos. `count = { 1, 10 }` sorteia a quantidade.

## Valores em arquivo

O que se muda sempre pode ficar em `systems/`, em um arquivo simples, e o script o lê:

```lua
local rules = system("my-event/rules") -- systems/my-event/rules.toml
```

## Armas

As duas do exemplo já estão em `weapons/ammunition.lua`. Ataque, alcance e quem pode usar ficam em `items/items.xml`. Aqui só vai o que foge do comum, e nenhum script roda a cada tiro:

```lua
local areas = include("areas")

weapon(3449, { area = areas.square1, effect = "fire area", black_skull = false })
weapon(3448, { over_time = { condition = "poison", every = 4, hits = { 3, 3, 2, 2, 1 } } })
```

`area` acerta também quem está em volta do alvo e nunca erra. `over_time` é o dano que vem aos poucos. Com `black_skull = false`, quem tem caveira preta não usa.
