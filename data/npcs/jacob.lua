local oramond = include("quests/oramond")

local npcHandler = npc("Jacob", {
	outfit = { look = 574, head = 114, body = 114, legs = 114, feet = 114, addons = 3 },
	messages = {
		greet = "<nods> Hi.",
		farewell = "<nods> See ya.",
	},
})

-- Both brothers answer the same.
npcHandler:answers(oramond.brothers())
