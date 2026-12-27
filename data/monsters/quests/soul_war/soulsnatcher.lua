local transformTimeCount = 0

monster("Soulsnatcher", {
	health = 10000, experience = 0, speed = 80,
	outfit = { look = 1268, body = 94 },
	race = "undead",
	illusionable = true, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	events = { "GreedMonsterDeath" },

	resists = { earth = 100, ["life drain"] = 100, drown = 100, death = 100 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 1000, 1500 } },
		{ "soulsnatcher-lifedrain-beam", damage = { 1000, 1500 }, chance = 20 },
		{ "soulsnatcher-lifedrain-missile", damage = { 1000, 1500 }, chance = 25 },
		{ "soulsnatcher-manadrain-ball", damage = { 500, 1000 }, chance = 30 },
	},

	armor = 90, defense = 80, mitigation = 0.51,

	on_think = function(monster, interval)
		transformTimeCount = transformTimeCount + interval
		if transformTimeCount == 8000 then
			transformTimeCount = 0
			local zone = Zone("boss.goshnar's-greed")
			if zone then
				local players = zone:getPlayers()
				for _, player in ipairs(players) do
					player:addHealth(-math.random(500, 1000))
				end
			end
			CreateGoshnarsGreedMonster(monster:getName(), GreedMonsters[monster:getName()])
			monster:remove()
		end
	end,

	on_spawn = function(monster)
		transformTimeCount = 0
	end,
})
