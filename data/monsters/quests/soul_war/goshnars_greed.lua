local immuneTimeCount = 0
local isImmune = nil
local createdSoulSphere = nil

monster("Goshnar's Greed", {
	description = "Goshnar's Greed",
	health = 300000, experience = 150000, speed = 200,
	outfit = { look = 1304 },
	race = "undead",
	corpse = 33863,
	reward_boss = true,

	boss = { number = 1905, rank = "archfoe" },

	retarget = { every = 2, chance = 10 },
	steady = 95,
	events = { "SoulWarBossesDeath" },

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
		{ "greed's arm", chance = 25 },
		{ "figurine of greed", chance = 0.4 },
		{ "the skull of a beast", chance = 0.4 },
		{ "bag you desire", chance = 0.1 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 5000 } },
		{ element = "death", damage = { 1500, 2000 }, chance = 30, range = 7, radius = 5, effect = "groundshaker", missile = "death", aim = "target" },
		{ element = "fire", damage = { 1200, 2200 }, chance = 20, length = 8, effect = "fire area" },
		{ "singlecloudchain", damage = { 1300, 1700 }, every = 6, chance = 40, range = 6 },
	},

	armor = 160, defense = 160, mitigation = 5.4,
	defenses = {
		{ hastens = { by = 0.5, lasts = 10 }, every = 1, chance = 20, effect = "red magic" },
		{ heals = { 1250, 3250 }, chance = 25, effect = "blue magic" },
	},

	on_think = function(monsterCallback, interval)
		if GreedbeastKills >= 5 and isImmune == nil then
			isImmune = monsterCallback:immune(false)
			monsterCallback:teleportTo(Position(33741, 31659, 14))
			monsterCallback:setSpeed(0)
			createdSoulSphere = Game.createMonster("Soul Sphere", Position(33752, 31659, 14), true, true)
		end
		if isImmune ~= nil then
			immuneTimeCount = immuneTimeCount + interval
			if immuneTimeCount >= 45000 then
				monsterCallback:immune(true)
				monsterCallback:setSpeed(monsterCallback:getType():baseSpeed())
				monsterCallback:teleportTo(Position(33746, 31666, 14))
				immuneTimeCount = 0
				GreedbeastKills = 0
				isImmune = nil
				if createdSoulSphere then
					createdSoulSphere:remove()
				end
			end
		end
	end,

	on_spawn = function(monster)
		isImmune = nil
		monster:immune(true)
		immuneTimeCount = 0
		GreedbeastKills = 0
	end,

	on_remove = function()
		if createdSoulSphere then
			createdSoulSphere:remove()
		end
	end,
})
