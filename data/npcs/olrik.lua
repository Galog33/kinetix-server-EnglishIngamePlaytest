local npcHandler = npc("Olrik", {
	job = "banker",
	outfit = { look = 128, head = 115, body = 79, legs = 117, feet = 76 },
	shop = {
		{ "label", buy = 1 },
		{ "letter", buy = 8 },
		{ "letter", id = 3505, buy = 5, needs = { Storage.Quest.U7_24.ThePostmanMissions.Rank, 3 } },
		{ "parcel", id = 3503, buy = 15 },
		{ "parcel", id = 3503, buy = 10, needs = { Storage.Quest.U7_24.ThePostmanMissions.Rank, 3 } },
	},
	messages = {
		greet = "Hello. How may I help you |PLAYERNAME|? Ask me for a {trade} if you want to buy something. I can also explain the {mail} system.",
		farewell = "It was a pleasure to help you, |PLAYERNAME|.",
		trade = "Here. Don't forget that you need to buy a label too if you want to send a parcel. Always write the name of the {receiver} in the first line.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "measurements") then
		if player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07) >= 1 and player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.MeasurementsOlrik) ~= 1 then
			npcHandler:say("My measurements? Listen, lets make that a bit more exciting ... No, no, not what you think! I mean let's gamble. I will roll a dice. If I roll a 6 you win and I'll tell you what you need to know, else I win and get 5 gold. Deal? ", npc, creature)
			npcHandler:setTopic(playerId, 1)
		else
			npcHandler:say("...", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "yes") then
		if player:getMoney() + player:getBankBalance() >= 5 then
			player:removeMoneyBank(5)
			local number = math.random(6)
			if number ~= 6 then
				npcHandler:say("Ok, here we go ... " .. number .. "! You lose! Try again.", npc, creature)
			else
				npcHandler:say("Ok, here we go ... " .. number .. "! You have won! How lucky you are! So listen ...<tells you what you need to know> ", npc, creature)
				player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07, player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07) + 1)
				player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.MeasurementsOlrik, 1)
				npcHandler:setTopic(playerId, 0)
			end
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
