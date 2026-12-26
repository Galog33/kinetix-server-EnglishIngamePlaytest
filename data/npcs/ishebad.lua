local internalNpcName = "Ishebad"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 65,
}

npcConfig.flags = {
	floorchange = false,
	profession = "normal",
}
npcConfig.speechBubble = SPEECHBUBBLE_NORMAL

local npcHandler, keywordHandler = npcType:converse()

-- Promotion
local promoteKeyword = keywordHandler:addKeyword({ "promot" }, StdModule.say, { npcHandler = npcHandler, text = "Do you want to be promoted in your vocation for 20000 gold?" })
promoteKeyword:addChildKeyword({ "yes" }, StdModule.promotePlayer, { npcHandler = npcHandler, monk = true, level = 20, cost = 20000 })
promoteKeyword:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "Ok, whatever.", reset = true })

npcHandler:setMessage(MESSAGE_GREET, "Be mourned, pilgrim in flesh. Are you looking for a promotion?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye, |PLAYERNAME|!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye, |PLAYERNAME|!")

-- npcType registering the npcConfig table
npcType:register(npcConfig)
