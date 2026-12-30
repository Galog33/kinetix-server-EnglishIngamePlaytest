# Quests

Cada quest tem um arquivo, com os lugares, as regras e os textos dela. Para mudar uma, abra só o arquivo. Para tirar, apague-o. As lutas dos chefes ficam em `../fights`.

## Até onde o jogador chegou

O andamento é um número com nome, que começa em 0:

```lua
player:quest("U8_1.TowerDefenceQuest.Questline")
player:set_quest("U8_1.TowerDefenceQuest.Questline", 3)
```

Os nomes ficam em `data/systems/quests/numbers.toml`, e o texto do diário em `data/systems/quests/log`, um arquivo por quest ([guia](../../systems/quests/README.md)). `player:forget_quest(nome)` apaga o valor, como se nunca tivesse começado: as portas de quest se fecham de novo.

## Peças prontas

Ficam em `data/lib/quests`.

| Peça | Para quê |
|---|---|
| `quests/places` | Pôr, tirar e trocar um item do mapa: paredes, rochas, pontes, alavancas. `places.gate` é a alavanca que abre um portão por um tempo, e `places.turn_for` troca um item por alguns segundos |
| `quests/findings` | O que se acha uma vez: baú, ossada, estante. Ou cabe tudo na mochila, ou nada muda. Os baús simples não precisam de script: ficam em `data/systems/quest-chests` |
| `quests/passages` | Um lugar que leva a outro, com condição e recusa |
| `quests/hunts` | Uma morte que avança a quest de quem feriu o monstro, com o grupo ou sem |
| `quests/errands` | O que um NPC pede para trazer: ele oferece, espera e recebe, tudo ou nada |
| `quests/storyline` | A linha de uma quest longa: em que passo o jogador está, e o que cada NPC diz e muda nele. Veja `quests/farmine` e `data/npcs/zlak.lua` |
| `quests/bigfoots` | Tarefas que se fazem uma vez por dia: um NPC dá, espera e paga, e o jogador sobe de posto. Os números de cada uma ficam numa tabela |
| `quests/oramond` | O que cada voto de Oramond pede e o que os irmãos dos esgotos respondem. Cada tarefa conta sozinha, e o que sobra vale para o próximo voto |
| `quests/roshamuul` | Quanto vale cada feito em Lower Roshamuul e os livros de Sandomo |
| `quests/grimvale` | Até onde se está nas três missões de Grimvale, e os dias de lua cheia |
| `quests/fairy_treasure` | O que cada um achou para o mapa do tesouro das fadas, contado uma vez cada |
| `quests/hunting_tasks`, `quests/hunting_talk` | As tarefas de caça de Killing in the Name of...: o que cada uma pede e paga numa tabela, e o que os NPCs respondem a cada passo |
| `quests/deeplings` | Uma mudança do mundo em três fases: todos juntam pontos, e a próxima começa no dia seguinte |
| `quests/svargrond_arena` | As três dificuldades da arena: preço, lutadores e prêmio de cada uma |
| `quests/make_believe` | O que as lutas de Make Believe têm em comum |
| `quests/interrogation` | As perguntas que os guardas da Inquisition respondem, em ordem |
| `quests/drefia` | Em que passo do Coveiro de Drefia o jogador está; serve de modelo para quest de muitos passos |
| `quests/taints` | Marcas que os chefes deixam em quem os vence, e que mudam as áreas da quest. A Soul War e a Rotten Blood usam |
| `tools/quests` | Uma ferramenta usada em algo da quest: pá, picareta, faca, martelo, pé de cabra, colher, fire bug... |
| `quests.use_on` | De `tools/quests`: um item que só serve a quests, usado num lugar, numa marca ou num tipo de coisa. Várias quests podem usar o mesmo item. Com `carried = true`, vale também para o que está na mochila |
| `doorway` | Portas: `doorway.restrict` deixa passar só quem pode |

## Exemplos

Uma alavanca que abre e fecha uma parede:

```lua
local places = include("quests/places")
local WALL, wall = 1270, world.position(32566, 32119, 7)

on.use({
	position = world.position(32573, 32121, 7),
	run = function(use)
		if use.item:type() == places.LEVER then
			places.take(WALL, wall)
			use.item:become(places.PULLED)
		else
			places.put(WALL, wall)
			use.item:become(places.LEVER)
		end
	end,
})
```

Um portal para quem já fez uma parte:

```lua
include("quests/passages").open({
	position = world.position(100, 100, 7),
	to = world.position(120, 100, 8),
	may = function(player)
		return player:quest("MyQuest") >= 2, "Not yet."
	end,
})
```

Um baú que dá uma vez a quem está na missão:

```lua
include("quests/findings").add({
	position = world.position(32514, 32248, 8),
	quest = "MyQuest", from = 1, to = 2,
	gives = { { 3219, 1 } },
	found = "You have found a posthorn.",
	empty = "The dead human is empty.",
})
```

Um pé de cabra que conserta algo:

```lua
include("tools/quests").want("crowbar", {
	position = world.position(32013, 31562, 4),
	run = function(use)
		if use.player:quest("MyQuest") ~= 1 then
			return false
		end
		use.player:set_quest("MyQuest", 2)
	end,
})
```

Um monstro que conta:

```lua
include("quests/hunts").advance({ monster = "Nomad", quest = "MyQuest", from = 3, to = 4, party = true })
```

## Cuidados

- Tire primeiro, entregue depois, e só se tirou: `item:remove(1)` responde se conseguiu.
- O que muda no mapa volta ao normal quando o servidor reabre. O que o script lembra em variáveis também.
- `return false` quer dizer "não é comigo": outra quest, ou o uso comum do item, responde no lugar.
- Prefira a posição ao número de marca (`action_id`). O mesmo número pode estar em outro lugar do mapa.
