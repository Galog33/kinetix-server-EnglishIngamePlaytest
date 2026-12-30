monster("Demon Skeleton", {
	health = 400, experience = 240, speed = 90,
	outfit = { look = 37 },
	race = "undead",
	corpse = 5963,
	mana = 620, summonable = true, convinceable = true, illusionable = true,

	bestiary = {
		number = 37, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Triangle Tower, Hellgate, Draconia, Plains of Havoc, Pits of Inferno, Thais Ancient Temple, Fibula Dungeon, Mintwallin, Mount Sternum hidden cave, Drefia, Ghost Ship, Edron Hero Cave, Shadowthorn, Elvenbane, Ghostlands, Femor Hills, White Flower Temple, Isle of the Kings, Dark Cathedral, Ankrahmun Tombs, Ramoa, Helheim, Vengoth, Upper Spike, Lion's Rock.",
	},

	prefers = { nearest = 70, most_harmful = 30 },
	avoids = { "energy" },

	loot = {
		{ "gold coin", chance = 97, count = 75 },
		{ "demonic skeletal hand", chance = 12.6 },
		{ "health potion", chance = 10.12, count = 2 },
		{ "throwing star", chance = 10, count = 3 },
		{ "health potion", chance = 10, count = 2 },
		{ "mana potion", chance = 5.3 },
		{ 2920, chance = 5.27 }, -- torch
		{ "battle shield", chance = 5 },
		{ "battle hammer", chance = 4 },
		{ "iron helmet", chance = 3.45 },
		{ "black pearl", chance = 2.9 },
		{ "small ruby", chance = 1.4 },
		{ "mysterious fetish", chance = 0.69 },
		{ "mind stone", chance = 0.52 },
		{ "guardian shield", chance = 0.1 },
		{ "stone skin amulet", chance = 0.0545 },
	},

	resists = { earth = 100, fire = 100, ["life drain"] = 100, drown = 100, holy = -25, death = 100 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 0, 185 } },
		{ element = "death", damage = { 30, 50 }, chance = 10, range = 1, radius = 1, effect = "small clouds", aim = "target" },
	},

	armor = 25, defense = 30, mitigation = 1.44,
})
