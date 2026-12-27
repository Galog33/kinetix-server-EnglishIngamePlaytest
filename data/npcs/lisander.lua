local BloodBrothers = Storage.Quest.U8_4.BloodBrothers

local npcHandler = npc("Lisander", {
	job = "trader",
	outfit = { look = 146, head = 94, body = 100, legs = 117, feet = 115 },
	messages = {
		greet = "I'd rather be left in {peace}. Keep it short.",
	},
	answers = {
		{
			"alori mort",
			text = "Hold your tongue.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U8_4.BloodBrothers.Mission03) == 1
			end,
		},
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()
	if message == "cookie" then
		if player:getStorageValue(Storage.Quest.U8_4.BloodBrothers.Mission02) == 1 and player:getItemCount(8199) > 0 and player:getStorageValue(Storage.Quest.U8_4.BloodBrothers.Cookies.Lisander) < 0 then
			npcHandler:say("A cookie? Sure, is it for free?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		else
			npcHandler:say("Whatever you have there, I think I don't want it.", npc, creature)
		end
	elseif message == "yes" then
		if npcHandler:getTopic(playerId) == 1 and player:removeItem(8199, 1) then -- garlic cookie
			npcHandler:say("Errrkss - coughcough - what the - heck did you put in there? Get out of my sight!", npc, creature)
			player:setStorageValue(Storage.Quest.U8_4.BloodBrothers.Cookies.Lisander, 1)
			npcHandler:setTopic(playerId, 0)
		end
	end
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
