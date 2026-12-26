local internalNpcName = "Borkas"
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
	lookHead = 77,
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
	{ itemName = "armor rack kit", clientId = 6111, buy = 90 },
	{ itemName = "barrel kit", clientId = 2523, buy = 12 },
	{ itemName = "bookcase kit", clientId = 6370, buy = 70 },
	{ itemName = "box", clientId = 2469, buy = 10 },
	{ itemName = "chest", clientId = 2472, buy = 10 },
	{ itemName = "crate", clientId = 2471, buy = 10 },
	{ itemName = "drawer kit", clientId = 2433, buy = 18 },
	{ itemName = "dresser kit", clientId = 2441, buy = 25 },
	{ itemName = "locker kit", clientId = 2449, buy = 30 },
	{ itemName = "treasure chest", clientId = 2478, buy = 1000 },
	{ itemName = "trough kit", clientId = 2524, buy = 7 },
	{ itemName = "trunk kit", clientId = 2483, buy = 10 },
	{ itemName = "venorean cabinet kit", clientId = 18015, buy = 90 },
	{ itemName = "venorean drawer kit", clientId = 18019, buy = 40 },
	{ itemName = "venorean wardrobe kit", clientId = 18017, buy = 50 },
	{ itemName = "weapon rack kit", clientId = 6109, buy = 90 },
}

npcType:register(npcConfig)
