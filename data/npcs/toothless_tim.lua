local internalNpcName = "Toothless Tim"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 128,
	lookHead = 76,
	lookBody = 20,
	lookLegs = 116,
	lookFeet = 95,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
	profession = "normal",
}
npcConfig.speechBubble = SPEECHBUBBLE_NORMAL

local npcHandler, keywordHandler = npcType:converse()

-- Dialogue keywords the NPC answers on the official server
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "Mhrm buchhh acha hnnn." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "Glgl nhhh mahmooo glll." })
keywordHandler:addKeyword({ "kiss" }, StdModule.say, { npcHandler = npcHandler, text = "Shmmm gahhh hnn uhhk hnm bahh." })
keywordHandler:addKeyword({ "day" }, StdModule.say, { npcHandler = npcHandler, text = "A splendid day for a fancy conversation." })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
