-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Chikhaton.
monster("Devovorga", {
	description = "Devovorga",
	health = 500000, experience = 65000, speed = 110,
	outfit = { look = 354 },
	corpse = 11319,
	prey = false,

	boss = { number = 645, rank = "nemesis" },

	says = {
		"Slurp!",
		"See how weak you are?",
		"I tried to save you, but there's no use.",
		"My soul, power, hatred, knowledge and fury are far away.",
		"Now you made me mad.",
		"THE SEVEN? THEY WERE NOT ABLE TO CONTROL ME!",
		"BRING IT! WE END THIS HERE!",
		"YOU WILL ALL DIE - ONE WAY OR THE OTHER.",
		"PEREAT MUNDUS!",
		"You can't kill me anyway - just give up and let the unavoidable happen.",
		"Join me and together we can reign a new and cleansed world!",
		"I'm not evil. You don't need to fight me.",
		"It's still time to change your mind.",
		"I've been sent from the depths to purify this world.",
		"I would never lie to you. Leave me in peace and we will all live.",
		"The day of my ascension has come! Let's celebrate it together!",
		"Please reconsider and just don't fight me.",
		"I don't want to hurt you but you're leaving me no choice!",
	},

	resists = { physical = 50, energy = -10, earth = 20, fire = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 3000 } },
		{ element = "life drain", damage = { 0, 1000 }, chance = 18, length = 8, effect = "blood" },
		{ element = "earth", damage = { 0, 4000 }, chance = 10, radius = 7, effect = "big plants" },
	},

	armor = 35, defense = 35,
	defenses = {
		{ heals = { 5000, 23000 }, chance = 15, effect = "blue magic" },
	},
})
