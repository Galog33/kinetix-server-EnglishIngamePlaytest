monster("Prince Drazzak", {
	description = "Prince Drazzak",
	health = 330000, experience = 210000, speed = 240,
	outfit = { look = 12, head = 77, body = 78, legs = 94, feet = 55 },
	race = "fire",
	corpse = 6068,
	reward_boss = true,

	retarget = { every = 2, chance = 25 },
	flees_below = 2000,

	says = { "All VOCATIONS must DIE!", "They used you fools to escape and they left ME behind!!??" },
	shouts = {
		"DIE!",
		"GET OVER HERE!",
		"CRUSH THEM ALL!",
		"VARIPHOR WILL RULE!",
		"NOT EVEN AEONS OF IMPRISONMENT WILL STOP ME!",
		"EVEN WITH ALL THAT TIME IN THE PRISON THAT WEAKENED ME, YOU ARE NO MATCH TO ME!",
		"THEY WILL ALL PAY!",
	},

	loot = {
		{ 20063 }, -- dream matter
		{ 20062, count = 2 }, -- cluster of solace
		{ 20264, chance = 93.75, count = 3 }, -- unrealized dream
		{ 6499, count = 2 }, -- demonic essence
		{ 5954, chance = 50 }, -- demon horn
		{ 3035, count = 50 }, -- platinum coin
		{ 7643, count = 100 }, -- ultimate health potion
		{ 7642, count = 100 }, -- great spirit potion
		{ 238, count = 100 }, -- great mana potion
		{ 20279, chance = 25 }, -- eye pod
		{ 20274, chance = 2.5 }, -- nightmare horn
		{ 20277, chance = 25 }, -- psychedelic tapestry
		{ 20278, chance = 25 }, -- demonic tapestry
		{ 5741, chance = 2.5 }, -- skull helmet
		{ 7417, chance = 2.5, unique = true }, -- runed sword
		{ 20276, chance = 7, unique = true }, -- dream warden mask
		{ 7418, chance = 1 }, -- nightmare blade
		{ 820, chance = 1 }, -- lightning boots
		{ 281, chance = 5 }, -- giant shimmering pearl (green)
		{ 282, chance = 5 }, -- giant shimmering pearl (brown)
	},

	resists = { physical = 35, energy = 35, earth = 35, fire = 35, ice = 35, holy = 35, death = 35 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", skill = 190, attack = 100 },
		{ element = "death", damage = { 1000, 3000 }, chance = 18, length = 8, spread = 3, effect = "death area" },
	},

	armor = 55, defense = 65,
	defenses = {
		{ heals = { 1500, 3000 }, chance = 15, effect = "red magic" },
	},
})
