monster("Hellflayer", {
	health = 14000, experience = 11720, speed = 165,
	outfit = { look = 856 },
	corpse = 22784,

	bestiary = {
		number = 1198, class = "demon", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Grounds of Damnation, Grounds of Despair, Grounds of Destruction, Grounds of Fire, Grounds of Plague, Grounds of Undeath, Halls of Ascension and Hell Hub",
	},

	avoids = { "energy" },

	says = { "Your tainted soul belongs to us anyway!", "You should consider bargaining for your life!" },

	loot = {
		{ 3031, chance = 100, count = 200 }, -- gold coin
		{ 3035, chance = 100, count = 12 }, -- platinum coin
		{ 6558, chance = 29.2, count = 3 }, -- flask of demonic blood
		{ 6499, chance = 23.5 }, -- demonic essence
		{ 22729, chance = 22.4 }, -- pair of hellflayer horns
		{ 7642, chance = 19.4, count = 5 }, -- great spirit potion
		{ 238, chance = 19.3, count = 5 }, -- great mana potion
		{ 7643, chance = 17.4, count = 5 }, -- ultimate health potion
		{ 3033, chance = 12.2, count = 5 }, -- small amethyst
		{ 3032, chance = 11.6, count = 5 }, -- small emerald
		{ 3028, chance = 10.3, count = 5 }, -- small diamond
		{ 9058, chance = 9.6, count = 2 }, -- gold ingot
		{ 3030, chance = 9.5, count = 5 }, -- small ruby
		{ 9057, chance = 9.09, count = 5 }, -- small topaz
		{ 281, chance = 4.72 }, -- giant shimmering pearl (green)
		{ 3039, chance = 2.43 }, -- red gem
		{ "violet gem", chance = 1.81 },
		{ 22727, chance = 1.68 }, -- rift lance
		{ 818, chance = 1.52 }, -- magma boots
		{ 821, chance = 1.056 }, -- magma legs
		{ "rift shield", chance = 0.826 },
		{ 7413, chance = 0.792 }, -- titan axe
		{ 3038, chance = 0.704 }, -- green gem
		{ 22867, chance = 0.697 }, -- rift crossbow
		{ 3360, chance = 0.66 }, -- golden armor
		{ 5741, chance = 0.396 }, -- skull helmet
		{ 3414, chance = 0.308 }, -- mastermind shield
		{ 22866, chance = 0.246 }, -- rift bow
		{ 3019, chance = 0.171 }, -- demonbone amulet
		{ "magic plate armor", chance = 0.13 },
		{ 8074, chance = 0.0941 }, -- spellbook of mind control
		{ 3340, chance = 0.0539 }, -- heavy mace
	},

	resists = { energy = -5, earth = 20, fire = 70, ["life drain"] = 100, drown = 100, ice = 5, holy = -5, death = 25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 200, 869 }, over_time = { condition = "fire", total = 6, every = 9 } },
		{ element = "fire", damage = { 170, 300 }, chance = 15, range = 7, missile = "poison" },
		{ "choking fear drown", chance = 20 },
		{ element = "death", damage = { 250, 500 }, chance = 20, radius = 4, effect = "death area", missile = "sudden death", aim = "target" },
		{ element = "life drain", damage = { 50, 200 }, chance = 10, length = 8, effect = "purple energy" },
		{ element = "fire", damage = { 300, 550 }, chance = 10, radius = 1, effect = "fire attack", missile = "fire", aim = "target" },
		{ "warlock skill reducer", chance = 5, range = 5 },
		{ element = "physical", damage = { 300, 500 }, chance = 10, radius = 1, effect = "sleep", missile = "explosion", aim = "target" },
	},

	armor = 55, defense = 20, mitigation = 2.54,
	defenses = {
		{ heals = { 80, 95 }, chance = 10, effect = "blue magic" },
	},
})
