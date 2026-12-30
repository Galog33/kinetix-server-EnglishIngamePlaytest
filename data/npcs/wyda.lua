local fool = include("quests/fool")
local mini_changes = include("mini_changes")
local REWARDS, TEDDIES = 390, 14 -- what players counted
local condition = Condition(CONDITION_FIRE)
condition:setParameter(CONDITION_PARAM_DELAYED, 1)
condition:addDamage(60, 2000, -10)

local npcHandler = npc("Wyda", {
	job = "trader",
	outfit = { look = 54, body = 119, legs = 119, feet = 126 },
	messages = {
		greet = "What? A mundane talking to me? Amusing.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "cookie") then
		if player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.Questline) == 31 and player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.CookieDelivery.Wyda) ~= 1 then
			npcHandler:say("You brought me a cookie?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "mission") or MsgContains(message, "quest") then
		if mini_changes.now("bored") then
			npcHandler:say("To be honest, I'm drowning in blood herbs by now.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return true
		end
		npcHandler:say({
			"A quest? Well, if you're so keen on doing me a favour... Why don't you try to find a {blood herb}?",
			"To be honest, I'm drowning in blood herbs by now.",
		}, npc, creature)
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "bloodherb") or MsgContains(message, "blood herb") then
		if mini_changes.now("bored") or player:getStorageValue(Storage.BloodHerbQuest) == 1 then
			npcHandler:say("Arrr... here we go again.... do you have a #$*§# blood herb for me?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		else
			npcHandler:say({
				"The blood herb is very rare. This plant would be very useful for me, but I don't know any accessible places to find it.",
				"To be honest, I'm drowning in blood herbs by now. But if it helps you, well yes.. I guess I could use another blood herb...",
			}, npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if not player:removeItem(130, 1) then
				npcHandler:say("You have no cookie that I'd like.", npc, creature)
				npcHandler:setTopic(playerId, 0)
				return true
			end

			player:setStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.CookieDelivery.Wyda, 1)
			player:addCondition(condition)
			if fool.cookies(player:own()) == fool.VICTIMS then
				player:addAchievement("Allow Cookies?")
			end

			npc:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
			npcHandler:say("Well, it's a welcome change from all that gingerbread ... AHHH HOW DARE YOU??? FEEL MY WRATH!", npc, creature)
			npcHandler:removeInteraction(npc, creature)
			npcHandler:resetNpc(npc, creature)
		elseif npcHandler:getTopic(playerId) == 2 then
			if player:removeItem(3734, 1) then
				player:setStorageValue(Storage.BloodHerbQuest, 2)
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
				if math.random(REWARDS) > TEDDIES then
					player:addItem(3454, 1) -- witchesbroom
					npcHandler:say("Thank you -SOOO- much! No, I really mean it! Really! Here, let me give you a reward...", npc, creature)
					npcHandler:setTopic(playerId, 0)
				else
					player:addItem(12617, 1) -- torn teddy
					player:addAchievement("Torn Treasures")
					npcHandler:say("Thank you -SOOO- much! No, I really mean it! Really! Ah, you know what, you can have this old thing...", npc, creature)
					npcHandler:setTopic(playerId, 0)
				end
			else
				npcHandler:say("No, you don't have any...", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		end
	elseif MsgContains(message, "no") then
		if npcHandler:getTopic(playerId) == 1 or npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("I see.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setCallback(CALLBACK_GREET, function()
	local bored = mini_changes.now("bored") ~= nil
	npcHandler:setMessage(MESSAGE_GREET, bored and "I'm bored! Bored bored bored! Nothing ever happens here!" or "What? A mundane talking to me? Amusing.")
	npcHandler:setMessage(MESSAGE_FAREWELL, bored and "NO! Don't go! I need someone to entertain me!" or "Good bye, |PLAYERNAME|.")
	return true
end)
