local internalNpcName = "Cruleo"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 254,
	lookHead = 94,
	lookBody = 115,
	lookLegs = 97,
	lookFeet = 97,
}

npcConfig.flags = {
	floorchange = false,
	profession = "trader",
}
npcConfig.speechBubble = SPEECHBUBBLE_TRADE

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "<gulp gulp>" },
	{ text = "This will earn me some handsome amount of gold!" },
	{ text = "Muhahaha!" },
}

npcType:converse()

npcConfig.shop = {
	{ itemName = "white deer antlers", clientId = 12544, sell = 400 },
	{ itemName = "white deer skin", clientId = 12545, sell = 245 },
}

npcType:register(npcConfig)
