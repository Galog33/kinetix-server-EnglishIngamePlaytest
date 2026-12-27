local npcHandler = npc("Jessica", {
	job = "banker",
	outfit = { look = 140, head = 114, body = 16, legs = 18, feet = 33, addons = 1 },
	says = { "Don't forget to deposit your money here in the Global Bank before you head out for adventure." },
	shop = {
		{ "bounty talisman", buy = 5000 },
		{ "amber with a bug", sell = 41000 },
		{ "amber with a dragonfly", sell = 56000 },
		{ "amber", sell = 20000 },
		{ "ancient coin", sell = 350 },
		{ "bar of gold", sell = 10000 },
		{ "black pearl", buy = 560, sell = 280 },
		{ "blue crystal shard", sell = 1500 },
		{ "blue crystal splinter", sell = 400 },
		{ "bronze goblet", buy = 2000 },
		{ "brown crystal splinter", sell = 400 },
		{ "brown giant shimmering pearl", id = 282, sell = 3000 },
		{ "coral brooch", sell = 750 },
		{ "crunor idol", id = 30055, sell = 30000 },
		{ "cyan crystal fragment", sell = 800 },
		{ "diamond", sell = 15000 },
		{ "dragon figurine", sell = 45000 },
		{ "gemmed figurine", sell = 3500 },
		{ "giant amethyst", sell = 60000 },
		{ "giant emerald", sell = 90000 },
		{ "giant ruby", sell = 70000 },
		{ "giant sapphire", sell = 50000 },
		{ "giant topaz", sell = 80000 },
		{ "gold ingot", sell = 5000 },
		{ "gold nugget", sell = 850 },
		{ "golden amulet", buy = 6600 },
		{ "golden figurine", sell = 3000 },
		{ "golden goblet", buy = 5000 },
		{ "greater guardian gem", sell = 10000 },
		{ "greater marksman gem", sell = 10000 },
		{ "greater mystic gem", sell = 10000 },
		{ "greater sage gem", sell = 10000 },
		{ "green crystal fragment", sell = 800 },
		{ "green crystal shard", sell = 1500 },
		{ "green crystal splinter", sell = 400 },
		{ "green giant shimmering pearl", id = 281, sell = 3000 },
		{ "guardian gem", sell = 5000 },
		{ "hexagonal ruby", sell = 30000 },
		{ "lesser guardian gem", sell = 1000 },
		{ "lesser marksman gem", sell = 1000 },
		{ "lesser mystic gem", sell = 1000 },
		{ "lesser sage gem", sell = 1000 },
		{ "lion figurine", sell = 10000 },
		{ "marksman gem", sell = 5000 },
		{ "moonstone", sell = 13000 },
		{ "mystic gem", sell = 5000 },
		{ "onyx chip", sell = 500 },
		{ "opal", sell = 500 },
		{ "ornate locket", sell = 18000 },
		{ "prismatic quartz", sell = 450 },
		{ "red crystal fragment", sell = 800 },
		{ "ruby necklace", buy = 3560 },
		{ "sage gem", sell = 5000 },
		{ "scarab coin", sell = 100 },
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
		{ "tiger eye", sell = 350 },
		{ "unicorn figurine", sell = 50000 },
		{ "violet crystal shard", sell = 1500 },
		{ "watermelon tourmaline", id = 33780, sell = 230000 },
		{ "wedding ring", buy = 990 },
		{ "white pearl", buy = 320, sell = 160 },
		{ "white silk flower", sell = 9000 },
	},
	messages = {
		greet = "Yes? What may I do for you, |PLAYERNAME|? Bank business, perhaps?",
		farewell = "Have a nice day.",
		walkaway = "Have a nice day.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	-- Parse bank
	npc:parseBank(message, npc, creature, npcHandler)
	-- Parse guild bank
	npc:parseGuildBank(message, npc, creature, playerId, npcHandler)
	-- Normal messages
	npc:parseBankMessages(message, npc, creature, npcHandler)
	return true
end

npcHandler:setCallback(CALLBACK_GREET, NpcBankGreetCallback)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
