monster("Zavarash", {
	description = "Zavarash",
	health = 35000, experience = 21000, speed = 220,
	outfit = { look = 12, body = 15, legs = 57, feet = 85 },
	corpse = 6068,
	reward_boss = true,

	retarget = { every = 2, chance = 25 },
	distance = 4,

	says = { "Harrr, Harrr!" },

	loot = {
		{ 20062 }, -- cluster of solace
		{ 3031, count = 197 }, -- gold coin
		{ 3035, count = 50 }, -- platinum coin
		{ 5954 }, -- demon horn
		{ 20264, chance = 60 }, -- unrealized dream
		{ 6499, chance = 60 }, -- demonic essence
		{ 281, chance = 40 }, -- giant shimmering pearl (green)
		{ 16120, chance = 40, count = 8 }, -- violet crystal shard
		{ 238, chance = 34.44, count = 10 }, -- great mana potion
		{ 7643, chance = 34.44, count = 10 }, -- ultimate health potion
		{ 7642, chance = 34.44, count = 5 }, -- great spirit potion
		{ 16119, chance = 30, count = 8 }, -- blue crystal shard
		{ 16121, chance = 30, count = 8 }, -- green crystal shard
		{ 3038, chance = 20 }, -- green gem
		{ 3415, chance = 15.03 }, -- guardian shield
		{ 3315, chance = 15.03 }, -- guardian halberd
		{ 3041, chance = 15.03 }, -- blue gem
		{ 9058, chance = 15.03 }, -- gold ingot
		{ 7428, chance = 15.03 }, -- bonebreaker
		{ 3340, chance = 12.94 }, -- heavy mace
		{ 3419, chance = 11.54 }, -- crown shield
		{ 20276, chance = 10 }, -- dream warden mask
		{ 8063, chance = 9.62 }, -- paladin armor
		{ 7387, chance = 8.39 }, -- diamond sceptre
		{ 3420, chance = 6.29 }, -- demon shield
		{ 3414, chance = 1.4 }, -- mastermind shield
		{ "onyx flail", chance = 0.91 }, -- ASSUMED(15.40): the chance
		{ 7431, chance = 0.7 }, -- demonbone
		{ "skullcracker armor", chance = 0.4 }, -- ASSUMED(15.40): the chance
		{ 8049, chance = 0.35 }, -- lavos armor
		{ 8100, chance = 0.17 }, -- obsidian truncheon
	},

	resists = { physical = 10, energy = 40, earth = 40, fire = 30, ice = 40, holy = -20, death = 35 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 600 } },
		{ element = "physical", damage = { 0, 6000 }, chance = 15, range = 7, missile = "throwing knife" },
	},

	armor = 55, defense = 65,
	defenses = {
		{ heals = { 400, 600 }, chance = 30, radius = 8, effect = "blue magic" },
		{ hastens = { by = 0.784, lasts = 7 }, chance = 18, effect = "green magic" },
	},

	summons = {
		most = 2,
		{ "dark torturer", every = 1 },
	},
})
