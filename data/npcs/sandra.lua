local npcHandler = npc("Sandra", {
	outfit = { look = 140, head = 115, body = 95, legs = 125, feet = 57, addons = 1 },
	says = {
		"Great spirit potions as well as health and mana potions in different sizes!",
		"If you need alchemical fluids like slime and blood, get them here.",
	},
	shop = {
		{ "empty potion flask", sell = 5 },
		{ "empty potion flask", id = 284, sell = 5 },
		{ "empty potion flask", id = 285, sell = 5 },
		{ "great health potion", buy = 225 },
		{ "great mana potion", buy = 158 },
		{ "superior mana potion", buy = 254 },
		{ "distilled superior mana potion", buy = 381 },
		{ "distilled ultimate mana potion", buy = 732 },
		{ "great spirit potion", buy = 254 },
		{ "health potion", buy = 50 },
		{ "mana potion", buy = 56 },
		{ "strong health potion", buy = 115 },
		{ "strong mana potion", buy = 108 },
		{ "supreme health potion", buy = 650 },
		{ "ultimate health potion", buy = 379 },
		{ "ultimate mana potion", buy = 488 },
		{ "ultimate spirit potion", buy = 488 },
		{ "vial", sell = 5 },
		{ "vial of blood", id = 2874, buy = 15, count = 5 },
		{ "vial of oil", id = 2874, buy = 20, count = 7 },
		{ "vial of slime", id = 2874, buy = 12, count = 6 },
		{ "vial of urine", id = 2874, buy = 10, count = 8 },
		{ "vial of water", id = 2874, buy = 8, count = 1 },
	},
	messages = {
		greet = "Hello |PLAYERNAME|, welcome to the fluid and potion {shop} of Edron.",
		farewell = "Good bye, |PLAYERNAME|, please come back soon.",
		walkaway = "Good bye, |PLAYERNAME|, please come back soon.",
		trade = "Of course, just browse through my wares. By the way, if you'd like to join our bonus system for depositing flasks and vial, you have to tell me about that {deposit}.",
	},
	answers = {
		{ "shop", text = "I sell potions and fluids. If you'd like to see my offers, ask me for a {trade}." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if table.contains({ "vial", "ticket", "bonus", "deposit" }, message) then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonBelt) < 1 then
			npcHandler:say("We have a special offer right now for depositing vials. Are you interested in hearing it?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		elseif player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonBelt) >= 1 then
			npcHandler:say("Would you like to get a lottery ticket instead of the deposit for your vials?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		end
	elseif MsgContains(message, "prize") then
		npcHandler:say("Are you here to claim a prize?", npc, creature)
		npcHandler:setTopic(playerId, 4)
	elseif string.match(message:lower(), "fafnar") then
		if player:getStorageValue(Storage.Quest.U7_8.TheShatteredIsles.RaysMission1) == 1 then
			npcHandler:say("Pssht, not that loud. So they have sent you to get... the stuff?", npc, creature)
			npcHandler:setTopic(playerId, 5)
		end
	elseif MsgContains(message, "your continued existence is payment enough") then
		if npcHandler:getTopic(playerId) == 6 then
			if player:getStorageValue(Storage.Quest.U7_8.TheShatteredIsles.RaysMission1) == 1 then
				npcHandler:say("What?? How dare you?! I am a sorcerer of the most reknown academy on the face of this world. Do you think some lousy pirates could scare me? Get lost! Now! I will have no further dealings with the likes of you!", npc, creature)
				player:setStorageValue(Storage.Quest.U7_8.TheShatteredIsles.RaysMission1, 2)
				npcHandler:setTopic(playerId, 0)
			end
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say({
				"The Edron academy has introduced a bonus system. Each time you deposit 100 vials without claiming the money for it, you will receive a lottery ticket. ...",
				"Some of these lottery tickets will grant you a special potion belt accessory, if you bring the ticket to me. ...",
				"If you join the bonus system now, I will ask you each time you are bringing back 100 or more vials to me whether you claim your deposit or rather want a lottery ticket. ...",
				"Of course, you can leave or join the bonus system at any time by just asking me for the 'bonus'. ...",
				"Would you like to join the bonus system now?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("Great! I've signed you up for our bonus system. From now on, you will have the chance to win the potion belt addon!", npc, creature)
			player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonBelt, 1)
			player:setStorageValue(Storage.OutfitQuest.DefaultStart, 1) --this for default start of Outfit and Addon Quests
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 3 then
			if player:removeItem(283, 100) or player:removeItem(284, 100) or player:removeItem(285, 100) then
				npcHandler:say("Alright, thank you very much! Here is your lottery ticket, good luck. Would you like to deposit more vials that way?", npc, creature)
				player:addItem(5957, 1)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("Sorry, but you don't have 100 empty flasks or vials of the SAME kind and thus don't qualify for the lottery. Would you like to deposit the vials you have as usual and receive 5 gold per vial?", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		elseif npcHandler:getTopic(playerId) == 4 then
			if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonBelt) == 1 and player:removeItem(5958, 1) then
				npcHandler:say("Congratulations! Here, from now on you can wear our lovely potion belt as accessory.", npc, creature)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonBelt, 2)
				player:addOutfitAddon(130, 1) --male mage addon
				player:addOutfitAddon(133, 1) --male summoner addon
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
			else
				npcHandler:say("Sorry, but you don't have your lottery ticket with you.", npc, creature)
			end
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 5 then
			if player:getStorageValue(Storage.Quest.U7_8.TheShatteredIsles.RaysMission1) == 1 then
				npcHandler:say("Finally. You have no idea how difficult it is to keep something secret here. And you brought me all the crystal coins I demanded?", npc, creature)
				npcHandler:setTopic(playerId, 6)
			end
		end
		return true
	end
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
