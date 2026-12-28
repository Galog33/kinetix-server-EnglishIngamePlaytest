local npcHandler = npc("Xorlosh", {
	outfit = { look = 160, head = 41, body = 95, legs = 75, feet = 95 },
	messages = {
		walkaway = "See you my friend.",
		farewell = "See you my friend.",
		greet = "Who are you? Are you a genius in mechanics? You don't look like one.",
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

local function is_new(quest)
	return function(player)
		return player:own():quest(BEREGAR .. quest) < 1
	end
end

local errands = include("quests/errands")
local GEAR_WHEEL = 8775

npcHandler:answers({
	{
		"mission", when = is_new("GoingDown"),
		text = "Hmmmm, you could indeed help me. See this mechanism? Some son of a rotworm put WAY too much stuff on this elevator and now it's broken. I need 3 gear wheels to fix it. You think you could get them for me?",
		yes = {
			text = "That would be great! Maybe a blacksmith can forge you some. Come back when you got them and ask me about your mission.",
			action = goes_to("GoingDown", 1, true), reset = true,
		},
	},
	{
		"mission",
		when = function(player)
			return at("GoingDown", 1)(player) and errands.carries(player, { { GEAR_WHEEL, 3 } })
		end,
		text = "HOLY MOTHER OF ALL ROTWORMS! You did it and they are of even better quality than the old ones. You should be the first one to try the elevator, just jump on it. See you my friend.",
		action = function(player)
			errands.take(player, { { GEAR_WHEEL, 3 } })
			goes_to("GoingDown", 2)(player)
		end,
	},
	{
		"tunnel", when = at("RoyalRescue", 1),
		text = {
			"There should be a book in our library about tunnelling. I don't have that much time to talk to you about that. ...",
			"If you want to have some information, you'll just have to find that book. If you need some equipment, go ask Harog. You'll find the library in the north eastern wing of Beregar city.",
		},
	},
	{
		"book", when = at("RoyalRescue", 1),
		text = "The book about tunnelling is in the library which is located in the north eastern wing of Beregar city.",
	},
})
