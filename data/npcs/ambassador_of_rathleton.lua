local npcHandler = npc("Ambassador Of Rathleton", {
	job = "trader",
	outfit = { look = 472, head = 19, body = 53, legs = 61, feet = 3 },
	says = {
		"What a beautiful palace. The Kilmareshians are highly skilful architects.",
		"The new treaty of amity and commerce with Kilmaresh is of utmost importance.",
		"The pending freight from the saffron coasts is overdue.",
	},
	messages = {
		greet = "Greetings, friend.",
		walkaway = "Well, bye then.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "present") then
		if player:getStorageValue(Storage.Quest.U12_20.KilmareshQuest.Third.Recovering) == 2 then
			if player:getItemById(31263, true) then
				npcHandler:say("This is a very beautiful ring. Thank you for this generous present!", npc, creature)
				player:removeItem(31263, 1)
				player:setStorageValue(Storage.Quest.U12_20.KilmareshQuest.Third.Recovering, 3)
			else
				npcHandler:say("Didn't you bring my gift?", npc, creature)
			end
		else
			npcHandler:say("I don't need a present right now. Thank you.", npc, creature)
		end
	end

	return true
end

npcHandler:setCallback(CALLBACK_SET_INTERACTION, onAddFocus)

npcHandler:setCallback(CALLBACK_REMOVE_INTERACTION, onReleaseFocus)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
