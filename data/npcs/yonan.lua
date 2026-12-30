local errands = include("quests/errands")

local npcHandler = npc("Yonan", {
	outfit = { look = 1200, head = 76, body = 49, legs = 10, addons = 1 },
	still = true,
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
		greet = "Greetings. How can I help you?",
		walkaway = "Well, bye then.",
	},
})

npcHandler:answers(errands.fetch({
	quest = "U12_20.KilmareshQuest.Eighth.Yonan",
	offers = "Are you here for the ritual of Kallimae? I am still missing some ingredients. Would you gather them for me?",
	begins = "Splendid! Take my list, and this enchanted pick for the tagralt. Its magic wears off after three stones and returns some minutes later.",
	gives = { { 31715, 1 }, { 31613, 1 } },
	asks = "Do you have everything from my list with you?",
	wants = {
		{ 9651, 3 }, -- scorpion tail
		{ 31325, 12 }, -- veldt flowers
		{ 31333, 10 }, -- tagralt nugget
	},
	thanks = "Marvellous, that is all I needed. My part of the ritual can begin.",
	missing = "That is not everything I wrote down. Please have another look at the list.",
}))

local PARTS = {
	{ 31572, 1 }, -- blue and golden cordon
	{ 31573, 1 }, -- sun medal
	{ 31574, 1 }, -- sunray emblem
	{ 31575, 1 }, -- golden bijou
}
local REGALIA = 31576

local function has_parts(player)
	return errands.carries(player, PARTS)
end

npcHandler:answers({
	{
		"regalia of suon",
		text = "You own all four parts of the Regalia of Suon! Hardly any were ever forged. Shall I combine them into the full insignia for you?",
		when = has_parts,
		answers = {
			{
				"yes",
				text = "Let me see... There, it is done. What a treasure!",
				reset = true,
				when = has_parts,
				action = function(player)
					errands.take(player, PARTS)
					player:own():hand(REGALIA)
				end,
			},
			{ "", text = "As you wish. Take good care of them.", reset = true },
		},
	},
	{
		"regalia of suon",
		text = "A legendary insignia made of a cordon, a medal, an emblem and a bijou. Bring me all four and I will join them.",
	},
})
