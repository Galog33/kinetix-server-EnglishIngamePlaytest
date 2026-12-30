# NPCs

Cada arquivo `.lua` desta pasta é um NPC, escrito em uma tabela. Onde ele fica no mundo está no arquivo `-npc.xml` do mapa. Mudanças valem ao reiniciar o servidor.

Saudação, despedida, compra e venda já vêm prontas. O arquivo só diz como o NPC é, o que vende e o que responde:

```lua
npc("Maria", {
	outfit = { look = 136, head = 78, body = 63, legs = 58, feet = 115 },
	says = { "Cordas! Cordas novinhas!" },
	shop = {
		{ "rope", buy = 50, sell = 8 },
		{ "bread", buy = 4 },
		{ "cheese", id = 3607, buy = 6 },
		{ "coloured egg", id = 6541, buy = 2 },
		{ "coloured egg", id = 6542, buy = 2 },
		{ "coloured egg", id = 6543, buy = 2 },
		{ "coloured egg", id = 6544, buy = 2 },
		{ "coloured egg", id = 6545, buy = 2 },
		{ "cookie", buy = 5 },
		{ "egg", id = 3606, buy = 2 },
		{ "ham", id = 3582, buy = 8 },
		{ "meat", buy = 5 },
		{ "mug", buy = 3 },
		{ "tomato", id = 3596, buy = 5 },
		{ "valentine's cake", buy = 100 },
	},
	messages = {
		greet = "Olá, |PLAYERNAME|! Posso falar do meu {trabalho}.",
		farewell = "Até logo.",
	},
	answers = {
		{ "trabalho", also = { "emprego" }, text = "Vendo cordas." },
		{ "segredo", text = "Quer mesmo saber?", yes = "Também não sei.", no = "Melhor assim." },
	},
})
```

O que você não escrever fica como na maioria dos NPCs. Um erro de escrita deixa o arquivo de fora, e o servidor diz o arquivo, a linha e o que está errado.

## O NPC

| Opção | O que faz | Sem ela |
|---|---|---|
| `outfit` | `look` (roupa) ou `item`, e `head`, `body`, `legs`, `feet`, `addons`, `mount` | invisível |
| `job` | Desenho sobre a cabeça: `normal`, `trader`, `banker`, `sailor`, `king`, `queen` | `trader` se tem loja |
| `still`, `walks` | `still = true` não anda. `walks = { every = 2, squares = 2 }`: segundos entre os passos e até onde vai | anda como no exemplo |
| `says`, `shouts`, `speaks` | Falas e gritos soltos, e quando: `{ every = 15, chance = 50 }` | como no exemplo |
| `name`, `description` | Nome mostrado e texto ao olhar, se forem outros | o nome do início |
| `health`, `speed`, `light`, `pushable`, `changes_floor` | Detalhes do corpo | os comuns |
| `greets`, `trades`, `talks` | `false` tira as saudações prontas, a palavra "trade" ou a conversa inteira | ligados |

`messages` troca as frases prontas: `greet`, `farewell`, `walkaway` (o jogador foi embora), `trade` e `decline`.

## Banco

`bank = true` faz dele um banqueiro: saldo, depósito, saque, transferência, conta da guilda e troca de moedas. Para tirar uma parte: `bank = { guilds = false }`, com `transfers`, `guilds` ou `changes`.

## Loja

`buy` é quanto o jogador paga, e `sell`, quanto recebe. `count` é a carga ou o líquido, para o que tem isso. Quando dois itens têm o mesmo nome, use `id = 3003`. `needs = { storage, valor }` só mostra o item a quem chegou àquele ponto. O mesmo item em duas linhas, uma delas com `needs`, dá um preço melhor a quem fez a quest: cada jogador vê só o menor que pode pagar. `currency = 22118` muda a moeda da loja inteira.

Dá para dividir em listas. O jogador diz o nome de uma e vê só ela:

```lua
	shop = {
		potions = { { "mana potion", buy = 56 } },
		["exercise weapons"] = { { "exercise rod", buy = 434028, count = 500 } },
	},
```

Na frase `trade` e nas respostas, `|SHOPS|` vira os nomes das listas.

## Respostas

Cada linha de `answers` começa com as palavras que o jogador diz. Duas palavras, `{ "comprar", "corda" }`, precisam aparecer nessa ordem. Vale a primeira linha que servir, e maiúsculas não importam. A palavra vazia, `""`, serve para tudo o que nenhuma outra linha entendeu, menos os cumprimentos.

| Opção | O que faz |
|---|---|
| `text` | O que responde. Uma lista vira várias falas, uma depois da outra. Uma função que recebe o jogador serve para textos que mudam, como "faltam 5" |
| `also` | Outras palavras para a mesma resposta |
| `when` | Função que diz se a linha vale para esse jogador. Se não vale, a próxima é tentada. Recebe o jogador, os números que ele disse e a frase, em minúsculas |
| `action` | Função que roda junto com a resposta |
| `yes`, `no`, `otherwise` | O que vem depois: um texto, ou uma tabela com as mesmas opções |
| `answers` | Outras palavras que ele espera depois desta |
| `reset`, `goodbye` | Encerra o assunto, ou a conversa |
| `before_hello` | Responde só a quem ainda não o cumprimentou |
| `cost`, `discount` | Preço que `\|TRAVELCOST\|` mostra, e quem paga menos: `"postman"` ou outro de `lib/discounts.lua` |

Uma linha também pode fazer uma destas coisas:

| Opção | O que faz |
|---|---|
| `teaches = "light healing", cost = 0` | Ensina a magia. A palavra e a pergunta já vêm prontas |
| `travel = Position(32387, 31820, 6)` | Leva o jogador e cobra. Dentro de `yes`, usa o preço da pergunta |
| `blesses = 1, cost = "\|PVPBLESSCOST\|"` | Dá uma bênção |
| `cures = "fire"` | Só responde a quem está assim, e cura. `heals_to = 65` completa a vida |
| `greets = true`, `parts = true` | Começa ou termina a conversa com outras palavras |
| `kicks = Position(...)` | Manda o jogador embora |
| `run = função` | Roda uma função da biblioteca de conversas |

Uma viagem inteira:

```lua
		{
			"carlin",
			text = "Quer ir a Carlin por |TRAVELCOST|?",
			cost = 110,
			discount = "postman",
			yes = { travel = Position(32387, 31820, 6), text = "Içar velas!" },
			no = "Fica para outro dia.",
		},
```

## Quando a tabela não basta

`npc` devolve a conversa, as palavras e o NPC, e o resto do arquivo pode usá-los:

```lua
local npcHandler, keywordHandler, npcType = npc("Maria", { ... })

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, function(npc, player, type, message)
	-- o que nenhuma resposta da tabela entendeu
end)
npcHandler:setCallback(CALLBACK_GREET, function(npc, player, message)
	return player:getLevel() >= 20 -- com false, a conversa não começa
end)
```

`npcHandler:answers({ ... })` acrescenta respostas que dependem de algo escrito depois da tabela.

| Função | Quando roda |
|---|---|
| `npcType.onBuyItem` | O jogador compra algo |
| `npcType.onSellItem` | O jogador vendeu algo |
| `npcType.onSay` | O jogador fala com ele |
| `npcType.onCloseChannel` | O jogador fecha a conversa |
| `npcType.onThink` | A cada segundo, com jogador por perto. Evite: custa tempo do servidor |

O que vários NPCs usam fica em `lib/`: descontos de viagem e dicas de Rookgaard. Um desconto novo é uma linha em `lib/discounts.lua`.

Arquivos de NPC do Canary (`Game.createNpcType`) também funcionam.
