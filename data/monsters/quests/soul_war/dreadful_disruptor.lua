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
		{ 23535, chance = 15 }, -- energy bar
		{ 23545, chance = 15 }, -- energy drink
		{ 23516, chance = 15 }, -- instable proto matter
		{ 239, chance = 12.2 }, -- great health potion
		{ 238, chance = 12 }, -- great mana potion
		{ 7642, chance = 11.7 }, -- great spirit potion
		{ 23507, chance = 11.5 }, -- crystallized anger
		{ 23511, chance = 10.6 }, -- curious matter
		{ 23514, chance = 9.6 }, -- volatile proto matter
		{ 23506, chance = 9.6 }, -- plasma pearls
		{ 16124, chance = 7.4, count = 2 }, -- blue crystal splinter
		{ 16125, chance = 6.5 }, -- cyan crystal fragment
		{ 16119, chance = 4.4 }, -- blue crystal shard
		{ 16121, chance = 4.1 }, -- green crystal shard
		{ 23544, chance = 4.47 }, -- collar of red plasma
		{ 23542, chance = 4.47 }, -- collar of blue plasma
		{ 50150, chance = 0.35 }, -- ring of orange plasma
		{ 50152, chance = 0.35 }, -- collar of orange plasma
		{ "spark sphere", chance = 14.87 },
	},

	resists = { physical = -5, energy = 100, earth = -5, fire = 10, ice = 25, holy = -5, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "energy", damage = { 400, 600 }, chance = 20, radius = 5, effect = "energy hit" },
		{ element = "life drain", damage = { 250, 400 }, chance = 25, range = 4, radius = 4, effect = "death area", missile = "sudden death", aim = "target" },
		{ "dread intruder wave", damage = { 350, 550 }, chance = 25 },
	},

	armor = 53, defense = 52, mitigation = 1.46,
})
