local npcHandler = npc("Dermot", {
	job = "banker",
	outfit = { look = 129, head = 57, body = 49, legs = 19, feet = 95 },
	messages = {
		greet = "Hello, traveller |PLAYERNAME|. How can I help you?",
		farewell = "See you again.",
		walkaway = "See you again.",
	},
	answers = {
		{ "job", text = "I am the magistrate of this isle." },
		{ "magistrate", text = "Thats me." },
		{ "name", text = "I am Dermot, the magistrate of this isle." },
		{ "time", text = "Time is not important on Fibula." },
		{ "fibula", text = "You are at Fibula. This isle is not very dangerous. Just the wolves bother outside the village." },
		{ "dungeon", text = "Oh, my god. In the dungeon of Fibula are a lot of monsters. That's why we have sealed it with a solid door." },
		{ "monsters", text = "Oh, my god. In the dungeon of Fibula are a lot of monsters. That's why we have sealed it with a solid door." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "present") then
		if player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission05) == 2 then
			npcHandler:say("You have a present for me?? Realy?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "key") then
		npcHandler:say("Do you want to buy the dungeon key for 2000 gold?", npc, creature)
		npcHandler:setTopic(playerId, 2)
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if player:removeItem(3218, 1) then
				npcHandler:say("Thank you very much!", npc, creature)
				player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission05, 3)
				npcHandler:setTopic(playerId, 0)
			end
		elseif npcHandler:getTopic(playerId) == 2 then
			if player:removeMoneyBank(2000) then
				npcHandler:say("Here it is.", npc, creature)
				local key = player:addItem(2968, 1)
				if key then
					key:setActionId(3940)
				end
			else
				npcHandler:say("You don't have enough money.", npc, creature)
			end
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
