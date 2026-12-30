local errands = include("quests/errands")

local npcHandler = npc("Sam", {
	outfit = { look = 131, head = 38, body = 113, legs = 67, feet = 95 },
	says = { "Hello there, adventurer! Need a deal in weapons or armor? I'm your man!" },
	shop = {
		{ "axe", buy = 20, sell = 7 },
		{ "battle axe", buy = 235, sell = 80 },
		{ "battle hammer", buy = 350, sell = 120 },
		{ "battle shield", sell = 95 },
		{ "bone club", sell = 5 },
		{ "bone sword", buy = 75, sell = 20 },
		{ "brass armor", buy = 450, sell = 150 },
		{ "brass helmet", buy = 120, sell = 30 },
		{ "brass legs", buy = 195, sell = 49 },
		{ "brass shield", buy = 65, sell = 25 },
		{ "carlin sword", buy = 473, sell = 118 },
		{ "chain armor", buy = 200, sell = 70 },
		{ "chain helmet", buy = 52, sell = 17 },
		{ "chain legs", buy = 80, sell = 25 },
		{ "club", buy = 5, sell = 1 },
		{ "coat", buy = 8, sell = 1 },
		{ "copper shield", sell = 50 },
		{ "crowbar", buy = 260, sell = 50 },
		{ "dagger", buy = 5, sell = 2 },
		{ "double axe", sell = 260 },
		{ "doublet", buy = 16, sell = 3 },
		{ "durable exercise axe", buy = 1562500, count = 1800 },
		{ "durable exercise bow", buy = 1562500, count = 1800 },
		{ "durable exercise club", buy = 1562500, count = 1800 },
		{ "durable exercise shield", buy = 1562500, count = 1800 },
		{ "durable exercise sword", buy = 1562500, count = 1800 },
		{ "durable exercise wraps", buy = 1562500, count = 1800 },
		{ "dwarven shield", buy = 500, sell = 100 },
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
		{ "iron helmet", buy = 390, sell = 150 },
		{ "jacket", buy = 12, sell = 1 },
		{ "katana", sell = 35 },
		{ "lasting exercise axe", buy = 12500000, count = 14400 },
		{ "lasting exercise bow", buy = 12500000, count = 14400 },
		{ "lasting exercise club", buy = 12500000, count = 14400 },
		{ "lasting exercise shield", buy = 12500000, count = 14400 },
		{ "lasting exercise sword", buy = 12500000, count = 14400 },
		{ "lasting exercise wraps", buy = 12500000, count = 14400 },
		{ "leather armor", buy = 35, sell = 12 },
		{ "leather boots", buy = 10, sell = 2 },
		{ "leather helmet", buy = 12, sell = 4 },
		{ "leather legs", buy = 10, sell = 9 },
		{ "legion helmet", sell = 22 },
		{ "longsword", buy = 160, sell = 51 },
		{ "mace", buy = 90, sell = 30 },
		{ "morning star", buy = 430, sell = 100 },
		{ "nunchaku", buy = 405, sell = 135 },
		{ "orcish axe", sell = 350 },
		{ "pair of monk fists", buy = 270, sell = 90 },
		{ "plate armor", buy = 1200, sell = 400 },
		{ "plate legs", sell = 115 },
		{ "plate shield", buy = 125, sell = 45 },
		{ "rapier", buy = 15, sell = 5 },
		{ "sabre", buy = 35, sell = 12 },
		{ "sai", buy = 540, sell = 180 },
		{ "scale armor", buy = 260, sell = 75 },
		{ "short sword", buy = 26, sell = 10 },
		{ "sickle", buy = 7, sell = 3 },
		{ "small axe", sell = 5 },
		{ "soldier helmet", buy = 110, sell = 16 },
		{ "spike sword", buy = 8000, sell = 240 },
		{ "steel helmet", buy = 580, sell = 293 },
		{ "steel shield", buy = 240, sell = 80 },
		{ "studded armor", buy = 90, sell = 25 },
		{ "studded club", sell = 10 },
		{ "studded helmet", buy = 63, sell = 20 },
		{ "studded legs", buy = 50, sell = 15 },
		{ "studded shield", buy = 50, sell = 16 },
		{ "swampling club", sell = 40 },
		{ "sword", buy = 85, sell = 25 },
		{ "throwing knife", buy = 25, sell = 2 },
		{ "two handed sword", buy = 950, sell = 450 },
		{ "viking helmet", buy = 265, sell = 66 },
		{ "viking shield", buy = 260, sell = 85 },
		{ "war hammer", buy = 10000, sell = 470 },
		{ "wooden shield", buy = 15, sell = 5 },
	},
	messages = {
		greet = "Welcome to my shop, adventurer |PLAYERNAME|! I {trade} with weapons and armor.",
		farewell = "Good bye and come again, |PLAYERNAME|.",
		walkaway = "Good bye and come again.",
	},
	answers = {
		-- He buys it only from who asks. ASSUMED(15.40): his words.
		{
			"magic plate armor",
			text = "Do you want to sell a magic plate armor for 6400 gold?",
			answers = errands.deal({
				takes = { { 3366, 1 } }, gives = { { 3035, 64 } },
				thanks = "Here is your money.",
				missing = "Sorry, you do not have one.", refuses = "Maybe next time.",
			}),
		},
		{ "job", text = "I am the blacksmith. If you need weapons or armor - just ask me." },
		-- Dialogue keywords the NPC answers on the official server
		{ "excalibug", text = "It is rumoured to be a weapon beyond mortal craftsmanship." },
		{ "ferumbras", text = "A threat for mankind! Buy weapons to be ready to face him." },
		{ "tibianus", text = "The king supports Tibia's economy a lot." },
		{ "eclesius", text = "Yes, I know that guy. He's a good customer at Frodo's. We don't really chat though." },
		{ "quentin", text = "He is a monk of some kind!" },
		{ "dungeon", text = "Below our city are the sewers and I heard about a passage to the deeper dungeons." },
		{ "monster", text = "Yeah, these awful beasts. They live in the forests near the city and in the sewers and dungeons." },
		{ "general", text = "A warrior who is a joy for Banor." },
		{ "harkath", text = "A warrior who is a joy for Banor." },
		{ "passage", text = "Don't ask me. I have never been there." },
		{ "sandals", text = "Sandals? I don't sell those. I only wear some myself, they're in the chest beside my bed. But they're not for sale, of course!" },
		{ "muriel", text = "Sorcerers seldom need my skills." },
		{ "baxter", text = "A fine warrior." },
		{ "gregor", text = "His guild relies heavily on my wares." },
		{ "donald", text = "The McRonalds are the local farmers, aren't they?" },
		{ "marvik", text = "I never visited his ... cave or whatever it's called." },
		{ "oswald", text = "Oswald isn't one of the most liked people in this city." },
		{ "frodo", text = "I don't like crowded places like his bar." },
		{ "lugri", text = "I just know some rumours that he is a follower of evil." },
		{ "elane", text = "Oh, I hardly know her." },
		{ "sewer", text = "Below our city are the sewers and I heard about a passage to the deeper dungeons." },
		{ "lynda", text = "Uhm! <blushes>" },
		{ "name", text = "My name is Samuel, but you can call me Sam." },
		{ "king", text = "The king supports Tibia's economy a lot." },
		{ "bozo", text = "He is funny now and then." },
		{ "gorn", text = "He can tell a tale or two about his adventures with baxter in their younger days." },
		{ "army", text = "I supply the army with weapons and armor." },
		{ "news", text = "I know nothing of interest." },
		{ "sam", text = "I was named after my grandfather." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "adorn") or MsgContains(message, "outfit") or MsgContains(message, "addon") then
		local addonProgress = player:getStorageValue(Storage.Quest.U7_8.KnightOutfits.AddonHelmet)
		if addonProgress == 5 then
			player:setStorageValue(Storage.Quest.U7_8.KnightOutfits.MissionHelmet, 6)
			player:setStorageValue(Storage.Quest.U7_8.KnightOutfits.AddonHelmet, 6)
			player:setStorageValue(Storage.Quest.U7_8.KnightOutfits.AddonHelmetTimer, os.time() + 7200) -- 2 hours
			npcHandler:say("Oh, Gregor sent you? I see. It will be my pleasure to adorn your helmet. Please give me some time to finish it.", npc, creature)
		elseif addonProgress == 6 then
			if player:getStorageValue(Storage.Quest.U7_8.KnightOutfits.AddonHelmetTimer) < os.time() then
				player:setStorageValue(Storage.Quest.U7_8.KnightOutfits.MissionHelmet, 0)
				player:setStorageValue(Storage.Quest.U7_8.KnightOutfits.AddonHelmet, 7)
				player:setStorageValue(Storage.OutfitQuest.Ref, math.min(0, player:getStorageValue(Storage.OutfitQuest.Ref) - 1))
				player:addOutfitAddon(131, 2)
				player:addOutfitAddon(139, 2)
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
				npcHandler:say("Just in time, |PLAYERNAME|. Your helmet is finished, I hope you like it.", npc, creature)
			else
				npcHandler:say("Please have some patience, |PLAYERNAME|. Forging is hard work!", npc, creature)
			end
		elseif addonProgress == 7 then
			npcHandler:say("I think it's one of my masterpieces.", npc, creature)
		else
			npcHandler:say("Sorry, but without the permission of Gregor I cannot help you with this matter.", npc, creature)
		end
	elseif MsgContains(message, "old backpack") or MsgContains(message, "backpack") then
		if player:getStorageValue(Storage.Quest.U7_5.SamsOldBackpack.SamsOldBackpackNpc) < 1 then
			npcHandler:say("What? Are you telling me you found my old adventurer's backpack that I lost years ago??", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "2000 steel shields") then
		if player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.Questline) ~= 29 or player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.Contract) == 2 then
			npcHandler:say("My offers are weapons, armors, helmets, legs, and shields. If you'd like to see my offers, ask me for a {trade}.", npc, creature)
			return true
		end

		npcHandler:say("What? You want to buy 2000 steel shields??", npc, creature)
		npcHandler:setTopic(playerId, 2)
	elseif MsgContains(message, "contract") then
		if player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.Contract) == 0 then
			npcHandler:say("Have you signed the contract?", npc, creature)
			npcHandler:setTopic(playerId, 4)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if player:removeItem(3244, 1) then
				npcHandler:say({
					"Thank you very much! This brings back good old memories! Please, as a reward, travel to Kazordoon and ask my old friend Kroox to provide you a special dwarven armor. ...",
					"I will mail him about you immediately. Just tell him, his old buddy Sam is sending you.",
				}, npc, creature)
				player:setStorageValue(Storage.Quest.U7_5.SamsOldBackpack.SamsOldBackpackNpc, 1)
				player:addAchievement("Backpack Tourist")
			else
				npcHandler:say("You don't have it...", npc, creature)
			end
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("I can't believe it. Finally I will be rich! I could move to Edron and enjoy my retirement! But ... wait a minute! I will not start working without a contract! Are you willing to sign one?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		elseif npcHandler:getTopic(playerId) == 3 then
			player:addItem(129, 1)
			npcHandler:say("Fine! Here is the contract. Please sign it. Talk to me about it again when you're done.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 4 then
			if not player:removeItem(128, 1) then
				npcHandler:say("You don't have a signed contract.", npc, creature)
				npcHandler:setTopic(playerId, 0)
				return true
			end

			player:setStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.Contract, 1)
			npcHandler:say("Excellent! I will start working right away! Now that I am going to be rich, I will take the opportunity to tell some people what I REALLY think about them!", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "no") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("Then no.", npc, creature)
		elseif table.contains({ 2, 3, 4 }, npcHandler:getTopic(playerId)) then
			npcHandler:say("This deal sounded too good to be true anyway.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
