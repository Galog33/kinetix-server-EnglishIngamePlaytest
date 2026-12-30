local function endConversationWithDelay(npcHandler, npc, creature)
	addEvent(function()
		npcHandler:unGreet(npc, creature)
	end, 1000)
end

local npcHandler = npc("Haroun", {
	outfit = { look = 80 },
	shop = {
		{ "axe ring", buy = 500, sell = 100 },
		{ "bronze amulet", buy = 100, sell = 50, count = 200 },
		{ "club ring", buy = 500, sell = 100 },
		{ "elven amulet", buy = 500, sell = 100, count = 50 },
		{ "garlic necklace", buy = 100, sell = 50 },
		{ "greater garlic necklace", sell = 10000 },
		{ "life crystal", sell = 50 },
		{ "magic light wand", buy = 120, sell = 35 },
		{ "mind stone", sell = 100 },
		{ "orb", sell = 750 },
		{ "power ring", buy = 100, sell = 50 },
		{ "stealth ring", buy = 5000, sell = 200 },
		{ "stone skin amulet", buy = 25000, sell = 500, count = 5 },
		{ "sword ring", buy = 500, sell = 100 },
		{ "wand of cosmic energy", sell = 2000 },
		{ "wand of decay", sell = 1000 },
		{ "wand of defiance", sell = 6500 },
		{ "wand of draconia", sell = 1500 },
		{ "wand of dragonbreath", sell = 200 },
		{ "wand of everblazing", sell = 6000 },
		{ "wand of inferno", sell = 3000 },
		{ "wand of starstorm", sell = 3600 },
		{ "wand of voodoo", sell = 4400 },
		{ "wand of vortex", sell = 100 },
	},
	messages = {
		farewell = "Farewell! May the serene light of the enlightened one rest shine on your travels.",
		walkaway = "Farewell, human.",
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

	npcHandler:say("Be greeted, human |PLAYERNAME|. How can a humble djinn be of service?", npc, creature)
	npcHandler:setInteraction(npc, creature)

	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if table.contains({ "enchanted chicken wing", "boots of haste" }, message) then
		npcHandler:say("Do you want to trade Boots of haste for Enchanted Chicken Wing?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif table.contains({ "warrior sweat", "warrior helmet" }, message) then
		npcHandler:say("Do you want to trade 4 Warrior Helmet for Warrior Sweat?", npc, creature)
		npcHandler:setTopic(playerId, 2)
	elseif table.contains({ "fighting spirit", "royal helmet" }, message) then
		npcHandler:say("Do you want to trade 2 Royal Helmet for Fighting Spirit", npc, creature)
		npcHandler:setTopic(playerId, 3)
	elseif table.contains({ "magic sulphur", "fire sword" }, message) then
		npcHandler:say("Do you want to trade 3 Fire Sword for Magic Sulphur", npc, creature)
		npcHandler:setTopic(playerId, 4)
	elseif table.contains({ "job", "items" }, message) then
		npcHandler:say("I trade Enchanted Chicken Wing for Boots of Haste, Warrior Sweat for 4 Warrior Helmets, Fighting Spirit for 2 Royal Helmet Magic Sulphur for 3 Fire Swords", npc, creature)
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) <= 4 and npcHandler:getTopic(playerId) >= 1 then
		local trade = {
			{ NeedItem = 3079, Ncount = 1, GiveItem = 5891, Gcount = 1 }, -- Enchanted Chicken Wing
			{ NeedItem = 3369, Ncount = 4, GiveItem = 5885, Gcount = 1 }, -- Flask of Warrior's Sweat
			{ NeedItem = 3392, Ncount = 2, GiveItem = 5884, Gcount = 1 }, -- Spirit Container
			{ NeedItem = 3280, Ncount = 3, GiveItem = 5904, Gcount = 1 }, -- Magic Sulphur
		}
		if player:getItemCount(trade[npcHandler:getTopic(playerId)].NeedItem) >= trade[npcHandler:getTopic(playerId)].Ncount then
			player:removeItem(trade[npcHandler:getTopic(playerId)].NeedItem, trade[npcHandler:getTopic(playerId)].Ncount)
			player:addItem(trade[npcHandler:getTopic(playerId)].GiveItem, trade[npcHandler:getTopic(playerId)].Gcount)
			return npcHandler:say("Here you are.", npc, creature)
		else
			npcHandler:say("Sorry but you don't have the item.", npc, creature)
		end
	elseif MsgContains(message, "no") and (npcHandler:getTopic(playerId) >= 1 and npcHandler:getTopic(playerId) <= 5) then
		npcHandler:say("Ok then.", npc, creature)
		npcHandler:setTopic(playerId, 0)
		npcHandler:removeInteraction(npc, creature)
		npcHandler:resetNpc(npc, creature)
	end
	return true
end

local function onTradeRequest(npc, creature)
	local player = Player(creature)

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
