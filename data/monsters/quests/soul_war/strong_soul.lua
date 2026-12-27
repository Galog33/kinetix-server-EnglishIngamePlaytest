local transformTimeCount = 0

monster("Strong Soul", {
	health = 20000, experience = 0, speed = 80,
	outfit = { look = 566 },
	race = "undead",
	pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	events = { "GreedMonsterDeath" },

	resists = { physical = 100, earth = 100, ["life drain"] = 100, drown = 100, death = 100 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 1000, 2000 } },
		{ element = "life drain", damage = { 1000, 2000 }, chance = 15, range = 1, effect = "red magic" },
	},

	armor = 90, defense = 80, mitigation = 2,

	on_think = function(monster, interval)
		transformTimeCount = transformTimeCount + interval
		if transformTimeCount == 8000 then
			Game.createMonster("Powerful Soul", GreedMonsters[monster:getName()], true, false)
			monster:remove()
			transformTimeCount = 0
		end
	end,

	on_spawn = function(monster)
		transformTimeCount = 0
	end,
})
