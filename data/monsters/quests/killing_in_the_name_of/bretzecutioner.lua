monster("Bretzecutioner", {
	description = "Bretzecutioner",
	health = 5600, experience = 3700, speed = 135,
	outfit = { look = 236 },
	race = "undead",
	corpse = 6319,
	reward_boss = true,

	steady = 70,

	loot = {
		{ 3031 }, -- gold coin
		{ 3031, count = 98 }, -- gold coin
		{ 3577 }, -- meat
		{ 6499, chance = 64 }, -- demonic essence
		{ 7368, count = 10 }, -- assassin star
		{ 3383, chance = 68 }, -- dark armor
		{ 3033, chance = 28, count = 5 }, -- small amethyst
		{ 3029, chance = 40, count = 5 }, -- small sapphire
		{ 3028, chance = 32, count = 5 }, -- small diamond
		{ 10298 }, -- metal spike
		{ 7452, chance = 32 }, -- spiked squelcher
		{ 3035, count = 8 }, -- platinum coin
		{ 3281, chance = 24 }, -- giant sword
		{ 239, chance = 44, count = 3 }, -- great health potion
		{ 238, chance = 44, count = 3 }, -- great mana potion
		{ 7642, chance = 44, count = 3 }, -- great spirit potion
		{ 281, chance = 48 }, -- giant shimmering pearl (green)
		{ 282, chance = 48 }, -- giant shimmering pearl (brown)
		{ 3554, chance = 4 }, -- steel boots
		{ 7427, chance = 24 }, -- chaos mace
		{ 7419, chance = 12 }, -- dreaded cleaver
		{ 3008, chance = 24 }, -- crystal necklace
		{ 3421, chance = 16 }, -- dark shield
		{ 6299 }, -- death ring
		{ 5741, chance = 4 }, -- skull helmet
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 514 } },
		{ element = "physical", damage = { 0, 200 }, chance = 15, range = 7, missile = "large rock" },
	},

	armor = 30, defense = 30, mitigation = 2.04,
	defenses = {
		{ hastens = { by = 0.42, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
