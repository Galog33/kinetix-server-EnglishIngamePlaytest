local internalNpcName = "Victor"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 134,
	lookHead = 21,
	lookBody = 78,
	lookLegs = 38,
	lookFeet = 95,
	lookAddons = 3,
}

npcConfig.flags = {
	floorchange = false,
	profession = "trader",
}
npcConfig.speechBubble = SPEECHBUBBLE_TRADE

npcType:converse()

npcConfig.shop = {
	{ itemName = "great health potion", clientId = 239, buy = 300 },
	{ itemName = "health potion", clientId = 266, buy = 75 },
	{ itemName = "strong health potion", clientId = 236, buy = 150 },
	{ itemName = "ultimate health potion", clientId = 7643, buy = 500 },
}

npcType:register(npcConfig)
