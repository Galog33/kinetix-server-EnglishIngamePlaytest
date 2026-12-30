local npcHandler = npc("Jondrin", {
	job = "trader",
	outfit = { look = 132, head = 78, body = 25, legs = 30, feet = 97 },
	shop = {
		-- The first one is a gift.
		{ "necrometer", buy = 500, needs = { Storage.Quest.U10_50.DarkTrails.Mission10, 1 } }, -- ASSUMED(15.40): only the price is known
	},
	messages = {
		greet = "Hi!",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if MsgContains(message, "necrometer") and player:getStorageValue(Storage.Quest.U10_50.DarkTrails.Mission09) == 1 and player:getStorageValue(Storage.Quest.U10_50.DarkTrails.Mission10) < 1 and player:getStorageValue(Storage.Quest.U10_50.DarkTrails.Mission09) == 1 and player:getStorageValue(Storage.Quest.U10_50.DarkTrails.OramondTaskProbing) == 1 then
		npcHandler:say({
			"A necrometer? Have you any idea how rare and expensive a necrometer is? There is no way I could justify giving a necrometer to an inexperienced adventurer. Hm, although ... if you weren't inexperienced that would be a different matter. ...",
			"Did you do any measuring task for Doubleday lately?",
		}, npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif player:getStorageValue(Storage.Quest.U10_50.DarkTrails.Mission10) >= 1 then
		npcHandler:say("You already got the Necrometer.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:say("Indeed I heard you did a good job out there. <sigh> I guess that means I can hand you one of our necrometers. Handle it with care.", npc, creature)
		player:setStorageValue(Storage.Quest.U10_50.DarkTrails.Mission10, 1)
		player:addItem(21124, 1)
		npcHandler:setTopic(playerId, 0)
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
