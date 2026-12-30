local fool = include("quests/fool")
local function endConversationWithDelay(npcHandler, npc, creature)
	addEvent(function()
		npcHandler:unGreet(npc, creature)
	end, 1000)
end

local npcHandler = npc("Nah'Bob", {
	outfit = { look = 80 },
	shop = {
		{ "angelic axe", sell = 5000 },
		{ "blue robe", sell = 10000 },
		{ "bonelord shield", buy = 7000, sell = 1200 },
		{ "boots of haste", sell = 30000 },
		{ "broadsword", sell = 500 },
		{ "butcher's axe", sell = 18000 },
		{ "crown armor", sell = 12000 },
		{ "crown helmet", sell = 2500 },
		{ "crown legs", sell = 12000 },
		{ "crown shield", sell = 8000 },
		{ "crusader helmet", sell = 6000 },
		{ "dragon lance", sell = 9000 },
		{ "dragon shield", sell = 4000 },
		{ "earth spike sword", sell = 1000 },
		{ "earth war hammer", sell = 1200 },
		{ "energy spike sword", sell = 1000 },
		{ "energy war hammer", sell = 1200 },
		{ "fiery spike sword", sell = 1000 },
		{ "fiery war hammer", sell = 1200 },
		{ "fire axe", sell = 8000 },
		{ "fire sword", sell = 4000 },
		{ "glorious axe", sell = 3000 },
		{ "guardian shield", sell = 2000 },
		{ "ice rapier", sell = 1000 },
		{ "icy spike sword", sell = 1000 },
		{ "icy war hammer", sell = 1200 },
		{ "noble armor", buy = 8000, sell = 900 },
		{ "obsidian lance", buy = 3000, sell = 500 },
		{ "phoenix shield", sell = 16000 },
		{ "queen's sceptre", sell = 20000 },
		{ "royal helmet", sell = 30000 },
		{ "shadow sceptre", sell = 10000 },
		{ "spike sword", buy = 8000, sell = 1000 },
		{ "thaian sword", sell = 16000 },
		{ "war hammer", buy = 10000, sell = 1200 },
	},
	messages = {
		farewell = "Bye now, Neutrala |PLAYERNAME|. Visit old Bob again one day!",
		walkaway = "Bye then.",
		trade = "At your service, just browse through my wares.",
	},
})

local function greetCallback(npc, creature, message)
	local player = Player(creature)
	local playerId = player:getId()

	--Checks if the player has completed the quest
	if player:getStorageValue(Storage.Quest.U7_4.DjinnWar.MaridFaction.Mission03) ~= 3 then
		if not MsgContains(message, "djanni'hah") and player:getStorageValue(Storage.Quest.U7_4.DjinnWar.Faction.Greeting) < 0 then
			npcHandler:say("Whoa! A human! This is no place for you, |PLAYERNAME|. Go and play somewhere else.", npc, creature)
			endConversationWithDelay(npcHandler, npc, creature)
			return false
		end

		if player:getStorageValue(Storage.Quest.U7_4.DjinnWar.EfreetFaction.Start) == 1 then
			npcHandler:say({
				"Hahahaha! ...",
				"|PLAYERNAME|, that almost sounded like the word of greeting. Humans - cute they are!",
			}, npc, creature)
			endConversationWithDelay(npcHandler, npc, creature)
			return false
		end
	end

	npcHandler:say("<Sighs> Another {customer}! I've only just sat down! What is it, |PLAYERNAME|?", npc, creature)
	npcHandler:setInteraction(npc, creature)

	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "cookie") then
		if player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.Questline) == 31 and player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.CookieDelivery.Djinn) ~= 1 then
			npcHandler:say("You brought cookies! How nice of you! Can I have one?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if not player:removeItem(130, 1) then
				npcHandler:say("You have no cookie that I'd like.", npc, creature)
				npcHandler:setTopic(playerId, 0)
				return true
			end

			player:setStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.CookieDelivery.Djinn, 1)
			if fool.cookies(player:own()) == fool.VICTIMS then
				player:addAchievement("Allow Cookies?")
			end

			npc:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
			npcHandler:say("You see, good deeds like this will ... YOU ... YOU SPAWN OF EVIL! I WILL MAKE SURE THE MASTER LEARNS ABOUT THIS!", npc, creature)
			npcHandler:removeInteraction(npc, creature)
			npcHandler:resetNpc(npc, creature)
		end
	elseif MsgContains(message, "no") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("I see.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

local function onTradeRequest(npc, creature)
	local player = Player(creature)
	local playerId = player:getId()

	if player:getStorageValue(Storage.Quest.U7_4.DjinnWar.MaridFaction.Mission03) ~= 3 then
		npcHandler:say("I'm sorry, human. But you need Gabel's permission to trade with me.", npc, creature)
		return false
	end

	return true
end

npcHandler:setCallback(CALLBACK_ON_TRADE_REQUEST, onTradeRequest)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:answers({
	-- Greeting
	{ "djanni'hah", run = greetCallback },
})
