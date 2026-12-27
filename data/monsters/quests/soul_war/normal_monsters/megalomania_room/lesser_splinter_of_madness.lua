monster("Lesser Splinter of Madness", {
	health = 4000, experience = 0, speed = 175,
	outfit = { look = 1268, body = 57, addons = 1 },
	race = "undead",
	corpse = 32610,

	retarget = { every = 5, chance = 10 },
	prefers = { nearest = 60, weakest = 10, most_harmful = 10, random = 20 },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 350 } },
		{ element = "death", damage = { 300, 550 }, chance = 30, range = 4, missile = "sudden death" },
		{ element = "energy", damage = { 300, 550 }, chance = 30, range = 4, missile = "energy" },
	},

	armor = 79, defense = 40,

	on_spawn = function(monsterCallback)
		addEvent(function(monsterId)
			local eventMonster = Monster(monsterId)
			if eventMonster then
				eventMonster:setType("Greater Splinter of Madness", true)
			end
		end, 120000, monsterCallback:getId())
	end,
})
