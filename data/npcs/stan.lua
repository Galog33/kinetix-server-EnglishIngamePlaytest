local internalNpcName = "Stan"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 12,
	lookHead = 94,
	lookBody = 128,
	lookLegs = 81,
	lookFeet = 128,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
	profession = "trader",
}
npcConfig.speechBubble = SPEECHBUBBLE_TRADE

npcType:converse()

npcConfig.shop = {
	{ itemName = "costume bag", clientId = 654, buy = 1000 },
	{ itemName = "party hat", clientId = 6578, buy = 600 },
	{ itemName = "party trumpet", clientId = 6572, buy = 80 },
}

npcType:register(npcConfig)
