local internalNpcName = "Yulas"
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
	lookHead = 58,
	lookBody = 43,
	lookLegs = 38,
	lookFeet = 76,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
	profession = "trader",
}
npcConfig.speechBubble = SPEECHBUBBLE_TRADE

npcType:converse()

npcConfig.shop = {
	{ itemName = "big table kit", clientId = 2314, buy = 30 },
	{ itemName = "round table kit", clientId = 2316, buy = 25 },
	{ itemName = "small table kit", clientId = 2319, buy = 20 },
	{ itemName = "square table kit", clientId = 2315, buy = 25 },
	{ itemName = "trophy stand", clientId = 872, buy = 50 },
}

npcType:register(npcConfig)
