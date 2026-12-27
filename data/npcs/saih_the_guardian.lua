local npcHandler = npc("Saih The Guardian", {
	outfit = { look = 1816, head = 115, feet = 95, addons = 1 },
	still = true,
	messages = {
		farewell = "Beware!",
		walkaway = "Mh.",
	},
	answers = {
		{ "name", "name", text = "Name is Saih, I greet you, pilgrim." },
		{ "blue valley", "blue valley", text = "The valley has been our home as it has been the home of our ancestors who were separated from the birth-place. It is a place worth fighting for. As is the legacy of the Merudri and everything we achieved." },
		{ "merudri", "merudri", text = "We are Merudri, this valley has been our sanctuary for centuries and is the only thing left from our true ancestral home." },
	},
})

local function greetCallback(npc, creature)
	local player = Player(creature)
	local playerId = player:getId()
	local isMonk = player:getVocation():getBaseId() == VOCATION.BASE_ID.MONK

	local message = isMonk and "Beware, especially as a monk, there are rules to obey when visiting the valley." or "Careful there. You are welcome here but treat this sacred place with respect."

	npcHandler:setMessage(MESSAGE_GREET, message)
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
