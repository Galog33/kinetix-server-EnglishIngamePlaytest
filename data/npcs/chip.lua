local woods = include("lumberjack")

-- ASSUMED(15.40): his outfit. The words are those on TibiaWiki.
local npcHandler = npc("Chip", {
	outfit = { look = 129, head = 115, body = 101, legs = 120, feet = 115 },
	shop = {
		{ "wood", id = 5901, sell = 50 },
	},
	messages = {
		greet = "Please don't keep me from my {work}.",
		farewell = "Probably better that way.",
		walkaway = "Probably better that way.",
	},
	answers = {
		{ "queen", also = { "eloise" }, text = "Queen Eloise from Carlin likely wouldn't approve. Be so kind to keep this little secret to yourself." },
	},
})

npcHandler:setCallback(CALLBACK_GREET, function(_, player)
	woods.meet(player)
	return true
end)
