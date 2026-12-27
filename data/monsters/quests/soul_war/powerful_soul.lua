local transformTimeCount = 0

monster("Powerful Soul", {
	health = 30000, experience = 0, speed = 80,
	outfit = { look = 568 },
	race = "undead",
	pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	events = { "GreedMonsterDeath" },

	resists = { physical = 100, earth = 100, ["life drain"] = 100, drown = 100, death = 100 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 2000, 3000 } },
		{ element = "life drain", damage = { 2000, 3000 }, chance = 15, range = 1, effect = "red magic" },
	},

	armor = 90, defense = 80, mitigation = 2,

	on_think = function(monster, interval)
		transformTimeCount = transformTimeCount + interval
		if transformTimeCount == 8000 then
			CreateGoshnarsGreedMonster("Weak Soul", GreedMonsters[monster:getName()])
			monster:remove()
			local boss = Creature("Goshnar's Greed")
			if boss then
				for elementType, reflectPercent in pairs(SoulWarReflectDamageMap) do
					boss:addReflectElement(elementType, reflectPercent)
				end
				boss:addDefense(10)
				boss:setMaxHealth(boss:getMaxHealth() + 10000)
				boss:addHealth(10000)
			end
			transformTimeCount = 0
		end
	end,

	on_spawn = function(monster)
		transformTimeCount = 0
	end,
})
