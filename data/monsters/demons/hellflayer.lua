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
		{ 3031, chance = 79.2, count = 130 }, -- gold coin
		{ 3035, chance = 17.6, count = 9 }, -- platinum coin
		{ 6558, chance = 3.52, count = 3 }, -- flask of demonic blood
		{ 9058, chance = 1.144, count = 2 }, -- gold ingot
		{ 238, chance = 8.448, count = 2 }, -- great mana potion
		{ 7642, chance = 2.024, count = 2 }, -- great spirit potion
		{ 3033, chance = 1.76, count = 5 }, -- small amethyst
		{ 3028, chance = 0.792, count = 5 }, -- small diamond
		{ 3032, chance = 0.792, count = 5 }, -- small emerald
		{ 3030, chance = 1.76, count = 5 }, -- small ruby
		{ 9057, chance = 0.792, count = 5 }, -- small topaz
		{ 7643, chance = 4.664, count = 2 }, -- ultimate health potion
		{ 3019, chance = 0.88 }, -- demonbone amulet
		{ 6499, chance = 1.408 }, -- demonic essence
		{ 281, chance = 0.704 }, -- giant shimmering pearl (green)
		{ 3038, chance = 0.704 }, -- green gem
		{ 818, chance = 0.44 }, -- magma boots
		{ 821, chance = 1.056 }, -- magma legs
		{ 3414, chance = 0.308 }, -- mastermind shield
		{ 22729, chance = 0.704 }, -- pair of hellflayer horns
		{ 3039, chance = 0.44 }, -- red gem
		{ 22866, chance = 0.246 }, -- rift bow
		{ 22867, chance = 0.158 }, -- rift crossbow
		{ 5741, chance = 0.396 }, -- skull helmet
		{ 22727, chance = 0.176 }, -- rift lance
		{ 7413, chance = 0.792 }, -- titan axe
		{ 3360, chance = 0.66 }, -- golden armor
		{ 8074, chance = 0.792 }, -- spellbook of mind control
		{ 3340, chance = 0.352 }, -- heavy mace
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

	armor = 55, defense = 20, mitigation = 1.6,
	defenses = {
		{ heals = { 80, 95 }, chance = 10, effect = "blue magic" },
	},
})
