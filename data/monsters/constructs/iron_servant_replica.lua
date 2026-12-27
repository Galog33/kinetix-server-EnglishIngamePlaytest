monster("Iron Servant Replica", {
	health = 1000, experience = 600, speed = 95,
	outfit = { look = 395 },
	race = "venom",
	corpse = 12494,
	illusionable = true, prey = false,

	bestiary = {
		number = 1325, class = "construct", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Replica Dungeon",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 8775, chance = 4.84 }, -- gear wheel
		{ 3031, chance = 82.19, count = 130 }, -- gold coin
		{ 266, chance = 1.98 }, -- health potion
		{ 3269, chance = 1 }, -- halberd
		{ 12601, chance = 0.31 }, -- slime mould
	},

	resists = { energy = 25, earth = -10, fire = 25, holy = 20, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 20, attack = 30 },
		{ element = "physical", damage = { 0, 60 }, chance = 12, range = 7, effect = "explosion", missile = "explosion" },
		{ drunk = 2, chance = 14, range = 7, effect = "stun", missile = "explosion" },
	},

	armor = 17, defense = 45, mitigation = 0.62,

	on_spawn = function(monster)
		local chance = math.random(100)
		if Game.getStorageValue(Storage.Quest.U11_02.ForgottenKnowledge.MechanismDiamond) >= 1 and Game.getStorageValue(Storage.Quest.U11_02.ForgottenKnowledge.MechanismGolden) >= 1 then
			if chance > 30 then
				local monsterType = math.random(2) == 1 and "diamond servant replica" or "golden servant replica"
				Game.createMonster(monsterType, monster:getPosition(), false, true)
				monster:remove()
			end
			return
		end

		if Game.getStorageValue(Storage.Quest.U11_02.ForgottenKnowledge.MechanismDiamond) >= 1 and chance > 30 then
			Game.createMonster("diamond servant replica", monster:getPosition(), false, true)
			monster:remove()
			return
		end

		if Game.getStorageValue(Storage.Quest.U11_02.ForgottenKnowledge.MechanismGolden) >= 1 and chance > 30 then
			Game.createMonster("golden servant replica", monster:getPosition(), false, true)
			monster:remove()
		end
	end,
})
