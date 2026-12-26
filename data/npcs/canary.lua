local npcName = "Canary"

local npcType = Game.createNpcType(npcName)
local npcConfig = {}

npcConfig.name = npcName
npcConfig.description = npcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 10

npcConfig.outfit = {
	lookType = 128,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 2,
	lookMount = 42,
}

npcConfig.voices = {
	interval = 15000,
	chance = 20,
	{ text = "Welcome to the Canary Server!" },
}

npcConfig.flags = {
	floorchange = false,
	profession = "normal",
}
npcConfig.speechBubble = SPEECHBUBBLE_NORMAL

-- Npc shop
npcConfig.shop = {
	{ clientId = 123, buy = 32000, sell = 16000, count = 1 },
	{ clientId = 130, buy = 100, count = 1 },
	{ clientId = 135, buy = 5000, count = 1 },
	{ clientId = 138, buy = 600, count = 1 },
}

-- Create keywordHandler and npcHandler
local npcHandler, keywordHandler = npcType:converse()

-- onThink
-- onAppear
-- onDisappear
-- onMove
-- onSay
-- Function called by the callback "npcHandler:setCallback(CALLBACK_GREET, greetCallback)" in end of file
local function greetCallback(npc, creature)
	local playerId = creature:getId()
	npcHandler:setMessage(MESSAGE_GREET, "Hello |PLAYERNAME|, you need more info about {canary}?")
	return true
end

-- On creature say callback
local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "canary") then
		npcHandler:say({
			"The goal is for Canary to be an 'engine', that is, it will be \z
				a server with a 'clean' datapack, with as few things as possible, \z
				thus facilitating development and testing.",
			"See more on our {discord group}.",
		}, npc, creature, 3000)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "discord group") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("This the our discord group link: {https://discordapp.com/invite/3NxYnyV}", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

-- Set to local function "greetCallback"
npcHandler:setCallback(CALLBACK_GREET, greetCallback)
-- Set to local function "creatureSayCallback"
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

-- Bye message
npcHandler:setMessage(MESSAGE_FAREWELL, "Yeah, good bye and don't come again!")
-- Walkaway message
npcHandler:setMessage(MESSAGE_WALKAWAY, "You not have education?")

-- Register npc
npcType:register(npcConfig)
