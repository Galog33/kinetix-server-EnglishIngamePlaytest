-- Maior Domus (Final), sala 2 da luta de Phosphorus (Make Believe Quest, 15.30): mesma criatura da luta propria, sem loot nem
-- progresso na Bosstiary. ASSUMED(15.30): vida e ataques iguais aos da primeira forma, com menos vida.
monster("Maior Domus", {
	variant = "Final",
	description = "Maior Domus",
	health = 300000, experience = 0, speed = 250, -- ASSUMED(15.30)
	outfit = { look = 1959, addons = 2 },
	corpse = 18126, -- ASSUMED(15.30): corpo de gladiador

	boss = { number = 2815, rank = "archfoe" },

	shouts = { "HIYAAHH!", "WORTHLESS INTRUDER!", "KISS MY HAMMER!" },

	-- percent = 100 - dano recebido da wiki
	loot = {
		{ "figurine of maior domus", chance = 1 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 30, energy = 10, earth = 15, fire = 25, ice = 20, holy = 25, death = 25 },
	immune = { "paralysis", "invisibility" },

	-- ASSUMED(15.30): ataques nao publicados; boss de martelo (fala "KISS MY HAMMER!"), dano fisico na escala da Phosphorus.
	attacks = {
		{ "melee", damage = { 1500, 3600 } },
		{ element = "physical", damage = { 1800, 2800 }, chance = 20, radius = 3, effect = "groundshaker" },
		{ element = "physical", damage = { 1500, 2400 }, chance = 15, range = 7, radius = 2, effect = "stones", missile = "large rock", aim = "target" },
		{ element = "fire", damage = { 1600, 2400 }, chance = 10, length = 5, spread = 2, effect = "fire area" },
	},

	armor = 140, defense = 140, mitigation = 4.03,
	defenses = {
		{ heals = { 1500, 3000 }, every = 3, chance = 10, effect = "blue magic" },
	},
})
