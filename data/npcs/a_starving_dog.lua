local internalNpcName = "A Starving Dog"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 258,
}

npcConfig.flags = {
	floorchange = false,
	profession = "trader",
}
npcConfig.speechBubble = SPEECHBUBBLE_TRADE

local npcHandler, keywordHandler = npcType:converse()

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "meat") then
		if player:removeItem(3577, 1) then
			npcHandler:say("<munch>", npc, creature)
			if player:getStorageValue(Storage.Quest.U8_0.TheIceIslands.Mission01) == 1 then
				player:setStorageValue(Storage.Quest.U8_0.TheIceIslands.Questline, 2)
				player:setStorageValue(Storage.Quest.U8_0.TheIceIslands.Mission01, 2) -- Questlog The Ice Islands Quest, Befriending the Musher
			end
			npcHandler:removeInteraction(npc, creature)
		end
	end
	return true
end

npcHandler:setMessage(MESSAGE_WALKAWAY, "")
keywordHandler:addGreetKeyword({ "sniffler" }, { npcHandler = npcHandler, text = "<sniff>" })
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
