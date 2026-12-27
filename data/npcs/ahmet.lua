local ThreatenedDreams = Storage.Quest.U11_40.ThreatenedDreams

local npcHandler = npc("Ahmet", {
	outfit = { look = 130, head = 57, body = 116, legs = 97, feet = 114 },
	shop = {
		{ "basket", buy = 6 },
		{ "bottle", buy = 3 },
		{ "bucket", buy = 4 },
		{ "candelabrum", id = 2912, buy = 8 },
		{ "candlestick", buy = 2 },
		{ "closed trap", buy = 280, sell = 75 },
		{ "crowbar", buy = 260, sell = 50 },
		{ "crusher", buy = 500 },
		{ "cup", buy = 2 },
		{ "deed of ownership", buy = 1000 },
		{ "document", id = 2818, buy = 12 },
		{ "fishing rod", buy = 40, sell = 40 },
		{ "golden backpack", buy = 10 },
		{ "golden bag", buy = 4 },
		{ "hand auger", buy = 25 },
		{ "machete", buy = 6, sell = 6 },
		{ "net", id = 31489, buy = 50 },
		{ "parchment", id = 2817, buy = 8 },
		{ "pick", buy = 50, sell = 15 },
		{ "plate", buy = 6 },
		{ "present", id = 2856, buy = 10 },
		{ "rope", buy = 50, sell = 15 },
		{ "scroll", id = 2815, buy = 5 },
		{ "scythe", buy = 50, sell = 10 },
		{ "shovel", buy = 10, sell = 8 },
		{ "torch", buy = 2 },
		{ "vial of oil", id = 2874, buy = 20, count = 7 },
		{ "vial of water", id = 2874, buy = 40, count = 1 },
		{ "watch", buy = 20, sell = 6 },
		{ "waterskin of water", id = 2901, buy = 40, count = 1 },
		{ "wooden hammer", sell = 15 },
		{ "worm", buy = 1 },
	},
	messages = {
		greet = "Be mourned pilgrim in flesh. I'm selling general goods. Just ask me for a {trade}.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "documents") then
		if player:getStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.Mission04) == 2 then
			player:setStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.Mission04, 3)
			npcHandler:say({
				"You need some forged documents? But I will only forge something for a friend. ...",
				"The nomads at the northern oasis killed someone dear to me. Go and kill at least one of them, then we talk about your document.",
			}, npc, creature)
		elseif player:getStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.RewardOasis) == 1 then
			npcHandler:say("The slayer of my enemies is my friend! For a mere 1000 gold I will create the documents you need. Are you interested?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "mission") or MsgContains(message, "quest") then
		if player:getStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.StealFromThieves) < 1 then
			npcHandler:say({
				"What are you talking about?? I was robbed!!!! Someone catch those filthy thieves!!!!! GUARDS! ...",
				"<nothing happens>....<SIGH> Like usual, they hide at the slightest sign of trouble! YOU! Want to earn some quick money?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif player:getStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.StealFromThieves) == 1 or player:getStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.StealFromThieves) == 2 then
			npcHandler:say("Did you find my stuff?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		end
	elseif MsgContains(message, "book") then
		npcHandler:say("I see: You want me to add an additional story to this book. A legend about how it brings ill luck to kill a white deer. I could do that, yes. It costs 5000 gold, however. Are you still interested?", npc, creature)
		npcHandler:setTopic(playerId, 5)
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if player:removeMoneyBank(1000) then
				player:addItem(7866, 1)
				player:setStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.Mission04, 5)
				npcHandler:say("And here they are! Now forget where you got them from.", npc, creature)
			else
				npcHandler:say("You don't have enough money.", npc, creature)
			end
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 2 then
			npcHandler:say({
				"Of course you do! Go hunt down the thieves and bring back the stuff they have stolen from me. ...",
				" I saw them running out of town and then to the north. Maybe they hide at the oasis.",
			}, npc, creature)
			npcHandler:setTopic(playerId, 0)
			player:setStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.StealFromThieves, 1)
		elseif npcHandler:getTopic(playerId) == 3 then
			if player:removeItem(235, 1) then
				npcHandler:say("GREAT! If you ever need a job as my personal security guard, let me know. Here is the reward I promised you.", npc, creature)
				player:setStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.StealFromThieves, 3)
				player:addItem(3031, 100)
				player:addItem(3725, 100)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("Come back when you find my stuff.", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		elseif npcHandler:getTopic(playerId) == 5 then
			if player:getStorageValue(ThreatenedDreams.Mission01[1]) == 1 and player:getStorageValue(ThreatenedDreams.Mission01.PoacherChest) == 1 then
				if player:getItemCount(25235) >= 1 and player:getMoney() >= 5000 then
					player:removeMoney(5000)
					npcHandler:say({
						"Well then. Here, take the book, I added the story. Oh, just a piece of advice: Not to inflame prejudice but poachers are of rather simple disposition. I doubt they are ardent readers. ...",
						"So if you want to make sure they read this anytime soon, perhaps don't hide the book in a shelf or chest. Make sure to place it somewhere where they will find it easily, like very obviously on a table or something.",
					}, npc, creature)
					player:setStorageValue(ThreatenedDreams.Mission01[1], 2)
					npcHandler:setTopic(playerId, 0)
				else
					npcHandler:say("You need 5000 gps and book with ancient legends.", npc, creature)
				end
			else
				npcHandler:say("You are not in this mission.", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
