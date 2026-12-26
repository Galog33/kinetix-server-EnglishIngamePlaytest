local internalNpcName = "Harog"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 160,
	lookHead = 37,
	lookBody = 16,
	lookLegs = 54,
	lookFeet = 114,
}

npcConfig.flags = {
	floorchange = false,
	profession = "trader",
}
npcConfig.speechBubble = SPEECHBUBBLE_TRADE

npcConfig.shop = {
	{ name = "metal fitting", clientId = 9115, buy = 500 },
	{ name = "nail", clientId = 953, sell = 10 },
	{ name = "flask of rust remover", clientId = 9016, buy = 50, storageKey = Storage.Quest.U8_4.TheHiddenCityOfBeregar.JusticeForAll, storageValue = 6 },
}

local npcHandler = npcType:converse()

npcHandler:setMessage(MESSAGE_GREET, "Hello.")
npcHandler:setMessage(MESSAGE_FAREWELL, "It was a pleasure to help you, |PLAYERNAME|.")
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:setMessage(MESSAGE_SENDTRADE, "Keep in mind you won't find better offers here. Just browse through my wares.")

-- npcType registering the npcConfig table
npcType:register(npcConfig)
