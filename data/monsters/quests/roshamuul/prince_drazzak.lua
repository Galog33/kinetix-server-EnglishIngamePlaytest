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
		{ 6499, count = 2 }, -- demonic essence
		{ 3035, count = 50 }, -- platinum coin
		{ 7643, count = 100 }, -- ultimate health potion
		{ 7642, count = 100 }, -- great spirit potion
		{ 238, count = 100 }, -- great mana potion
		{ 20264, chance = 93.75, count = 3 }, -- unrealized dream
		{ "gold coin", chance = 75, count = { 100, 100 } }, -- ASSUMED(15.40): the chance
		{ 5954, chance = 50 }, -- demon horn
		{ 20279, chance = 25 }, -- eye pod
		{ 20277, chance = 25 }, -- psychedelic tapestry
		{ 20278, chance = 25 }, -- demonic tapestry
		{ "spellbook of dark mysteries", chance = 18 }, -- ASSUMED(15.40): the chance
		{ "red crystal fragment", chance = 7.6 }, -- ASSUMED(15.40): the chance
		{ 20276, chance = 7, unique = true }, -- dream warden mask
		{ "green crystal shard", chance = 6.2, count = { 5, 5 } }, -- ASSUMED(15.40): the chance
		{ "cyan crystal fragment", chance = 6 }, -- ASSUMED(15.40): the chance
		{ "blue crystal shard", chance = 5.7, count = { 5, 5 } }, -- ASSUMED(15.40): the chance
		{ "violet crystal shard", chance = 5.6, count = { 5, 5 } }, -- ASSUMED(15.40): the chance
		{ "green gem", chance = 5 }, -- ASSUMED(15.40): the chance
		{ 281, chance = 5 }, -- giant shimmering pearl (green)
		{ 282, chance = 5 }, -- giant shimmering pearl (brown)
		{ "green crystal fragment", chance = 4.8 }, -- ASSUMED(15.40): the chance
		{ 3098, chance = 3 }, -- ring of healing. ASSUMED(15.40): the chance
		{ 20274, chance = 2.5 }, -- nightmare horn
		{ 5741, chance = 2.5 }, -- skull helmet
		{ 7417, chance = 2.5, unique = true }, -- runed sword
		{ "executioner", chance = 1.6 }, -- ASSUMED(15.40): the chance
		{ "noble axe", chance = 1.4 }, -- ASSUMED(15.40): the chance
		{ "lightning robe", chance = 1 }, -- ASSUMED(15.40): the chance
		{ 7418, chance = 1 }, -- nightmare blade
		{ 820, chance = 1 }, -- lightning boots
		{ "steel boots", chance = 0.91 }, -- ASSUMED(15.40): the chance
		{ "abyss hammer", chance = 0.8 }, -- ASSUMED(15.40): the chance
		{ "crystalline armor", chance = 0.79 }, -- ASSUMED(15.40): the chance
		{ "crown armor", chance = 0.77 }, -- ASSUMED(15.40): the chance
		{ "demonbone amulet", chance = 0.68 }, -- ASSUMED(15.40): the chance
		{ "demonwing axe", chance = 0.38 }, -- ASSUMED(15.40): the chance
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
