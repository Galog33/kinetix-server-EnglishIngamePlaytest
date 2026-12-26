local internalNpcName = "Satsu"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 158,
	lookHead = 78,
	lookBody = 96,
	lookLegs = 118,
	lookFeet = 96,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
	profession = "trader",
}
npcConfig.speechBubble = SPEECHBUBBLE_TRADE

npcType:converse()

npcConfig.shop = {
	{ itemName = "cocktail glass", clientId = 9232, sell = 50 },
	{ itemName = "cocktail glass of beer", clientId = 9232, buy = 52, count = 3 },
	{ itemName = "cocktail glass of fruit juice", clientId = 9232, buy = 52, count = 14 },
	{ itemName = "cocktail glass of lemonade", clientId = 9232, buy = 52, count = 12 },
	{ itemName = "cocktail glass of mead", clientId = 9232, buy = 52, count = 16 },
	{ itemName = "cocktail glass of milk", clientId = 9232, buy = 52, count = 9 },
	{ itemName = "cocktail glass of rum", clientId = 9232, buy = 52, count = 13 },
	{ itemName = "cocktail glass of tea", clientId = 9232, buy = 52, count = 17 },
	{ itemName = "cocktail glass of water", clientId = 9232, buy = 52, count = 1 },
	{ itemName = "cocktail glass of wine", clientId = 9232, buy = 52, count = 2 },
	{ itemName = "vial of beer", clientId = 2874, buy = 52, count = 1, subType = 3 },
	{ itemName = "vial of wine", clientId = 2874, buy = 52, count = 1, subType = 2 },
	{ itemName = "vial of milk", clientId = 2874, buy = 52, count = 1, subType = 9 },
	{ itemName = "vial of mead", clientId = 2874, buy = 52, count = 1, subType = 16 },
	{ itemName = "vial of water", clientId = 2874, buy = 52, count = 1 },
}

npcType:register(npcConfig)
