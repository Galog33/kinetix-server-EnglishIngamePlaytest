-- As it is since Newhaven came, in the 15.12.
-- ASSUMED(15.40): how often it throws.
monster("Muglex Clan Assassin", {
	health = 45, experience = 34, speed = 70,
	outfit = { look = 296 },
	corpse = 6002,
	illusionable = true, pushable = true, pushes_creatures = false,

	bestiary = {
		number = 1078, class = "humanoid", kills = { 10, 100, 250 }, points = 5, stars = 1, occurrence = "uncommon",
		places = "Dawnport, Muglex Clan Camp on Newhaven.",
	},
	prey = false,

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Thua!", "Shhh!" },

	loot = {
		{ 3031, count = 16 }, -- gold coin
		{ "mana potion", chance = 20 },
		{ 3578, chance = 13.7 }, -- fish
		{ 3294, chance = 7.4 }, -- short sword
		{ 3003, chance = 4.9 }, -- rope
		{ "brass legs", chance = 0.85 },
		{ "ranger's cloak", chance = 0.28 },
		{ "plain monk robe", chance = 0.07 },
		{ 3059, chance = 0.07 }, -- spellbook
	},

	resists = { physical = -10, energy = -5, earth = -5, fire = 5, holy = 20, death = -10 },
	attacks = {
		{ "melee", damage = { 0, 10 } },
		{ element = "physical", damage = { 0, 12 }, chance = 9, range = 6, missile = "small stone" },
	},

	armor = 0, defense = 5, mitigation = 0.04,
})
