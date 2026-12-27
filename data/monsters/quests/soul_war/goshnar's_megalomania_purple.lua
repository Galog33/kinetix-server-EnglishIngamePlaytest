local intervalBetweenExecutions = 10000

local zone = Zone.getByName("boss.goshnar's-megalomania-purple")
local zonePositions = zone:getPositions()

monster("Goshnar's Megalomania Purple", {
	name = "Goshnar's Megalomania",
	description = "Goshnar's Megalomania",
	health = 620000, experience = 0, speed = 250,
	outfit = { look = 1308 },
	race = "undead",
	corpse = 6028,
	reward_boss = true,

	boss = { number = 1969, rank = "nemesis" },

	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	steady = 80,
	events = { "GoshnarsHatredBuff" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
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

	armor = 25, defense = 25,

	on_spawn = function(monster)
		if SoulWarQuest.changeBlueEvent then
			stopEvent(SoulWarQuest.changeBlueEvent)
		end
		if SoulWarQuest.changePurpleEvent then
			stopEvent(SoulWarQuest.changePurpleEvent)
		end

		local bossKV = monster:getSoulWarKV()
		bossKV:set("aspect-of-power-death-count", 0)
		monster:resetHatredDamageMultiplier()
	end,

	on_think = function(monsterCallback, interval)
		monsterCallback:onThinkGoshnarTormentCounter(interval, 36, intervalBetweenExecutions, SoulWarQuest.levers.goshnarsMegalomania.boss.position)
		monsterCallback:onThinkMegalomaniaWhiteTiles(interval, zonePositions, 8000)
		monsterCallback:goshnarsDefenseIncrease("cleansed-sanity-action")
	end,
})
