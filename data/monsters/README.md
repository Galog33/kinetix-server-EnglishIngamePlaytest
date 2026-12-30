# Monstros

Cada arquivo `.lua` desta pasta é um monstro, escrito em uma tabela. Onde ele nasce está no arquivo `-monster.xml` do mapa. Ali, `or="Mahatheb 2.5%, Bonebeast 45%"` faz outros nascerem às vezes no lugar dele. Mudanças valem ao reiniciar o servidor.

```lua
monster("Rato de Teste", {
	health = 60, experience = 20, speed = 90,
	outfit = { look = 21 },
	corpse = 5964,

	says = { "Meep!" },

	loot = {
		{ "gold coin", chance = 40, count = 4 },
		{ "cheese", chance = 12.5 },
	},

	resists = { fire = -10, earth = 20 },

	attacks = {
		{ "melee", damage = { 0, 15 } },
		{ element = "fire", damage = { 5, 12 }, chance = 20, range = 5, missile = "fire" },
	},

	armor = 3, defense = 5,
})
```

O que você não escrever fica como na maioria dos monstros. Só `health` é obrigatório. Um erro de escrita deixa o arquivo de fora, e o servidor diz o arquivo, a linha e o que está errado. Tempos são em segundos e chances, em porcentagem.

## O monstro

| Opção | O que faz | Sem ela |
|---|---|---|
| `health`, `born_with` | Vida, e com quanta ele nasce, se nasce ferido | nasce com toda |
| `experience`, `speed` | Experiência que dá e velocidade | 0 e 110 |
| `outfit` | `look` (roupa) ou `item`, e `head`, `body`, `legs`, `feet`, `addons`, `mount` | |
| `name`, `variant`, `description` | Nome mostrado, etiqueta e texto ao olhar, se forem outros | o nome do início |
| `race` | Sangue: `blood`, `undead`, `venom`, `fire`, `energy`, `ink`, `chocolate`, `candy` | `blood` |
| `corpse`, `light` | Número do corpo; luz: `{ level = 3, color = 137 }` | nenhum |
| `mana` | Mana para invocar ou convencer, com `summonable` e `convinceable` | |
| `says`, `shouts`, `speaks` | Falas, gritos, e de quanto em quanto tempo: `{ every = 5, chance = 10 }` | como no exemplo |
| `armor`, `defense`, `mitigation` | Defesas | 0 |
| `resists` | Dano a menos por elemento. Número negativo é dano a mais; 100 é imune | 0 |
| `reflects`, `absorbs` | Porcentagem que devolve, ou que o cura, por elemento | nada |
| `immune` | Condições que não pega: `{ "paralysis", "invisibility" }` | nenhuma |

## Como ele luta

| Opção | O que faz | Sem ela |
|---|---|---|
| `distance` | A quantos passos fica do alvo | 1 |
| `flees_below` | Foge com menos vida que isso | nunca |
| `retarget` | Troca de alvo: `{ every = 4, chance = 10 }`, ou `false` | como no exemplo |
| `prefers` | Quem escolhe: `{ nearest = 70, weakest = 10, most_harmful = 10, random = 10 }` | como no exemplo |
| `steady` | Chance de ficar parado enquanto ataca | 90 |
| `critical` | Chance de golpe crítico | a comum |
| `avoids` | Não pisa em campo de `fire`, `energy` ou `poison` | pisa |
| `side`, `fights` | Lado a que pertence, e contra quais lados luta | só contra jogadores |
| `summons` | `{ most = 2, { "Rat", every = 2, chance = 20, most = 1 } }` | nada |

De `true` ou `false`: `attackable`, `hostile`, `pushes_items`, `pushes_creatures`, `prey` e `forgeable` (já ligadas); `summonable`, `convinceable`, `illusionable`, `pushable`, `hides_health`, `shy` (só ataca de longe se puder), `reward_boss` e `familiar` (desligadas).

## Ataques e defesas

`attacks` é o que faz contra os outros, e `defenses`, consigo mesmo. Cada linha é uma coisa só:

| Linha | O que é |
|---|---|
| `{ "melee", damage = { 0, 200 } }` | Golpe corpo a corpo. Também com `skill` e `attack` |
| `{ element = "ice", damage = { 50, 100 } }` | Dano de um elemento |
| `{ heals = { 20, 40 } }` | Cura |
| `{ slows = { by = 0.6, lasts = 5 } }` | Deixa lento. `hastens` acelera |
| `{ over_time = { condition = "poison", total = 100, every = 4 } }` | Veneno, fogo e outros, aos poucos |
| `{ becomes = { monster = "Rat", lasts = 5 } }` | Transforma. Com `item`, vira um item |
| `{ invisible = 10 }`, `{ drunk = 5 }`, `{ frightens = 3 }` | Por esses segundos |
| `{ leaves = "fire field" }` | Deixa um campo no chão |
| `{ "death wave", damage = { 100, 200 } }` | Uma magia de [scripts/spells/monsters](../scripts/spells/monsters/README.md) |

Em qualquer linha: `every` (2 segundos, se faltar) e `chance` (sempre, se faltar). Onde acerta: `range` com `missile` para um alvo longe; `radius` para um círculo, em volta dele ou do alvo (`aim = "target"`); `length` e `spread` para uma onda à frente. `effect` é o que se vê.

## Loot

`{ "gold coin", chance = 40, count = 4 }`: o nome do item, a chance e até quantos caem. `count = { 2, 4 }` diz também o mínimo. Quando dois itens têm o mesmo nome, use o número: `{ 3031, chance = 40 }`. `unique = true`, em chefes, é só para quem mais lutou.

## Bestiário e chefes

```lua
	bestiary = {
		number = 21, class = "mammal", kills = { 25, 250, 500 }, points = 5, stars = 1,
		occurrence = "common", places = "Quase todo esgoto.",
	},
	boss = { number = 100, rank = "archfoe" },
```

`number` é o número que o cliente conhece. `rank` é `bane`, `archfoe` ou `nemesis`.

## Quando a tabela não basta

`on_think`, `on_spawn`, `on_remove`, `on_say` e `on_attacked` recebem uma função. `on_think` roda a cada segundo em cada monstro acordado: evite, porque custa tempo do servidor.

Arquivos de monstro do Canary (`Game.createMonsterType`) também funcionam.
