local internalNpcName = "Ambassador Of Rathleton"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 472,
	lookHead = 19,
	lookBody = 53,
	lookLegs = 61,
	lookFeet = 3,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
	profession = "trader",
}
npcConfig.speechBubble = SPEECHBUBBLE_TRADE

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "What a beautiful palace. The Kilmareshians are highly skilful architects." },
	{ text = "The new treaty of amity and commerce with Kilmaresh is of utmost importance." },
	{ text = "The pending freight from the saffron coasts is overdue." },
}

local npcHandler = npcType:converse()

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

npcHandler:setMessage(MESSAGE_GREET, "Greetings, friend.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Well, bye then.")

npcHandler:setCallback(CALLBACK_SET_INTERACTION, onAddFocus)
npcHandler:setCallback(CALLBACK_REMOVE_INTERACTION, onReleaseFocus)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
