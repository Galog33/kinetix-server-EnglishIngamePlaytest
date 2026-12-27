monster("Lion Commander", {
	health = 8500, experience = 0, speed = 125,
	outfit = { look = 1317, head = 24, body = 78, legs = 24, feet = 78, addons = 3 },

	prefers = { nearest = 100 },
	side = "lion", fights = { "lion usurper" },
	events = { "LionCommanderDeath" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 550 }, effect = "blood" },
		{ element = "holy", damage = { 400, 650 }, every = 4, chance = 17, radius = 3, effect = "holy area" },
		{ element = "holy", damage = { 200, 650 }, every = 4, chance = 17, radius = 4, effect = "holy area" },
		{ "singlecloudchain", damage = { 200, 450 }, every = 6, chance = 17, range = 4 },
		{ "singledeathchain", damage = { 250, 530 }, every = 6, chance = 15, range = 5 },
	},

	armor = 86, defense = 86,

	summons = {
		most = 6,
		{ "lion archer", every = 600, chance = 0, most = 2 },
		{ "lion knight", every = 600, chance = 0, most = 2 },
		{ "lion warlock", every = 600, chance = 0, most = 2 },
	},

	on_spawn = function(monster, spawnPosition)
		for i = 1, 5 do
			local sum = Game.createMonster(monster:getType():getSummonList()[math.random(1, #monster:getType():getSummonList())].name, monster:getPosition(), true)
			if sum then
				monster:setSummon(sum)
				sum:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
				sum:setStorageValue(Storage.TheOrderOfTheLion.Drume.Commander, 1)
			end
		end
		monster:setStorageValue(Storage.TheOrderOfTheLion.Drume.Commander, 1)
	end,
})
