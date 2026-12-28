local npcHandler = npc("Grombur", {
	outfit = { look = 160, head = 114, body = 77, legs = 79, feet = 114 },
	messages = {
		walkaway = "See you my friend.",
		farewell = "See you my friend.",
		greet = "STOP RIGHT THERE!..... Oh, just a human. What's up big guy?",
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
local BROWN_ALE = 8774

npcHandler:answers({
	{
		"nokmir", when = at("JusticeForAll", 2),
		text = "Oh well, I liked Nokmir. He used to be a good dwarf until that day on which he stole the ring from {Rerun}.",
		answers = { {
			"rerun",
			text = "Yeah, he's the lucky guy in this whole story. I heard rumours that emperor Rehal had plans to promote Nokmir, but after this whole thievery story, he might pick Rerun instead.",
			action = goes_to("JusticeForAll", 3), reset = true,
		} },
	},
	{
		"mission", when = is_new("TheGoodGuard"),
		text = "Got any dwarven brown ale?? I DON'T THINK SO....and Bolfana, the tavern keeper, won't sell you anything. I'm sure about that...she doesn't like humans... I tell you what, if you get me a cask of dwarven brown ale, I allow you to enter the mine. Alright?",
		yes = {
			text = "Haha, fine! Don't waste time and get me the ale. See you.",
			action = goes_to("TheGoodGuard", 1, true), reset = true,
		},
	},
	{
		"mission",
		when = function(player)
			return at("TheGoodGuard", 1)(player) and errands.carries(player, { { BROWN_ALE, 1 } })
		end,
		text = "HOW?....WHERE?....AHHHH, I don't mind....SLUUUUUURP....tastes a little flat but I had worse. Thank you. Just don't tell anyone that I let you in.",
		action = function(player)
			errands.take(player, { { BROWN_ALE, 1 } })
			goes_to("TheGoodGuard", 2)(player)
			goes_to("DoorSouthMine", 1)(player)
		end,
	},
})
