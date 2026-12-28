local npcHandler = npc("Rehon", {
	outfit = { look = 70 },
	messages = {
		walkaway = "See you my friend.",
		farewell = "See you my friend.",
		greet = "Hello, my friend.",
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
local CELL_KEY = 9172

npcHandler:answers({
	{
		"mission",
		when = function(player)
			return at("RoyalRescue", 6)(player) and errands.carries(player, { { CELL_KEY, 1 } })
		end,
		text = "By the Gods! You have the key to the cell! Thank you sooo much, mate. And now leave. I'll wait here until the air is clean and then I'm out of here.",
		action = function(player)
			errands.take(player, { { CELL_KEY, 1 } })
			goes_to("RoyalRescue", 7)(player)
		end,
	},
})
