local npcHandler = npc("Frafnar", {
	outfit = { look = 160, head = 58, body = 119, legs = 81, feet = 114 },
	messages = {
		walkaway = "See you my friend.",
		farewell = "See you my friend.",
		greet = "Don't you see that I'm trying to write a poem? <sighs> So what's the matter?",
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

local function opens(player)
	goes_to("SweetAsChocolateCake", 3)(player)
	goes_to("DoorWestMine", 1)(player)
end

npcHandler:answers({
	{
		"mission", when = is_new("SweetAsChocolateCake"),
		text = "There is indeed something you could do for me. You must know, I'm in love with Bolfana. I'm sure she'd have a beer with me if I got her a chocolate cake. Problem is that I can't leave this door as I'm on duty. Would you be so kind and help me?",
		yes = {
			text = "Great! She works in the tavern of Beregar. It's situated in the western part of the city. Bring her a chocolate cake and tell her that it was me who sent it.",
			action = goes_to("SweetAsChocolateCake", 1, true), reset = true,
		},
	},
	{
		"mission", when = at("SweetAsChocolateCake", 2),
		text = "So did you tell her that the cake came from me?",
		yes = {
			text = "Great! That's my breakthrough. Now she can't refuse to go out with me. I grant you access to the western part of the mine.",
			action = opens, reset = true,
		},
		no = {
			text = "I hope your kidding 'cause I'll find out WHAT you've told her and I can get reeeeaaaalllly angry. I grant you access to the western part of the mine.....for NOW.",
			action = opens, reset = true,
		},
	},
})
