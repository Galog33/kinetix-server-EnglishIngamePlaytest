local npcHandler = npc("Chesa The Guardian", {
	outfit = { look = 1817, head = 21, feet = 95, addons = 1 },
	still = true,
	messages = {
		farewell = "Safe travels!",
		walkaway = "Alright then.",
	},
	answers = {
		{ "name", "name", text = "My name is Chesa, I greet you." },
		{ "blue valley", "blue valley", text = "The valley of the Merudri has been our home for a long time. There have been guardians around here since I remember. I always wanted to become one of them and here I am." },
		{ "merudri", "merudri", text = "Indeed, we are Merudri. You are now in the centre of our sacred sanctuary and ancestral home, the Blue Valley." },
	},
})

local function greetCallback(npc, creature)
	local player = Player(creature)
	local playerId = player:getId()
	local isMonk = player:getVocation():getBaseId() == VOCATION.BASE_ID.MONK

	local title = isMonk and "fellow monk" or "traveller"
	local message = string.format("Welcome, %s. Into this valley's blue, warm bosom you are invited. Stay with us, listen and learn.", title)

	npcHandler:setMessage(MESSAGE_GREET, message)
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
