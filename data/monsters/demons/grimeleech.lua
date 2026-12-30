monster("Grimeleech", {
	health = 9500, experience = 7216, speed = 170,
	outfit = { look = 855, addons = 1 },
	race = "undead",
	corpse = 22780,

	bestiary = {
		number = 1196, class = "demon", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Grounds of Damnation, Grounds of Deceit, Grounds of Despair, Grounds of Fire, Grounds of Plague, Halls of Ascension and Hell Hub.",
	},

	retarget = { every = 3, chance = 20 },
	avoids = { "fire", "energy" },

	says = { "Death... Taste!" },

	loot = {
		{ "gold coin", chance = 88, count = 197 },
		{ "platinum coin", chance = 88, count = 8 },
		{ "great mana potion", chance = 30.668, count = 3 },
		{ "great health potion", chance = 30.175, count = 3 },
		{ "great spirit potion", chance = 27.157, count = 3 },
		{ "flask of demonic blood", chance = 20.592, count = 3 },
		{ "demonic essence", chance = 16.931 },
		{ "some grimeleech wings", chance = 16.79 },
		{ "fire mushroom", chance = 13.517, count = 5 },
		{ "green mushroom", chance = 13.024, count = 5 },
		{ "small diamond", chance = 9.935, count = 5 },
		{ "small ruby", chance = 9.46, count = 5 },
		{ "small topaz", chance = 8.501, count = 5 },
		{ "small amethyst", chance = 8.483, count = 5 },
		{ "underworld rod", chance = 6.063 },
		{ "wand of voodoo", chance = 4.233 },
		{ 3039, chance = 3.458 }, -- red gem
		{ "yellow gem", chance = 2.552 },
		{ "devil helmet", chance = 1.197 },
		{ "magma legs", chance = 1.012 },
		{ "demon shield", chance = 0.889 },
		{ "nightmare blade", chance = 0.818 },
		{ "blue gem", chance = 0.686 },
		{ "rift crossbow", chance = 0.634 },
		{ "steel boots", chance = 0.563 },
		{ "rift shield", chance = 0.546 },
		{ "rift lance", chance = 0.51 },
		{ "rift bow", chance = 0.326 },
		{ "abyss hammer", chance = 0.185 },
		{ "vile axe", chance = 0.158 },
		{ "magic plate armor", chance = 0.053 },
	},

	resists = { energy = -5, earth = 40, fire = 20, ["life drain"] = 100, drown = 100, death = 60 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 70, attack = 80 },
		{ "melee", skill = 153, attack = 100, chance = 2 },
		{ element = "life drain", damage = { 100, 565 }, chance = 14, range = 7, effect = "death area", missile = "death" },
		{ element = "life drain", damage = { 150, 220 }, chance = 12, length = 8, effect = "green magic" },
		{ element = "death", damage = { 225, 375 }, chance = 13, radius = 4, effect = "death area" },
		{ element = "mana drain", damage = { 0, 300 }, chance = 9, length = 8, spread = 3, effect = "red magic" },
	},

	armor = 65, defense = 30, mitigation = 2.76,
	defenses = {
		{ heals = { 130, 205 }, chance = 16, effect = "red magic" },
		{ chance = 9, effect = "green magic" },
		{ hastens = { by = 0.532, lasts = 4 }, chance = 12, effect = "red magic" },
	},
})
