local internalNpcName = "Lailene"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 279,
	lookHead = 114,
	lookBody = 94,
	lookLegs = 113,
	lookFeet = 114,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
	profession = "trader",
}
npcConfig.speechBubble = SPEECHBUBBLE_TRADE

local npcHandler, keywordHandler = npcType:converse()

keywordHandler:addKeyword({ "brotherhood of bones" }, StdModule.say, { npcHandler = npcHandler, text = "... what?! Uh - no, no. Of course I wouldn't have anything to do with... them." })

npcHandler:setMessage(MESSAGE_GREET, "What do you want in my magical robe store? I doubt I have anything that's of interest to you.")
npcHandler:setMessage(MESSAGE_FAREWELL, "See ya, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "See ya, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_SENDTRADE, "Here.")

npcConfig.shop = {
	{ itemName = "batwing hat", clientId = 9103, sell = 8000 },
	{ itemName = "ethno coat", clientId = 8064, buy = 750, sell = 200 },
	{ itemName = "focus cape", clientId = 8043, sell = 6000 },
	{ itemName = "jade hat", clientId = 10451, sell = 9000 },
	{ itemName = "magicians robe", clientId = 7991, buy = 450 },
	{ itemName = "spellweavers rob", clientId = 10438, sell = 12000 },
	{ itemName = "spirit cloak", clientId = 8042, buy = 1000, sell = 350 },
	{ itemName = "zaoan robe", clientId = 10439, sell = 12000 },
}

npcType:register(npcConfig)
