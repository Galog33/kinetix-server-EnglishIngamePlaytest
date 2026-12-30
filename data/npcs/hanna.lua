local npcHandler = npc("Hanna", {
	outfit = { look = 136, head = 96, body = 65, feet = 96, addons = 2 },
	says = { "Gems and jewellery! Best prices in town!" },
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
		{ "giant shimmering pearl", sell = 3000 }, -- green
		{ "giant shimmering pearl", id = 282, sell = 3000 }, -- brown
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
		greet = "Oh, please come in, |PLAYERNAME|. What do you need? Have a look at my wonderful {offers} in gems and jewellery.",
		farewell = "Good bye.",
		walkaway = "Good bye.",
	},
	answers = {
		{ "job", text = "I am a jeweler. Maybe you want to have a look at my wonderful offers." },
		{ "name", text = "I am Hanna." },
		-- Dialogue keywords the NPC answers on the official server
		{ "kingsday", text = "Oh, do you wish to buy a special something for Kingsday? Have a look at my offers in gems and jewellery!" },
		{ "eclesius", text = "I don't know that name." },
		{ "goblets", text = "Ah, our newest import! We have golden goblets, silver goblets and bronze goblets. All of them have space for a hand-written dedication." },
		{ "jeweler", text = "Currently you can purchase wedding rings, golden amulets, and ruby necklaces. We also buy gold ingots." },
		{ "gems", text = "You can buy and sell small diamonds, sapphires, rubies, emeralds and amethysts or sell topazes." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "addon") or MsgContains(message, "outfit") or MsgContains(message, "hat") then
		local addonProgress = player:getStorageValue(Storage.Quest.U7_8.CitizenOutfits.AddonHat)
		if addonProgress < 1 then
			npcHandler:say("Pretty, isn't it? My friend Amber taught me how to make it, but I could help you with one if you like. What do you say?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		elseif addonProgress == 1 then
			npcHandler:say("Oh, you're back already? Did you bring a legion helmet, 100 chicken feathers and 50 honeycombs?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif addonProgress == 2 then
			npcHandler:say("Pretty hat, isn't it?", npc, creature)
		end
		return true
	end

	if npcHandler:getTopic(playerId) == 1 then
		if MsgContains(message, "yes") then
			player:setStorageValue(Storage.Quest.U7_8.CitizenOutfits.AddonHat, 1)
			player:setStorageValue(Storage.Quest.U7_8.CitizenOutfits.MissionHat, 1)
			npcHandler:say("Okay, here we go, listen closely! I need a few things... a basic hat of course, maybe a legion helmet would do. Then about 100 chicken feathers... and 50 honeycombs as glue. That's it, come back to me once you gathered it!", npc, creature)
		else
			npcHandler:say("Aw, I guess you don't like feather hats. No big deal.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 2 then
		if MsgContains(message, "yes") then
			if player:getItemCount(3374) < 1 then
				npcHandler:say("Sorry, but I can't see a legion helmet.", npc, creature)
			elseif player:getItemCount(5890) < 100 then
				npcHandler:say("Sorry, but you don't enough chicken feathers.", npc, creature)
			elseif player:getItemCount(5902) < 50 then
				npcHandler:say("Sorry, but you don't have enough honeycombs.", npc, creature)
			else
				npcHandler:say("Great job! That must have taken a lot of work. Okay, you put it like this... then glue like this... here!", npc, creature)
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
				player:removeItem(3374, 1)
				player:removeItem(5902, 50)
				player:removeItem(5890, 100)
				player:addOutfitAddon(136, 2)
				player:addOutfitAddon(128, 2)
				player:setStorageValue(Storage.Quest.U7_8.CitizenOutfits.MissionHat, 0)
				player:setStorageValue(Storage.Quest.U7_8.CitizenOutfits.AddonHat, 2)
			end
		else
			npcHandler:say("Maybe another time.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
