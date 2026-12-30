local npcHandler = npc("Ishina", {
	outfit = { look = 150, head = 95, body = 9, legs = 87, feet = 95 },
	shop = {
		{ "bounty talisman", buy = 5000 },
		{ "amber with a bug", sell = 41000 },
		{ "amber with a dragonfly", sell = 56000 },
		{ "amber", sell = 20000 },
		{ "ancient coin", sell = 350 },
		{ "black pearl", buy = 560, sell = 280 },
		{ "blue crystal shard", sell = 1500 },
		{ "blue crystal splinter", sell = 400 },
		{ "bronze goblet", buy = 2000 },
		{ "brown crystal splinter", sell = 400 },
		{ "brown giant shimmering pearl", id = 282, sell = 3000 },
		{ "coral brooch", sell = 750 },
		{ "crunor idol", id = 30055, sell = 30000 },
		{ "cyan crystal fragment", sell = 800 },
		{ "dragon figurine", sell = 45000 },
		{ "eldritch crystal", sell = 48000 },
		{ "fiery tear", sell = 1070000 },
		{ "gemmed figurine", sell = 3500 },
		{ "giant amethyst", sell = 60000 },
		{ "giant emerald", sell = 90000 },
		{ "giant ruby", sell = 70000 },
		{ "giant sapphire", sell = 50000 },
		{ "giant topaz", sell = 80000 },
		{ "gold ingot", sell = 5000 },
		{ "gold nugget", sell = 850 },
		{ "golden amulet", buy = 6600 },
		{ "golden goblet", buy = 5000 },
		{ "greater fragment", buy = 2250000, sell = 2500 },
		{ "greater guardian gem", sell = 10000 },
		{ "greater marksman gem", sell = 10000 },
		{ "greater mystic gem", sell = 10000 },
		{ "greater sage gem", sell = 10000 },
		{ "greater spiritualist gem", sell = 10000 },
		{ "green crystal fragment", sell = 800 },
		{ "green crystal shard", sell = 1500 },
		{ "green crystal splinter", sell = 400 },
		{ "green giant shimmering pearl", id = 281, sell = 3000 },
		{ "guardian gem", sell = 5000 },
		{ "lesser fragment", buy = 750000, sell = 500 },
		{ "lesser guardian gem", sell = 2500 },
		{ "lesser marksman gem", sell = 2500 },
		{ "lesser mystic gem", sell = 2500 },
		{ "lesser sage gem", sell = 2500 },
		{ "lesser spiritualist gem", sell = 2500 },
		{ "lion figurine", sell = 10000 },
		{ "marksman gem", sell = 5000 },
		{ "mystic gem", sell = 5000 },
		{ "onyx chip", sell = 500 },
		{ "onyx turmaline", sell = 68000 },
		{ "opal", sell = 500 },
		{ "ornate locket", sell = 18000 },
		{ "piece of corrupted moonstone", sell = 15000 },
		{ "prismatic quartz", sell = 450 },
		{ "rainbow quartz", sell = 500 },
		{ "red crystal fragment", sell = 800 },
		{ "royal almandine", sell = 460000 },
		{ "ruby necklace", buy = 3560 },
		{ "sage gem", sell = 5000 },
		{ "silver goblet", buy = 3000 },
		{ "skull coin", sell = 12000 },
		{ "small amethyst", buy = 400, sell = 200 },
		{ "small diamond", buy = 600, sell = 300 },
		{ "small emerald", buy = 500, sell = 250 },
		{ "small enchanted amethyst", sell = 200 },
		{ "small enchanted emerald", sell = 250 },
		{ "small enchanted ruby", sell = 250 },
		{ "small enchanted sapphire", sell = 250 },
		{ "small ruby", buy = 500, sell = 250 },
		{ "small sapphire", buy = 500, sell = 250 },
		{ "small topaz", sell = 200 },
		{ "spiritualist gem", sell = 5000 },
		{ "tiger eye", sell = 350 },
		{ "unicorn figurine", sell = 50000 },
		{ "violet crystal shard", sell = 1500 },
		{ "watermelon tourmaline", id = 33779, sell = 30000 },
		{ "watermelon tourmaline", id = 33780, sell = 230000 },
		{ "wedding ring", buy = 990, sell = 100 },
		{ "white pearl", buy = 320, sell = 160 },
		{ "white silk flower", sell = 9000 },
	},
	messages = {
		greet = "Be greeted, |PLAYERNAME|. Which of my fine gems do you {need}?",
		farewell = "Daraman's blessings and good bye.",
		walkaway = "Daraman's blessings and good bye.",
	},
	answers = {
		{ "need", text = "I am a jeweller. Maybe you want to have a look at my wonderful {offers}." },
		{ "offers", text = "Well, I sell gems and {goblets}. If you'd like to see my offers, ask me for a {trade}." },
		{ "goblets", text = "Ah, our newest import! We have golden goblets, silver goblets and bronze goblets. All of them have space for a hand-written dedication." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if player:getSex() == PLAYERSEX_FEMALE and MsgContains(message, "outfit") and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.TheOrcPowder) >= 34 and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine) >= 44 then
		if player:getStorageValue(Storage.Quest.U7_8.OrientalOutfits.FirstOrientalAddon) < 1 then
			npcHandler:say("My jewelled belt? Of course I could make one for you, but I have a small request. Would you fulfil a task for me?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif player:getSex() == PLAYERSEX_FEMALE and MsgContains(message, "comb") then
		if player:getStorageValue(Storage.Quest.U7_8.OrientalOutfits.FirstOrientalAddon) == 1 then
			npcHandler:say("Have you brought me a mermaid's comb?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say({
				"Listen, um... I have been wanting a comb for a long time... not just any comb, but a mermaid's comb. Having a mermaid's comb means never having split ends again! ...",
				"You know what that means to a girl! Could you please bring me such a comb? I really would appreciate it.",
			}, npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif npcHandler:getTopic(playerId) == 2 then
			if player:getStorageValue(Storage.OutfitQuest.DefaultStart) ~= 1 then
				player:setStorageValue(Storage.OutfitQuest.DefaultStart, 1)
			end
			player:setStorageValue(Storage.Quest.U7_8.OrientalOutfits.FirstOrientalAddon, 1)
			player:setStorageValue(Storage.Quest.U7_8.OrientalOutfits.OrientalDoor, 1)
			npcHandler:say("Yay! I will wait for you to return with a mermaid's comb then.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 3 then
			if not player:removeItem(5945, 1) then
				npcHandler:say("No... that's not it.", npc, creature)
				npcHandler:setTopic(playerId, 0)
				return true
			end

			player:setStorageValue(Storage.Quest.U7_8.OrientalOutfits.FirstOrientalAddon, 2)
			player:addOutfitAddon(150, 1) -- female addon
			player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
			npcHandler:say("Yeah! That's it! I can't wait to comb my hair! Oh - but first, I'll fulfil my promise: Here is your jewelled belt! Thanks again!", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) ~= 0 then
		npcHandler:say("Oh... okay.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
