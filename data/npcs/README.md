# NPCs

 Each file `.lua` of this folder is a NPC, written in a table. Where it stays in the world is in the archive `-npc.xml` Map. Changes are valid when restarting the server.

Greeting, goodbye, buying and selling are all ready. NPC Yeah, the one who sells and the one who says,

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
		{ "secret", text = "Do you really want to know?", yes = "I do not know either.", no = "Better that way." },
	},
})
```

 What you don't write looks like most NPCs. A write error leaves the file out, and the server says the file, the line, and what's wrong.

## O NPC

| Option | What it does |  Without her |
|---|---|---|
| `outfit` | `look` (roupa) ou `item`, e `head`, `body`, `legs`, `feet`, `addons`, `mount` |  invisible |
| `job` |  Drawing on the head: `normal`, `trader`, `banker`, `sailor`, `king`, `queen` | `trader`  If you have a store |
| `still`, `walks` | `still = true` He's not. `walks = { every = 2, squares = 2 }`: seconds between steps and how far it goes | Walks like in the example |
| `says`, `shouts`, `speaks` | You talk and scream loosely, and when: `{ every = 15, chance = 50 }` | as in the example |
| `name`, `description` | Shown name and text when looking, if other | the start name |
| `health`, `speed`, `light`, `pushable`, `changes_floor` |  Body Details | the common |
| `greets`, `trades`, `talks` | `false` Takes the greetings ready, the word "trade" or the whole conversation | ligados |

`messages` Swap ready phrases: `greet`, `farewell`, `walkaway` (the player left), `trade` e `decline`.

## Database

`bank = true`  makes him a banker: balance, deposit, withdrawal, transfer, guild account and exchange of coins. `bank = { guilds = false }`, `transfers`, `guilds` ou `changes`.

## Store

`buy` is what the player pays and `sell` is what they receive. `count` specifies charges or the liquid, where applicable. When two items have the same name, use `id = 3003`. `needs = { storage, value }` only shows the item to players who reached that stage. Listing the same item twice, once with `needs`, gives players who completed the quest a discount: each player sees only the lowest price available to them. `currency = 22118` changes the currency for the entire shop.

The player says the name of one and sees it:

```lua
	shop = {
		potions = { { "mana potion", buy = 56 } },
		["exercise weapons"] = { { "exercise rod", buy = 434028, count = 500 } },
	},
```

In the phrase `trade` and in the answers, `|SHOPS|` You'll see, you'll see, you'll see.

## Answers

 Each line of `answers` It starts with the words the player says. `{ "comprar", "corda" }`It's worth the first line you serve, and capitals don't matter. `""`It's for everything that no other line has understood, except greetings.

| Option | What it does |
|---|---|
| `text` | The answer. A list turns into several lines, one after the other. A function that receives the player serves for changing texts, such as "lack 5" |
| `also` |  Other words for the same answer |
| `when` |  Function that says if the line is valid for this player. If not, the next one is attempted. Receives the player, the numbers he said and the phrase, in tiny |
| `action` |  Function that rotates along with the answer |
| `yes`, `no`, `otherwise` |  What comes next: a text, or a table with the same options |
| `answers` |  Other words he expects after this |
| `reset`, `goodbye` |  Shut it down, or the conversation |
| `before_hello` |  Answers only to those who have not yet greeted you |
| `cost`, `discount` | Price which `\|TRAVELCOST\|` Shows, and who pays less: `"postman"`  or other `lib/discounts.lua` |

A line can also do one of these things:

| Option | What it does |
|---|---|
| `teaches = "light healing", cost = 0` | The word and the question are ready |
| `travel = Position(32387, 31820, 6)` | Take the player and snake. Inside `yes`, use the price of the question |
| `blesses = 1, cost = "\|PVPBLESSCOST\|"` |  Give a blessing |
| `cures = "fire"` | It only answers to those who are like this, and it heals. `heals_to = 65` completes life |
| `greets = true`, `parts = true` |  Start or finish the conversation in other words |
| `kicks = Position(...)` |  Send the player away |
| `run = função` | Runs a function from the chat library |

A whole trip:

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

## When table is not enough

`npc`  returns the conversation, the words and the NPC, and the rest of the file can use them:

```lua
local npcHandler, keywordHandler, npcType = npc("Maria", { ... })

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, function(npc, player, type, message)
	-- called when no response in the table matches
end)
npcHandler:setCallback(CALLBACK_GREET, function(npc, player, message)
	return player:getLevel() >= 20 -- false prevents the conversation from starting
end)
```

`npcHandler:answers({ ... })`  adds answers that depend on something written after the table.

|  Function | ♪ When it spins ♪ |
|---|---|
| `npcType.onBuyItem` | The player buys something |
| `npcType.onSellItem` | The player sold something |
| `npcType.onSay` | The player talks to him |
| `npcType.onCloseChannel` | Player closes conversation |
| `npcType.onThink` |  Every second, with player around. Avoid: costs server time |

 What several NPCs use stays in `lib/`: travel discounts and Rookgaard tips. A new discount is a line on `lib/discounts.lua`.

 Files from NPC  Canary (`Game.createNpcType`) also work.
