monster("Dreadful Disruptor", {
	description = "Dreadful Disruptor",
	health = 14000, experience = 14000, speed = 165,
	outfit = { look = 879 },
	race = "venom",
	corpse = 23478,
	reward_boss = true,

	boss = { number = 1279, rank = "nemesis" },

	loot = {
		{ 3035, count = 5 }, -- platinum coin
		{ "gold coin", chance = 75 }, -- ASSUMED(15.40): the chance
		{ 23535, chance = 15 }, -- energy bar
		{ 23545, chance = 15 }, -- energy drink
		{ 23516, chance = 15 }, -- instable proto matter
		{ "spark sphere", chance = 14.87 },
		{ 239, chance = 12.2 }, -- great health potion
		{ 238, chance = 12 }, -- great mana potion
		{ 7642, chance = 11.7 }, -- great spirit potion
		{ 23507, chance = 11.5 }, -- crystallized anger
		{ 23511, chance = 10.6 }, -- curious matter
		{ "plasmatic lightning", chance = 10 }, -- ASSUMED(15.40): the chance
		{ 23514, chance = 9.6 }, -- volatile proto matter
		{ 23506, chance = 9.6 }, -- plasma pearls
		{ 23508, chance = 9 }, -- energy vein. ASSUMED(15.40): the chance
		{ 23543, chance = 7.7 }, -- collar of green plasma. ASSUMED(15.40): the chance
		{ "red crystal fragment", chance = 7.6 }, -- ASSUMED(15.40): the chance
		{ 16124, chance = 7.4, count = 2 }, -- blue crystal splinter
		{ 16125, chance = 6.5 }, -- cyan crystal fragment
		{ 23533, chance = 4.9 }, -- ring of red plasma. ASSUMED(15.40): the chance
		{ 23544, chance = 4.47 }, -- collar of red plasma
		{ 23542, chance = 4.47 }, -- collar of blue plasma
		{ 16119, chance = 4.4 }, -- blue crystal shard
		{ 16121, chance = 4.1 }, -- green crystal shard
		{ 23531, chance = 3.5 }, -- ring of green plasma. ASSUMED(15.40): the chance
		{ 23529, chance = 3.2 }, -- ring of blue plasma. ASSUMED(15.40): the chance
		{ "wand of starstorm", chance = 1.6 }, -- ASSUMED(15.40): the chance
		{ 50150, chance = 0.35 }, -- ring of orange plasma
		{ 50152, chance = 0.35 }, -- collar of orange plasma
	},

	resists = { physical = -5, energy = 100, earth = -5, fire = 10, ice = 25, holy = -5, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "energy", damage = { 400, 600 }, chance = 20, radius = 5, effect = "energy hit" },
		{ element = "life drain", damage = { 250, 400 }, chance = 25, range = 4, radius = 4, effect = "death area", missile = "sudden death", aim = "target" },
		{ "dread intruder wave", damage = { 350, 550 }, chance = 25 },
	},

	armor = 53, defense = 52, mitigation = 2.33,
})
