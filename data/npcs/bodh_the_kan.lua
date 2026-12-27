local npcHandler = npc("Bodh The Kan", {
	outfit = { look = 1816, head = 117, body = 119, feet = 25 },
	messages = {
		farewell = "Careful around the gardens! I do not want to repeat myself.",
		walkaway = "Hmh.",
	},
	answers = {
		{ "blue valley", "blue valley", text = "The valley is rich in vegetation. Bursting of fragrance and colour in the spring and summer, it truly is a sight to behold. You need an eye and a nose for things like this, of course." },
	},
})

local function greetCallback(npc, creature)
	local player = Player(creature)
	local playerId = player:getId()

	npcHandler:setMessage(MESSAGE_GREET, "Hmh. Tread carefully around here, some of these plants are way older than you.")
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
