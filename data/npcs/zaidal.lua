local internalNpcName = "Zaidal"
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
	lookBody = 44,
	lookLegs = 77,
	lookFeet = 95,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
	profession = "trader",
}
npcConfig.speechBubble = SPEECHBUBBLE_TRADE

npcType:converse()

npcConfig.shop = {
	{ itemName = "bamboo drawer kit", clientId = 2465, buy = 20 },
	{ itemName = "bamboo table kit", clientId = 2350, buy = 25 },
	{ itemName = "ivory chair kit", clientId = 2422, buy = 25 },
	{ itemName = "stone table kit", clientId = 2347, buy = 30 },
	{ itemName = "trunk chair kit", clientId = 2426, buy = 20 },
	{ itemName = "trunk table kit", clientId = 2352, buy = 20 },
	{ itemName = "tusk", clientId = 3044, sell = 100 },
	{ itemName = "tusk chair kit", clientId = 2418, buy = 25 },
	{ itemName = "tusk table kit", clientId = 2348, buy = 25 },
}

npcType:register(npcConfig)
