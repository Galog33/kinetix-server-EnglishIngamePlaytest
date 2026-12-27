monster("Cobra Assassin", {
	health = 8200, experience = 6980, speed = 140,
	outfit = { look = 1217, head = 2, body = 2, legs = 77, feet = 19, addons = 1 },
	corpse = 31547,

	bestiary = {
		number = 1775, class = "human", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Cobra Bastion.",
	},

	prefers = { nearest = 100 },

	says = {
		"Hey, maybe you want to strike a deal... no?",
		"Stand and deliver! Your money... AND your life actually!",
		"You will not leave this place breathing!",
	},

	loot = {
		{ "platinum coin", count = 3 },
		{ "knife", chance = 10.5 },
		{ "cobra crest", chance = 7.75 },
		{ 3307, chance = 7.75 }, -- scimitar
		{ "protection amulet", chance = 7.5 },
		{ "heavy machete", chance = 6.5 },
		{ "bone sword", chance = 5 },
		{ "machete", chance = 2.25 },
		{ "carlin sword", chance = 2.25 },
		{ 23533, chance = 1.69 }, -- ring of red plasma
	},

	resists = { physical = 20, earth = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ "wave t", damage = { 300, 380 }, chance = 10 },
		{ element = "physical", damage = { 300, 500 }, chance = 15, radius = 4, effect = "explosion hit" },
		{ element = "physical", damage = { 300, 500 }, chance = 12, length = 5, effect = "blocked hit" },
	},

	armor = 81, defense = 81, mitigation = 2.22,

	on_spawn = function(monster)
		monster:handleCobraOnSpawn()
	end,
})
