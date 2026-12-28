local yalahar = include("quests/yalahar")
local PALIMUTH, AZERUS = yalahar.PALIMUTH, yalahar.AZERUS

local npcHandler = npc("Mr. West", {
	outfit = { look = 151, head = 58, body = 25, legs = 29, feet = 114 },
})

-- Which of the two he deals with depends on who got to him without a fight.
-- See scripts/quests/yalahar.lua for what `MrWestDoor` tells.
npcHandler:answers({
	yalahar.step({
		from = 24,
		says = "Yes, for the sake of my life I'll accept those terms. I know when I have lost. Tell your master I will comply with his orders.",
		when = function(player)
			return yalahar.get(player, "MrWestDoor") == AZERUS
		end,
		to = 25,
		sets = { Mission04 = 4, MrWestStatus = AZERUS },
	}),
	yalahar.step({
		from = 24,
		says = "Indeed, I can see the benefits of a mutual agreement. I will later read the details and send a letter to your superior.",
		to = 25,
		sets = { Mission04 = 3, MrWestStatus = PALIMUTH },
	}),
})

npcHandler:setCallback(CALLBACK_GREET, function(_, creature)
	local fought = yalahar.get(Player(creature):own(), "MrWestDoor") == AZERUS
	npcHandler:setMessage(MESSAGE_GREET, fought and {
		"Murderer! But .. I give in, you won! ...",
		"Dictate me your conditions but please, I beg you, spare my life. What do you want?",
	} or {
		"Wh .. What? How did you get here? Where are all the guards? You .. you could have killed me but yet you chose to talk? What a relief! ...",
		"So what brings you here my friend, if I might call you like that?",
	})
	return true
end)
