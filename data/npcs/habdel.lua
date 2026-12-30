local npcHandler = npc("Habdel", {
	outfit = { look = 146, head = 95, body = 1, feet = 58, addons = 1 },
	still = true,
	shop = {
		{ "axe", buy = 20, sell = 7 },
		{ "battle axe", buy = 235, sell = 80 },
		{ "battle hammer", buy = 350, sell = 120 },
		{ "bone club", sell = 5 },
		{ "bone sword", buy = 75, sell = 20 },
		{ "carlin sword", buy = 473, sell = 118 },
		{ "club", buy = 5, sell = 1 },
		{ "crowbar", buy = 260, sell = 50 },
		{ "dagger", buy = 5, sell = 2 },
		{ "double axe", sell = 260 },
		{ "durable exercise axe", buy = 1562500, count = 1800 },
		{ "durable exercise bow", buy = 1562500, count = 1800 },
		{ "durable exercise club", buy = 1562500, count = 1800 },
		{ "durable exercise shield", buy = 1562500, count = 1800 },
		{ "durable exercise sword", buy = 1562500, count = 1800 },
		{ "durable exercise wraps", buy = 1562500, count = 1800 },
		{ "exercise axe", buy = 434028, count = 500 },
		{ "exercise bow", buy = 434028, count = 500 },
		{ "exercise club", buy = 434028, count = 500 },
		{ "exercise shield", buy = 434028, count = 500 },
		{ "exercise sword", buy = 434028, count = 500 },
		{ "exercise wraps", buy = 434028, count = 500 },
		{ "fire sword", sell = 1000 },
		{ "halberd", sell = 400 },
		{ "hand axe", buy = 8, sell = 4 },
		{ "hatchet", sell = 25 },
		{ "katana", sell = 35 },
		{ "lasting exercise axe", buy = 12500000, count = 14400 },
		{ "lasting exercise bow", buy = 12500000, count = 14400 },
		{ "lasting exercise club", buy = 12500000, count = 14400 },
		{ "lasting exercise shield", buy = 12500000, count = 14400 },
		{ "lasting exercise sword", buy = 12500000, count = 14400 },
		{ "lasting exercise wraps", buy = 12500000, count = 14400 },
		{ "longsword", buy = 160, sell = 51 },
		{ "mace", buy = 90, sell = 30 },
		{ "morning star", buy = 430, sell = 100 },
		{ "nunchaku", buy = 405, sell = 135 },
		{ "orcish axe", sell = 350 },
		{ "pair of monk fists", buy = 270, sell = 90 },
		{ "rapier", buy = 15, sell = 5 },
		{ "sabre", buy = 35, sell = 12 },
		{ "sai", buy = 540, sell = 180 },
		{ "short sword", buy = 26, sell = 10 },
		{ "sickle", buy = 7, sell = 3 },
		{ "small axe", sell = 5 },
		{ "spike sword", buy = 8000, sell = 240 },
		{ "studded club", sell = 10 },
		{ "swampling club", sell = 40 },
		{ "sword", buy = 85, sell = 25 },
		{ "throwing knife", buy = 25, sell = 2 },
		{ "throwing star", buy = 42 },
		{ "two handed sword", buy = 950, sell = 450 },
		{ "war hammer", buy = 10000, sell = 470 },
	},
	messages = {
		greet = "Welcome |PLAYERNAME|! See the fine {weapons} I sell.",
		farewell = "Good bye. Come back soon.",
		walkaway = "Good bye. Come back soon.",
	},
	answers = {
		{ "weapons", text = "I sell the finest weapons in town. If you'd like to see my offers, ask me for a {trade}." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if player:getSex() == PLAYERSEX_MALE and MsgContains(message, "outfit") and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.TheOrcPowder) >= 34 and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine) >= 44 then
		if player:getStorageValue(Storage.Quest.U7_8.OrientalOutfits.FirstOrientalAddon) < 1 then
			npcHandler:say("My scimitar? Yes, that is a true masterpiece. Of course I could make one for you, but I have a small request. Would you fulfil a task for me?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif player:getSex() == PLAYERSEX_MALE and MsgContains(message, "comb") then
		if player:getStorageValue(Storage.Quest.U7_8.OrientalOutfits.FirstOrientalAddon) == 1 then
			npcHandler:say("Have you brought a mermaid's comb for Ishina?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say({
				"Listen, um... I know that Ishina has been wanting a comb for a long time... not just any comb, but a mermaid's comb. She said it prevents split ends... or something. ...",
				"Do you think you could get one for me so I can give it to her? I really would appreciate it.",
			}, npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif npcHandler:getTopic(playerId) == 2 then
			if player:getStorageValue(Storage.OutfitQuest.DefaultStart) ~= 1 then
				player:setStorageValue(Storage.OutfitQuest.DefaultStart, 1)
			end
			player:setStorageValue(Storage.Quest.U7_8.OrientalOutfits.FirstOrientalAddon, 1)
			player:setStorageValue(Storage.Quest.U7_8.OrientalOutfits.OrientalDoor, 1)
			npcHandler:say("Brilliant! I will wait for you to return with a mermaid's comb then.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 3 then
			if not player:removeItem(5945, 1) then
				npcHandler:say("No... that's not it.", npc, creature)
				npcHandler:setTopic(playerId, 0)
				return true
			end
			player:setStorageValue(Storage.Quest.U7_8.OrientalOutfits.FirstOrientalAddon, 2)
			player:addOutfitAddon(146, 1) --male addon
			player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
			npcHandler:say("Yeah! That's it! I can't wait to give it to her! Oh - but first, I'll fulfil my promise: Here is your scimitar! Thanks again!", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) ~= 0 then
		npcHandler:say("Ah well. Doesn't matter.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
