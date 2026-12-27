monster("Goshnar's Hatred", {
	description = "Goshnar's Hatred",
	health = 300000, experience = 75000, speed = 150,
	outfit = { look = 1307 },
	race = "undead",
	corpse = 33875,
	reward_boss = true,

	boss = { number = 1904, rank = "archfoe" },

	retarget = { every = 2, chance = 10 },
	steady = 95,
	events = { "GoshnarsHatredBuff", "SoulWarBossesDeath" },

	loot = {
		{ "crystal coin", chance = 55, count = { 70, 75 } },
		{ 281, chance = 1.15 }, -- giant shimmering pearl (green)
		{ "giant sapphire", chance = 10 },
		{ "giant topaz", chance = 10 },
		{ "violet gem", chance = 6 },
		{ "blue gem", chance = 10, count = 3 },
		{ 3039, chance = 10, count = 3 }, -- red gem
		{ "green gem", chance = 10, count = 3 },
		{ "yellow gem", chance = 10, count = 3 },
		{ "white gem", chance = 6, count = 3 },
		{ "dragon figurine", chance = 10 },
		{ "bullseye potion", chance = 15, count = { 10, 25 } },
		{ "mastermind potion", chance = 15, count = { 10, 25 } },
		{ 49271, chance = 15, count = { 10, 25 } }, -- transcendence potion
		{ "berserk potion", chance = 15, count = { 10, 25 } },
		{ "ultimate mana potion", chance = 18, count = { 50, 100 } },
		{ "supreme health potion", chance = 18, count = { 50, 100 } },
		{ "ultimate spirit potion", chance = 18, count = { 50, 100 } },
		{ "vial of hatred", chance = 25 },
		{ "figurine of hatred", chance = 0.4 },
		{ "spectral horseshoe", chance = 0.4 },
		{ "spectral horse tack", chance = 0.4 },
		{ "bracelet of strengthening", chance = 0.4 },
		{ "bag you desire", chance = 0.1 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 5000 } },
		{ element = "death", damage = { 1350, 1700 }, chance = 30, range = 7, radius = 5, effect = "groundshaker", missile = "death", aim = "target" },
		{ element = "death", damage = { 1400, 2200 }, chance = 10, length = 8, effect = "groundshaker" },
		{ "singlecloudchain", damage = { 1700, 2500 }, every = 6, chance = 40, range = 6 },
	},

	armor = 160, defense = 160, mitigation = 5.4,
	defenses = {
		{ hastens = { by = 0.5, lasts = 10 }, every = 1, chance = 20, effect = "red magic" },
		{ heals = { 1250, 3250 }, chance = 25, effect = "blue magic" },
	},

	on_remove = function()
		for _, name in pairs(SoulWarQuest.burningHatredMonsters) do
			local ashes = Creature(name)
			if ashes then
				ashes:remove()
			end
		end
	end,

	on_spawn = function(monster)
		monster:resetHatredDamageMultiplier()
	end,
})
