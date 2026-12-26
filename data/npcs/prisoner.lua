local internalNpcName = "Prisoner"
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
	lookHead = 19,
	lookBody = 57,
	lookLegs = 76,
	lookFeet = 38,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
	profession = "normal",
}
npcConfig.speechBubble = SPEECHBUBBLE_NORMAL

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Ahhhh!" },
	{ text = "Have mercy!" },
	{ text = "I admit! I admit!" },
	{ text = "I repent!" },
	{ text = "Noooooo!" },
	{ text = "Please! I beg you to stop!" },
	{ text = "Take it away! Please!" },
}

npcType:converse()

-- npcType registering the npcConfig table
npcType:register(npcConfig)
