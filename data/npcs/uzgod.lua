local npcHandler = npc("Uzgod", {
	job = "banker",
	outfit = { look = 160, head = 96, body = 60, legs = 97, feet = 116 },
	shop = {
		{ "arrow", buy = 3 },
		{ "axe", buy = 20, sell = 7 },
		{ "battle axe", buy = 235, sell = 80 },
		{ "battle hammer", buy = 350, sell = 120 },
		{ "blue quiver", buy = 400 },
		{ "bolt", buy = 4 },
		{ "bone club", sell = 5 },
		{ "bone sword", buy = 75, sell = 20 },
		{ "bow", buy = 400 },
		{ "carlin sword", buy = 473, sell = 118 },
		{ "club", buy = 5, sell = 1 },
		{ "crossbow", buy = 500 },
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
		{ "quiver", buy = 400 },
		{ "rapier", buy = 15, sell = 5 },
		{ "red quiver", buy = 400 },
		{ "refined bow", buy = 600 },
		{ "sabre", buy = 35, sell = 12 },
		{ "sai", buy = 540, sell = 180 },
		{ "short sword", buy = 26, sell = 10 },
		{ "sickle", buy = 7, sell = 3 },
		{ "small axe", sell = 5 },
		{ "spear", buy = 9, sell = 3 },
		{ "spike sword", buy = 8000, sell = 240 },
		{ "studded club", sell = 10 },
		{ "swampling club", sell = 40 },
		{ "sword", buy = 85, sell = 25 },
		{ "throwing knife", buy = 25, sell = 2 },
		{ "two handed sword", buy = 950, sell = 450 },
		{ "war hammer", buy = 10000, sell = 470 },
	},
	messages = {
		greet = "Hiho |PLAYERNAME|! Wanna weapon, eh?",
		farewell = "Guut bye. Coming back soon.",
		walkaway = "Guut bye. Coming back soon.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "piece of draconian steel") and player:getStorageValue(Storage.Quest.U7_8.ObsidianKnife) < 1 then
		npcHandler:say("You bringing me draconian steel and obsidian lance in exchange for obsidian knife?", npc, creature)
		npcHandler:setTopic(playerId, 15)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 15 then
		if player:getItemCount(5889) >= 1 and player:getItemCount(3313) >= 1 then
			if player:removeItem(5889, 1) and player:removeItem(3313, 1) then
				npcHandler:say("Here you have it.", npc, creature)
				player:addItem(5908, 1)
				player:setStorageValue(Storage.Quest.U7_8.ObsidianKnife, 1)
				npcHandler:setTopic(playerId, 0)
			end
		else
			npcHandler:say("You don't have these items.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end

	if MsgContains(message, "pickaxe") then
		if player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.JoiningTheExplorers) == 1 and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine) == 1 then
			npcHandler:say("True dwarven pickaxes having to be maded by true weaponsmith! You wanting to get pickaxe for explorer society?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "crimson sword") then
		if player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission05) == 1 then
			npcHandler:say("Me don't sell crimson sword.", npc, creature)
			npcHandler:setTopic(playerId, 5)
		end
	elseif MsgContains(message, "forge") then
		if npcHandler:getTopic(playerId) == 5 then
			npcHandler:say("You telling me to forge one?! Especially for you? You making fun of me?", npc, creature)
			npcHandler:setTopic(playerId, 6)
		end
	elseif MsgContains(message, "brooch") then
		if player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.JoiningTheExplorers) == 3 and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine) == 3 then
			npcHandler:say("You got me brooch?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("Me order book quite full is. But telling you what: You getting me something me lost and Uzgod seeing that your pickaxe comes first. Jawoll! You interested?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("Good good. You listening: Me was stolen valuable heirloom. Brooch from my family. Good thing is criminal was caught. Bad thing is, criminal now in dwarven prison of dwacatra is and must have taken brooch with him ...", npc, creature)
			npcHandler:say("To get into dwacatra you having to get several keys. Each key opening way to other key until you get key to dwarven prison ...", npc, creature)
			npcHandler:say("Last key should be in the generals quarter near armory. Only General might have key to enter there too. But me not knowing how to enter Generals private room at barracks. You looking on your own ...", npc, creature)
			npcHandler:say("When got key, then you going down to dwarven prison and getting me that brooch. Tell me that you got brooch when having it.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.JoiningTheExplorers, 2)
			player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.DwacatraDoor, 1)
			player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine, 2)
		elseif npcHandler:getTopic(playerId) == 3 then
			if player:removeItem(4834, 1) then -----
				npcHandler:say("Thanking you for brooch. Me guessing you now want your pickaxe?", npc, creature)
				npcHandler:setTopic(playerId, 4)
			end
		elseif npcHandler:getTopic(playerId) == 4 then
			npcHandler:say("Here you have it.", npc, creature)
			player:addItem(4845, 1) -----
			player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.JoiningTheExplorers, 4)
			player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine, 4)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 9 then
			if player:getMoney() + player:getBankBalance() >= 250 and player:getItemCount(5880) >= 3 then
				if player:removeMoneyBank(250) and player:removeItem(5880, 3) then
					npcHandler:say("Ah, that's how me like me customers. Ok, me do this... <pling pling> ... another fine swing of the hammer here and there... <ploing>... here you have it!", npc, creature)
					player:addItem(7385, 1)
					player:setStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission05, 2)
					npcHandler:setTopic(playerId, 0)
				end
			end
		end
	elseif MsgContains(message, "no") then
		if npcHandler:getTopic(playerId) == 6 then
			npcHandler:say("Well. Thinking about it, me a smith, so why not. 1000 gold for your personal crimson sword. Ok?", npc, creature)
			npcHandler:setTopic(playerId, 7)
		elseif npcHandler:getTopic(playerId) == 7 then
			npcHandler:say("Too expensive?! You think me work is cheap? Well, if you want cheap, I can make cheap. Hrmpf. I make cheap sword for 300 gold. Ok?", npc, creature)
			npcHandler:setTopic(playerId, 8)
		elseif npcHandler:getTopic(playerId) == 8 then
			npcHandler:say("Cheap but good quality? Impossible. Unless... you bring material. Three iron ores, 250 gold. Okay?", npc, creature)
			npcHandler:setTopic(playerId, 9)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
