local npcName = "John"
local npcType = Game.createNpcType("John (Bounac)")
local npcConfig = {}

npcConfig.name = npcName
npcConfig.description = npcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 1245,
	lookHead = 40,
	lookBody = 0,
	lookLegs = 99,
	lookFeet = 28,
	lookAddons = 3,
}

npcConfig.flags = {
	floorchange = false,
	profession = "trader",
}
npcConfig.speechBubble = SPEECHBUBBLE_TRADE

npcType:converse()

npcConfig.shop = {
	{ clientId = 36951, buy = 10000 },
	{ clientId = 36952, buy = 10000 },
	{ clientId = 36953, buy = 10000 },
	{ clientId = 36954, buy = 10000 },
	{ clientId = 36955, buy = 10000 },
	{ clientId = 36956, buy = 10000 },
}

npcType:register(npcConfig)
