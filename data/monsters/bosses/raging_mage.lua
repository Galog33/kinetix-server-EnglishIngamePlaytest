monster("Raging mage", {
	health = 3500, experience = 3250, speed = 100,
	outfit = { look = 416 },
	corpse = 12678,
	reward_boss = true,

	boss = { number = 718, rank = "archfoe" },

	flees_below = 300, steady = 80,
	avoids = { "fire", "energy", "poison" },
	events = { "RagingMageDeath" },

	says = {
		"Behold the all permeating powers I draw from this gate!!",
		"ENERGY!!",
		"I WILL RETURN!! My death will just be a door to await my homecoming, my physical hull will be... my... argh...",
	},

	loot = {
		{ 3031, chance = 97, count = 169 }, -- gold coin
		{ 3035, chance = 77.4, count = 9 }, -- platinum coin
		{ 5911, chance = 31.1 }, -- red piece of cloth
		{ 239, chance = 26.83, count = 5 }, -- great health potion
		{ 238, chance = 23.17, count = 5 }, -- great mana potion
		{ 3062, chance = 9.76 }, -- mind stone
		{ 7443, chance = 6.71, count = 2 }, -- bullseye potion
		{ 8043, chance = 4.88 }, -- focus cape
		{ 3049, chance = 4.88 }, -- stealth ring
		{ 11454, chance = 4.27 }, -- luminous orb
		{ 3728, chance = 3.6, count = 4 }, -- dark mushroom
		{ 7368, chance = 1.83, count = 7 }, -- assassin star
		{ 3007, chance = 1.83 }, -- crystal ring
		{ 3006, chance = 1.83 }, -- ring of the sky
		{ 3029, chance = 1.83, count = 5 }, -- small sapphire
		{ 12803, chance = 1.22 }, -- elemental spikes
		{ 2995, chance = 1.22 }, -- piggy bank
		{ 9045, chance = 1.22 }, -- royal tapestry
		{ 3079, chance = 0.61 }, -- boots of haste
		{ 9067, chance = 0.61 }, -- crystal of power
		{ 5741, chance = 0.61 }, -- skull helmet
		{ 8074, chance = 0.61 }, -- spellbook of mind control
	},

	resists = { physical = -25, energy = 100, fire = 100, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 50 } },
		{ "thunderstorm rune", damage = { 100, 200 }, chance = 35, range = 7 },
		{ element = "mana drain", damage = { 100, 200 }, chance = 15, range = 7 },
		{ leaves = "energy field", chance = 15, range = 7, radius = 2, missile = "energy", aim = "target" },
	},

	armor = 25, defense = 25,

	summons = {
		most = 1,
		{ "Golden Servant", chance = 50 },
	},
})
