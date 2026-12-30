local errands = include("quests/errands")

local CASK = "U8_1.TibiaTales.BrownAleCask"

local npcHandler = npc("Boozer", {
	outfit = { look = 128, head = 76, body = 20, legs = 116, feet = 76 },
	shop = {
		{ "bread", buy = 4 },
		{ "cheese", buy = 6 },
		{ "cookie", buy = 5 },
		{ "ham", buy = 8 },
		{ "ice cream cone", buy = 10 },
		{ "meat", buy = 5 },
		{ "mug of beer", id = 2880, buy = 2, count = 3 },
		{ "mug of lemonade", id = 2880, buy = 2, count = 12 },
		{ "mug of water", id = 2880, buy = 1, count = 1 },
		{ "mug of wine", id = 2880, buy = 3, count = 2 },
	},
	messages = {
		greet = "Welcome to the Hard Rock Racing Track, |PLAYERNAME|.",
	},
	answers = {
		-- One for each character, only for who asks. ASSUMED(15.40): his words.
		{
			"cask of brown ale",
			when = function(player)
				return player:own():quest(CASK) < 1
			end,
			text = "Do you want to buy a cask of brown ale for 3000 gold?",
			answers = errands.deal({
				price = 3000, gives = { { 8774, 1 } },
				thanks = "Here you are. Handle it with care!",
				action = function(player)
					player:own():set_quest(CASK, 1)
				end,
			}),
		},
		{ "cask of brown ale", text = "I already sold you one. I have none left for you." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "mission") then
		if player:getStorageValue(Storage.Quest.U8_1.TibiaTales.UltimateBoozeQuest) == 2 and player:removeItem(136, 1) then
			player:setStorageValue(Storage.Quest.U8_1.TibiaTales.UltimateBoozeQuest, 3)
			npcHandler:setTopic(playerId, 0)
			player:addItem(5710, 1)
			player:addItem(3035, 10)
			player:addExperience(100, true)
			npcHandler:say("Yessss! Now I only need to build my own small brewery, figure out the secret recipe, duplicate the dwarvish brew and BANG I'll be back in business! Here take this as a reward.", npc, creature)
		elseif player:getStorageValue(Storage.Quest.U8_1.TibiaTales.UltimateBoozeQuest) < 1 then
			npcHandler:setTopic(playerId, 1)
			npcHandler:say("Shush!! I don't want everybody to know what I am up to. Listen, things are not going too well, I need a new attraction. Do you want to help me?", npc, creature)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			player:setStorageValue(Storage.Quest.U8_1.TibiaTales.DefaultStart, 1)
			player:setStorageValue(Storage.Quest.U8_1.TibiaTales.UltimateBoozeQuest, 1)
			player:addItem(138, 1)
			npcHandler:say("Good! Listen closely. Take this bottle and go to Kazordoon. I need a sample of their very special brown ale. You may find a cask in their brewery. Come back as soon as you got it.", npc, creature)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
