local internalNpcName = "Telas Golem"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 304,
}

npcConfig.flags = {
	floorchange = false,
	profession = "normal",
}
npcConfig.speechBubble = SPEECHBUBBLE_NORMAL

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "What .. happened?" },
}

local npcHandler = npcType:converse()

npcHandler:setMessage(MESSAGE_GREET, "Where .. am I?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good .. bye.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good .. bye.")

-- npcType registering the npcConfig table
npcType:register(npcConfig)
