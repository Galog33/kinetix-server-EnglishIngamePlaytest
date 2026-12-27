local function onReleaseFocus(npc, creature)
	ClearTerebanMessages(npc, creature)
end

local npcHandler = npc("Tereban", {
	outfit = { look = 132, head = 38, body = 48, legs = 20, feet = 76 },
	messages = {
		greet = "Greetings, friend. Good you are showing up.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	ParseTerebanSay(npc, creature, message, npcHandler)
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setCallback(CALLBACK_REMOVE_INTERACTION, onReleaseFocus)
