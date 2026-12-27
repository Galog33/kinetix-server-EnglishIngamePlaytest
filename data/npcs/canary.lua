-- Create keywordHandler and npcHandler
-- Register npc
local npcHandler = npc("Canary", {
	job = "normal",
	outfit = { look = 128, addons = 2, mount = 42 },
	walks = { squares = 10 },
	says = { "Welcome to the Canary Server!" },
	speaks = { chance = 20 },
	shop = {
		{ id = 123, buy = 32000, sell = 16000, count = 1 },
		{ id = 130, buy = 100, count = 1 },
		{ id = 135, buy = 5000, count = 1 },
		{ id = 138, buy = 600, count = 1 },
	},
	messages = {
		farewell = "Yeah, good bye and don't come again!",
		walkaway = "You not have education?",
	},
})

-- onThink
-- onAppear
-- onDisappear
-- onMove
-- onSay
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
