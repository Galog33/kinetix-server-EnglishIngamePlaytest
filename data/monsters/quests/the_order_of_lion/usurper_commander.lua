monster("Usurper Commander", {
	health = 8500, experience = 7200, speed = 125,
	outfit = { look = 1317, head = 40, body = 95, legs = 40, feet = 95, addons = 3 },

	prefers = { nearest = 100 },
	side = "lion usurper", fights = { "player", "lion" },
	events = { "UsurperCommanderDeath" },

	shouts = { "FORMATION!" },

	resists = { physical = 1, holy = 1, death = -1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 }, effect = "blood" },
		{ element = "death", damage = { 150, 300 }, every = 4, chance = 14, radius = 3, effect = "death area" },
		{ element = "ice", damage = { 150, 400 }, every = 4, chance = 20, length = 4, effect = "ice attack" },
		{ "singlecloudchain", damage = { 200, 450 }, every = 6, chance = 17, range = 4 },
		{ "singledeathchain", damage = { 250, 530 }, every = 6, chance = 15, range = 5 },
	},

	armor = 86, defense = 86,

	summons = {
		most = 5,
		{ "hardened usurper archer", every = 600, chance = 0, most = 2 },
		{ "hardened usurper warlock", every = 600, chance = 0, most = 2 },
		{ "hardened usurper knight", every = 600, chance = 0, most = 2 },
	},

	on_spawn = function(monster, spawnPosition)
		local sum
		for i = 1, 5 do
			sum = Game.createMonster(monster:getType():getSummonList()[math.random(1, #monster:getType():getSummonList())].name, monster:getPosition(), true)
			if sum then
				monster:setSummon(sum)
				sum:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
				sum:setStorageValue(Storage.TheOrderOfTheLion.Drume.Commander, 1)
			end
		end
		monster:setStorageValue(Storage.TheOrderOfTheLion.Drume.Commander, 1)
	end,
})
