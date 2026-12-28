local npcHandler = npc("Bolfona", {
	outfit = { look = 160, head = 37, body = 16, legs = 54, feet = 114 },
	shop = {
		{ "bread", buy = 4 },
		{ "cheese", buy = 4 },
		{ "ham", buy = 8 },
		{ "meat", buy = 5 },
		{ "mug of beer", id = 2880, buy = 2, count = 3 },
	},
	messages = {
		walkaway = "See you my friend.",
		farewell = "See you my friend.",
		greet = "Are you talking to me? Well, go on chatting but don't expect an answer.",
	},
})

local BEREGAR = "U8_4.TheHiddenCityOfBeregar."

local function at(quest, step)
	return function(player)
		return player:own():quest(BEREGAR .. quest) == step
	end
end

local function goes_to(quest, step, starts)
	return function(player)
		player:own():set_quest(BEREGAR .. quest, step)
		if starts then
			player:own():set_quest(BEREGAR .. "DefaultStart", 1)
		end
	end
end

local errands = include("quests/errands")
local CAKE = 8019

npcHandler:answers({
	{
		"chocolate cake",
		when = function(player)
			return at("SweetAsChocolateCake", 1)(player) and errands.carries(player, { { CAKE, 1 } })
		end,
		text = "Is that for me?",
		yes = {
			text = "Err, thanks. I doubt it's from you. Who sent it?",
			when = function(player)
				return errands.carries(player, { { CAKE, 1 } })
			end,
			action = function(player)
				errands.take(player, { { CAKE, 1 } })
				goes_to("SweetAsChocolateCake", 2)(player)
			end,
			answers = {
				{ "frafnar", text = "Oh, Frafnar. That's so nice of him. I gotta invite him for a beer.", reset = true },
				{ "", text = "Never heard that name. Well, I don't mind, thanks for the cake.", reset = true },
			},
		},
	},
})
