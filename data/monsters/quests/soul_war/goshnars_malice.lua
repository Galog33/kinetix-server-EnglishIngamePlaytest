local zone = Zone.getByName("boss.goshnar's-malice")
local zonePositions = zone:getPositions()

local accumulatedTime = 0
local desiredInterval = 40000

monster("Goshnar's Malice", {
	description = "Goshnar's Malice",
	health = 300000, experience = 75000, speed = 150,
	outfit = { look = 1306 },
	race = "undead",
	corpse = 33871,
	reward_boss = true,

	boss = { number = 1901, rank = "archfoe" },

	retarget = { every = 2, chance = 10 },
	steady = 95,
	events = { "SoulWarBossesDeath", "Goshnar's-Malice" },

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
		{ "malice's spine", chance = 2 },
		{ "malice's horn", chance = 2 },
		{ "bracelet of strengthening", chance = 0.4 },
		{ "spectral horseshoe", chance = 0.4 },
		{ "the skull of a beast", chance = 0.4 },
		{ "figurine of malice", chance = 0.4 },
		{ "bag you desire", chance = 0.1 },
	},

	resists = { energy = 15, earth = 15, fire = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 5000 } },
		{ element = "ice", damage = { 2450, 4400 }, chance = 22, length = 10, spread = 4, effect = "ice area" },
		{ element = "ice", damage = { 2350, 3000 }, chance = 30, range = 7, radius = 4, effect = "ice area", missile = "ice", aim = "target" },
	},

	armor = 160, defense = 160, mitigation = 5.4,
	defenses = {
		{ hastens = { by = 0.5, lasts = 10 }, every = 1, chance = 20, effect = "red magic" },
		{ heals = { 1250, 3250 }, chance = 25, effect = "blue magic" },
	},

	on_think = function(monster, interval)
		accumulatedTime = accumulatedTime + interval
		-- Execute only after 40 seconds
		if accumulatedTime >= desiredInterval then
			monster:createSoulWarWhiteTiles(SoulWarQuest.levers.goshnarsMalice.boss.position, zonePositions)
			accumulatedTime = 0
		end
	end,
})
