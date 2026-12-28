local npcHandler = npc("Faloriel", {
	job = "banker",
	outfit = { look = 159, head = 113, body = 100, legs = 29, feet = 97 },
	still = true,
	says = {
		"Health potions! Mana potions! Buy them here!",
		"All kinds of potions available here!",
	},
	shop = {
		{ "empty potion flask", sell = 5 },
		{ "empty potion flask", id = 284, sell = 5 },
		{ "empty potion flask", id = 285, sell = 5 },
		{ "great health potion", buy = 225 },
		{ "great mana potion", buy = 158 },
		{ "superior mana potion", buy = 254 },
		{ "distilled superior mana potion", buy = 381 },
		{ "distilled ultimate mana potion", buy = 732 },
		{ "great spirit potion", buy = 254 },
		{ "health potion", buy = 50 },
		{ "mana potion", buy = 56 },
		{ "strong health potion", buy = 115 },
		{ "strong mana potion", buy = 108 },
		{ "supreme health potion", buy = 650 },
		{ "ultimate health potion", buy = 379 },
		{ "ultimate mana potion", buy = 488 },
		{ "ultimate spirit potion", buy = 488 },
		{ "vial", sell = 5 },
	},
	messages = {
		greet = "Greetings, dear guest and welcome to my {potion} shop.",
		walkaway = "Well, bye then.",
	},
})

local MEMORIES = "U12_20.KilmareshQuest.Fifth.Memories"
local HALLUCINOGEN, PRICE = 31350, 1000

npcHandler:answers({
	{
		"ring",
		text = "So, the Librarian sent you. Well, yes, I have a vial of the hallucinogen you need. I'll give it to you for 1000 gold. Do you agree?",
		-- Another vial may be needed until the last memory was seen.
		when = function(player)
			local step = player:own():quest(MEMORIES)
			return step >= 1 and step <= 3
		end,
		answers = {
			{
				"yes",
				text = "Great. Here, take it.",
				reset = true,
				when = function(player)
					return player:getMoney() + player:getBankBalance() >= PRICE
				end,
				action = function(player)
					if player:removeMoneyBank(PRICE) then
						player:own():hand(HALLUCINOGEN)
					end
				end,
			},
			{ "yes", text = "You do not have enough money.", reset = true },
			{ "no", text = "Then not.", reset = true },
		},
	},
	{ "ring", text = "I don't have anything to offer you regarding a ring." },
})
