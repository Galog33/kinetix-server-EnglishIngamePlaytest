local npcHandler = npc("Tehlim", {
	outfit = { look = 66 },
	messages = {
		walkaway = "See you my friend.",
		farewell = "See you my friend.",
		greet = "Hello. I'm so glad someone has found me. Did you meet THEM?!",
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

npcHandler:answers({
	{
		"mission", when = at("RoyalRescue", 5),
		text = "I warn you, those trolls are WAY more dangerous than the usual kind. Alone, I can't do anything for my brothers. Find a way to the trolls' hideout and rescue my brothers. Are you willing to help me?",
		yes = { text = "Great! I hope you find my brothers. Good luck!", action = goes_to("RoyalRescue", 6), reset = true },
	},
})
