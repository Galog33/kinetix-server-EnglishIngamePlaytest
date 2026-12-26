local internalNpcName = "Sessek"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 339,
}

npcConfig.flags = {
	floorchange = false,
	profession = "trader",
}
npcConfig.speechBubble = SPEECHBUBBLE_TRADE

npcType:converse()

npcConfig.shop = {
	{ itemName = "banana", clientId = 3587, buy = 6 },
	{ itemName = "coconut", clientId = 3589, buy = 8 },
	{ itemName = "cookie", clientId = 3598, buy = 2 },
	{ itemName = "fish", clientId = 3578, buy = 5 },
	{ itemName = "jalapeno pepper", clientId = 8016, buy = 4 },
	{ itemName = "mango", clientId = 5096, buy = 10 },
	{ itemName = "melon", clientId = 3593, buy = 12 },
	{ itemName = "orange", clientId = 3586, buy = 5 },
	{ itemName = "peas", clientId = 11683, buy = 3 },
	{ itemName = "pineapple", clientId = 11459, buy = 14 },
	{ itemName = "roll", clientId = 3601, buy = 2 },
	{ itemName = "vial of coconut milk", clientId = 2874, buy = 6, count = 15 },
	{ itemName = "vial of fruit juice", clientId = 2874, buy = 6, count = 14 },
	{ itemName = "vial of tea", clientId = 2874, buy = 6, count = 17 },
	{ itemName = "vial of water", clientId = 2874, buy = 6, count = 1 },
	{ itemName = "vial of wine", clientId = 2874, buy = 6, count = 2 },
}

npcType:register(npcConfig)
