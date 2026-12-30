monster("Merikh the Slaughterer", {
	description = "Merikh the Slaughterer",
	health = 2000, experience = 1500, speed = 90,
	outfit = { look = 103 },
	corpse = 6032,
	reward_boss = true, pushes_creatures = false,

	prefers = { nearest = 100 },

	says = { "Your death will be slow and painful." },

	loot = {
		{ "gold coin", chance = 97.25, count = 120 },
		{ "green piece of cloth", count = 4 },
		{ "noble turban", chance = 63.9 },
		{ "heavy machete", chance = 41.65 },
		{ "magma monocle", chance = 8.4 },
		{ "seeds", chance = 0.1 },
		{ "jewelled belt" },
		{ "shiny stone", chance = 58.3 },
		{ "strong mana potion", chance = 41.65, count = 3 },
		{ "small emerald", chance = 2.8, count = 2 },
		{ "small oil lamp", chance = 0.1 },
		{ "royal spear", chance = 55.55, count = 3 },
		{ "mystic turban", chance = 36.1 },
		{ "green gem", chance = 2.8 },
		{ "pear", chance = 0.1, count = 8 },
	},

	resists = { fire = 1, ice = -1, holy = -1, death = 1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 304 } },
		--fireball
		--heavy magic missile
		--sudden death
		--energy berserk
		--electrifies
	},

	mitigation = 2.06,
	defenses = {
		{ heals = { 50, 100 }, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "green djinn", chance = 10, most = 1 },
	},
})
