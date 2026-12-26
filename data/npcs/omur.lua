local internalNpcName = "Omur"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 146,
	lookHead = 95,
	lookBody = 0,
	lookLegs = 6,
	lookFeet = 116,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
	profession = "trader",
}
npcConfig.speechBubble = SPEECHBUBBLE_TRADE

npcType:converse()

npcConfig.shop = {
	{ itemName = "banana", clientId = 3587, buy = 3 },
	{ itemName = "carrot", clientId = 3595, buy = 4 },
	{ itemName = "grapes", clientId = 3592, buy = 5 },
	{ itemName = "melon", clientId = 3593, buy = 10 },
	{ itemName = "orange", clientId = 3586, buy = 7 },
	{ itemName = "pumpkin", clientId = 3594, buy = 10 },
	{ itemName = "sample of sand wasp honey", clientId = 8760, buy = 200 },
	{ itemName = "tomato", clientId = 3596, buy = 5 },
}

npcType:register(npcConfig)
