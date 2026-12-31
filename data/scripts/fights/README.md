# Salas de chefe e lutas por etapas

Cada arquivo é uma quest ou uma luta. Nele ficam as salas com alavanca e, em algumas, as fases da luta.

| Arquivo | O que é |
|---|---|
| `tibiadrome.lua` | A arena do Tibiadrome, onda por onda. Pontos, níveis e prêmios: `../../lib/tibiadrome.lua` |
| `the_monster.lua`, `timira.lua`, `magma_bubble.lua` | Sala com alavanca e luta em fases |
| `mimar_haffar.lua`, `maior_domus.lua`, `elite_fanatics.lua`, `phosphorus.lua` | As lutas de Make Believe. O que elas têm em comum: `../../lib/quests/make_believe.lua` |
| `brain_head.lua`, `claustrophobic_inferno.lua` | Luta em fases, sem alavanca |
| `heart_of_destruction.lua`, `world_devourer.lua`, `cults_of_tibia.lua`, `grave_danger.lua`, `king_zelos.lua`, `scarlett_etzel.lua`, `feaster_of_souls.lua`, `primal_ordeal.lua`, `elemental_spheres.lua`, `order_of_the_lion.lua`, `dream_courts.lua`, `forgotten_knowledge.lua`, `secret_library.lua`, `ferumbras_ascension.lua`, `inquisition.lua`, `elemental_overlords.lua`, `pythius.lua` | Salas em que algo acontece enquanto se luta. O começo de cada arquivo conta o que é |
| `azzilon_altars.lua` | Os altares de Azzilon: dez oferendas chamam um dos Inferniarch maiores |
| `kusuma.lua` | A asura de Marapur, que se enfrenta sozinho |
| `percht_queen.lua` | Uma chefe congelada, que só se fere depois de aquecida |
| `hunting_tasks.lua` | 35 covis em que se entra sozinho, por um portal, numa lista só |
| `svargrond_arena.lua` | Dez covas seguidas, uma pessoa em cada, sem sala de chefe |
| Os outros | Só salas com alavanca |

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
| `boss` | Nome do chefe, ou uma função que o diz, para mudar com o dia | ela ou `name` |
| `name` | Nome da sala, quando não há chefe. Sem chefe não há espera | |
| `at` | Onde ele nasce | um script o traz com `room:bring` |
| `lever`, `action_id` ou `unique_id` | A alavanca | uma delas, ou `alone` |
| `key`, `lock` | Em vez da alavanca: a chave, pelo número do item, e o lugar da fechadura. Ela só se gasta se alguém entrar | |
| `alone` | Em vez da alavanca e dos lugares: quem pisa ali entra sozinho | |
| `places` | Onde o grupo fica | obrigatória, menos com `alone` |
| `arrives` | Onde todos chegam, ou um lugar para cada um. Com `scatters = true`, o lugar é sorteado | obrigatória |
| `area`, `areas` ou `region` | A sala | uma delas é obrigatória |
| `exit` | Para onde se sai | obrigatória |
| `portal` | Lugar da sala que leva à saída | nenhum |
| `monsters` | Quem vem com o chefe: uma lista, ou uma função que a devolve | ninguém |
| `level`, `least` | Nível mínimo e número mínimo de jogadores | qualquer nível, 1 jogador |
| `may` | Função que recebe o jogador e devolve se ele pode ir e, se não, o motivo | todos podem |
| `team_may` | O mesmo, com a lista de quem vai | qualquer grupo |
| `wait` | Segundos até poder lutar de novo; `0` é sem espera | 20 horas |
| `time` | Segundos para vencer | 20 minutos |
| `time_after` | Segundos para sair depois da vitória; `0` mantém o tempo da luta | 60 |
| `ends_with` | Nome de quem encerra a luta, quando não é o próprio chefe, ou uma lista de nomes, para chefe que cai em mais de uma forma | o chefe |
| `difficulty` | `true` abre a janela de dificuldade | sem janela |
| `closed` | `true` fecha a sala | aberta |
| `copies` | Se a sala pode ter instâncias, quando a zona dela está pintada no mapa. `true` diz que suas funções também servem numa cópia; `false` impede | só salas sem funções próprias |
| `alone` | Em vez da alavanca, o lugar de um portal por onde entra uma pessoa só | sem portal |
| `door` | Em vez da alavanca, uma passagem que se abre por um tempo: `{ at = lugar, shut = item que a fecha, seconds = 8 }`. Sem `shut`, a passagem já está lá e só funciona enquanto aberta. Seu script chama `room:open()` | sem passagem |
| `began(room, fight, team)`, `fell(room, players)`, `ended(room, won)` | Suas funções: no começo, quando o chefe cai e no fim | |

| Na sala | O que faz |
|---|---|
| `room:bring("Rat", lugar)` | Traz um monstro que some com a luta |
| `room:later(segundos, função)` | Faz algo depois, só se a mesma luta continuar |
| `room:every(segundos, função)` | Repete algo enquanto a luta durar |
| `room:leaves_in(segundos)` | Recomeça o tempo para todos saírem |
| `room:clear()` | Tira os monstros da sala |
| `room:finish(venceu)` | Dá a luta por acabada, com o tempo para sair |
| `room:empty()` | Acaba agora e tira todos |
| `room:here(lugar)` | O mesmo lugar, na sala em que se luta. Numa instância a sala fica em outro ponto do mapa: use em todo lugar escrito nas funções de uma sala com `copies = true` |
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
| `hurt` | `creature`, `by`, `damage`, `melee`, `element` | Quantas vezes o dano: 0 é nenhum. Nada: igual |
| `healed` | `creature`, `by`, `amount` | Quantas vezes a cura |
| `dying` | `creature`, `by` | `false` para não morrer |
| `death` | `creature`, `corpse`, `killer`, `worst` | |
| `heard` | `creature`, `by`, `text` | |
| `strikes` | `creature`, `target` | |
| `steps` | `creature`, `from`, `to` | |
| `challenged` | `creature`, `by` | `false` para não ligar para o desafio |

Cada criatura tem uma função por acontecimento: a segunda toma o lugar da primeira.

| Na criatura | O que faz |
|---|---|
| `monster:become("Rat King", true)` | Vira outro monstro; com `true`, com a vida que tinha |
| `monster:credit(jogador, dano)` | Conta como dano dele na hora do prêmio |
| `player:put_hex("lesser", segundos)` | Uma praga: `lesser`, `intense` ou `greater` |
| `player:set_blight({ name = "nome", harm = 15, experience = 10, again = 10 })` | O que um lugar faz a ele, em %: dano a mais, experiência a mais e chance de um segundo loot. Sem nada, acaba |
| `player:hazard_level()` | O nível de hazard que vale para o grupo |

Peças prontas, com `local bosses = include("bosses")`:

| Peça | O que faz |
|---|---|
| `bosses.marks` | Faz algo a cada tanto de vida perdida |
| `bosses.turn(monstro, "Nome")` | Troca de forma e devolve a função que desfaz |
| `bosses.reflect` | Devolve a quem bate parte do dano |
| `bosses.share_life({ um, outro }, quando_cair)` | Uma vida só para todos. Quem bate em um conta em todos |
| `bosses.swap(região, trocas)` | Troca monstros por outros |
| `bosses.sealed({ ... })` | Uma sala com um portão dentro, `gate`, que leva para `beyond` depois da vitória |
| `bosses.lives(monstro)` | Se ele ainda está vivo |
| `bosses.circle(lugar, 3)`, `bosses.square(lugar, 3)`, `bosses.ring(lugar, 3)` | Os lugares em volta: círculo, quadrado ou só a borda |
| `bosses.strike(lugares, "fire area", { element = "fire", from = 100, to = 200 })` | Mostra o efeito e fere quem está ali. Com uma função no lugar da tabela, ela recebe cada jogador |

As opções de cada uma estão no começo de `data/lib/bosses.lua`.

Para mexer no que os chefes deixam a cada um:

```lua
on.spoils({
	monster = "Rat King",
	odds = function(player, name) return { [3043] = 2 } end, -- duas vezes mais chance deste item
	run = function(player, name, items) end, -- depois, com o que ele achou
})
```

`times = function(name)` multiplica a chance de tudo.

## Regiões

`world.region` também serve sozinha: `region:players()`, `region:monsters("nome")`, `region:message("texto")`, `region:places(3)`, `region:contains(lugar)`, `region:on_enter(função)` e `region:on_leave(função)`. `region:change_births(função)` troca quem nasce nela enquanto algo acontece no mundo: a função recebe o nome do monstro do mapa, em minúsculas, e quantos iguais já vieram antes, e devolve outro nome, `false` para ninguém ou nada para deixar como está. Com `keeps_monsters = true` nenhum monstro sai dela, e com `bars_servants = true` nenhuma invocação de jogador entra.
