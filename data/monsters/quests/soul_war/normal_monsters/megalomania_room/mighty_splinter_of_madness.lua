monster("Mighty Splinter of Madness", {
	health = 4000, experience = 0, speed = 175,
	outfit = { look = 1268, body = 93, addons = 1 },
	race = "undead",
	corpse = 32610,

	retarget = { every = 5, chance = 10 },
	prefers = { nearest = 60, weakest = 10, most_harmful = 10, random = 20 },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 750 } },
		{ element = "death", damage = { 450, 800 }, chance = 30, range = 4, missile = "sudden death" },
		{ element = "energy", damage = { 400, 800 }, chance = 30, range = 4, missile = "energy" },
	},

	armor = 79, defense = 40,

	on_spawn = function(monsterCallback)
		addEvent(function(monsterId)
			local eventMonster = Monster(monsterId)
			if eventMonster then
				creature:say("Goshnar's Megalomania feeds on its own madness and becomes stronger!", TALKTYPE_MONSTER_SAY, 0, 0, Position(34091, 31026, 9))
				creature:remove()
				local boss = Creature("Goshnar's Megalomania")
				if boss then
					boss:increaseHatredDamageMultiplier(5)
					logger.debug("Goshnar's Megalomania has increased its damage multiplier to 5.")
				end
			end
		end, 120000, monsterCallback:getId())
	end,
})
