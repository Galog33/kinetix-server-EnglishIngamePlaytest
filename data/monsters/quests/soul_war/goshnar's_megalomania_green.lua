local intervalBetweenExecutions = 10000

local zone = Zone.getByName("boss.goshnar's-megalomania-purple")
local zonePositions = zone:getPositions()

monster("Goshnar's Megalomania Green", {
	name = "Goshnar's Megalomania",
	description = "Goshnar's Megalomania",
	health = 620000, experience = 3000000, speed = 250,
	outfit = { look = 99, head = 95, body = 116, legs = 119, feet = 115 },
	race = "undead",
	corpse = 33889,
	reward_boss = true,

	boss = { number = 1969, rank = "nemesis" },

	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	steady = 80,
	events = { "GoshnarsHatredBuff", "MegalomaniaDeath" },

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
		{ "berserk potion", chance = 15, count = { 10, 25 } },
		{ "ultimate mana potion", chance = 18, count = { 50, 100 } },
		{ "supreme health potion", chance = 18, count = { 50, 100 } },
		{ "ultimate spirit potion", chance = 18, count = { 50, 100 } },
		{ "figurine of malice", chance = 0.4 },
		{ "figurine of cruelty", chance = 0.4 },
		{ "figurine of hatred", chance = 0.4 },
		{ "figurine of greed", chance = 0.4 },
		{ "figurine of spite", chance = 0.4 },
		{ "figurine of megalomania", chance = 0.4 },
		{ "megalomania's skull", chance = 0.4 },
		{ "megalomania's essence", chance = 0.4 },
		{ "bag you desire", chance = 0.1 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 800, 2500 } },
		{ element = "death", damage = { 1550, 2620 }, chance = 30, length = 8, effect = "death area" },
		{ element = "death", damage = { 1550, 2620 }, chance = 30, length = 8, effect = "black blood" },
		{ element = "death", damage = { 1050, 2020 }, chance = 30, length = 8, spread = 3, effect = "ghost smoke" },
		{ element = "death", damage = { 1050, 2020 }, chance = 30, length = 8, spread = 3, effect = "small clouds" },
		{ element = "death", damage = { 950, 1400 }, chance = 30, radius = 3, effect = "death area", aim = "target" },
		{ frightens = 6, every = 35 },
		{ "megalomania transform elemental", every = SoulWarQuest.goshnarsCrueltyWaveInterval, chance = 50 },
		{ element = "life drain", damage = { 1000, 1500 }, every = 30, length = 8, effect = "pink spark" },
	},

	armor = 55, defense = 55,

	on_think = function(monsterCallback, interval)
		monsterCallback:onThinkGoshnarTormentCounter(interval, 36, intervalBetweenExecutions, SoulWarQuest.levers.goshnarsMegalomania.boss.position)
		monsterCallback:onThinkMegalomaniaWhiteTiles(interval, zonePositions, 8000)
		monsterCallback:goshnarsDefenseIncrease("cleansed-sanity-action")
	end,

	on_remove = function(monster)
		monster:removeGoshnarsMegalomaniaMonsters(zone)
	end,
})
