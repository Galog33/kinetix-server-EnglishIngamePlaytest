-- Mimar Haffar (Final), sala 2 da luta de Phosphorus (Make Believe Quest, 15.30): mesma criatura da luta propria, sem loot nem
-- progresso na Bosstiary. ASSUMED(15.30): vida e ataques iguais aos da primeira forma, com menos vida.
monster("Mimar Haffar", {
	variant = "Final",
	description = "Mimar Haffar",
	health = 300000, experience = 0, speed = 250, -- ASSUMED(15.30)
	outfit = { look = 1953 },
	corpse = 6033, -- ASSUMED(15.30): corpo de djinn

	boss = { number = 2812, rank = "archfoe" },

	loot = {
		{ "dirty turban", chance = 2.1 }, -- ASSUMED(15.40): the chance
		{ "figurine of mimar haffar", chance = 1 }, -- ASSUMED(15.40): the chance
	},

	immune = { "paralysis", "invisibility" },

	-- ASSUMED(15.30): a wiki nao publica os ataques; valores na escala dos da Phosphorus (melee 1500~3600).
	attacks = {
		{ "melee", damage = { 1200, 3200 } },
		{ element = "holy", damage = { 1500, 2600 }, chance = 20, length = 6, effect = "holy area" },
		{ element = "physical", damage = { 1800, 2600 }, chance = 15, radius = 3, effect = "groundshaker" },
		{ element = "holy", damage = { 1400, 2200 }, chance = 15, range = 7, radius = 2, effect = "holy", missile = "holy", aim = "target" },
		{ element = "life drain", damage = { 900, 1600 }, chance = 10, range = 7, effect = "red magic" },
	},

	armor = 120, defense = 120, mitigation = 4.03,
	defenses = {
		{ heals = { 1500, 3000 }, every = 3, chance = 10, effect = "blue magic" },
	},
})
