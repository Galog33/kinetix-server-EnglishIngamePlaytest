local internalNpcName = "Ned Nobel"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

-- ASSUMED(15.40): the sources do not show his clothes
npcConfig.outfit = {
	lookType = 132,
	lookHead = 78,
	lookBody = 94,
	lookLegs = 114,
	lookFeet = 115,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
	profession = "trader",
}
npcConfig.speechBubble = SPEECHBUBBLE_TRADE

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "A prosperous new year!" },
	{ text = "Rockits for everyone! Come and have some fun!" },
}

npcConfig.shop = {
	{ itemName = "fireworks rocket", clientId = 6576, buy = 50 },
}

local npcHandler, keywordHandler = npcType:converse()

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	if MsgContains(message, "secret") then
		npcHandler:say("No, I will not tell you and now stop bothering me I have to work.", npc, creature)
		npcHandler:removeInteraction(npc, creature)
		npcHandler:resetNpc(creature)
	end
	return true
end

local function answer(words, text)
	for _, word in ipairs(words) do
		keywordHandler:addKeyword({ word }, StdModule.say, { npcHandler = npcHandler, text = text })
	end
end

answer({ "name" }, "My name is Ned. Ned Nobel. Maybe you knew my father, his name was Alfred!")
answer({ "alfred", "father" }, "He laid the foundation for my invention.")
answer({ "invention" }, "I did plenty of testing and I can proudly say that they are much safer and better now. Nevertheless I can't tell you the formula. It's a secret.")
answer({ "job" }, "I'm an inventor and a salesman. You know, without money no inventions.")

npcHandler:setMessage(MESSAGE_GREET, "Hi fellow, do you need rockits for the upcoming turn of the year? Just let me know if you want to {trade}.")
npcHandler:setMessage(MESSAGE_SENDTRADE, "Here, take a look. But don't light them here in my pocket! I wish you a Happy New Year!")
npcHandler:setMessage(MESSAGE_FAREWELL, "I wish you a prosperous new year |PLAYERNAME|!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "I wish you a prosperous new year!")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcType:register(npcConfig)
