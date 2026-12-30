monster("Omrafir", {
	description = "Omrafir",
	health = 322000, experience = 50000, speed = 240,
	outfit = { look = 12, head = 78, body = 3, legs = 79, feet = 79 },
	race = "fire",
	corpse = 6068,
	reward_boss = true,

	boss = { number = 1011, rank = "nemesis" },

	retarget = { every = 2, chance = 25 },

	shouts = {
		"FIRST I'LL OBLITERATE YOU THEN I BURN THIS PRISON DOWN!!",
		"I'M TOO HOT FOR YOU TO HANDLE!",
		"FREEDOM FOR THE PRINCES!",
		"OMRAFIR INHALES DEEPLY!",
		"OMRAFIR BREATHES INFERNAL FIRE",
		"THE POWER OF HIS INTERNAL FIRE RENEWS OMRAFIR!",
		"I WILL RULE WHEN THE NEW ORDER IS ESTABLISHED!",
		"INFERNATIL! COME HERE AND FIGHT ME YOU COWARD!",
	},

	loot = {
		{ 6499, chance = 812.5, count = 4 }, -- demonic essence
		{ 5954 }, -- demon horn
		{ 20274, unique = true }, -- nightmare horn
		{ 3035, chance = 93.75, count = 20 }, -- platinum coin
		{ 20063, chance = 81.25, count = 2 }, -- dream matter
		{ 20264, chance = 81.25, count = 3 }, -- unrealized dream
		{ 20062, chance = 62.5, count = 4 }, -- cluster of solace
		{ 7642, chance = 56.25, count = 8 }, -- great spirit potion
		{ 16125, chance = 43.75, count = 3 }, -- cyan crystal fragment
		{ 281, chance = 43.75 }, -- giant shimmering pearl (green)
		{ 282, chance = 43.75 }, -- giant shimmering pearl (brown)
		{ 16119, chance = 37.5, count = 5 }, -- blue crystal shard
		{ 16127, chance = 37.5, count = 3 }, -- green crystal fragment
		{ 7643, chance = 31.25, count = 8 }, -- ultimate health potion
		{ 3031, chance = 18.75, count = 100 }, -- gold coin
		{ 16121, chance = 18.75, count = 5 }, -- green crystal shard
		{ 3038, chance = 18.75 }, -- green gem
		{ 825, chance = 18.75 }, -- lightning robe
		{ 16120, chance = 18.75, count = 5 }, -- violet crystal shard
		{ 820, chance = 12.5 }, -- lightning boots
		{ 20282, chance = 12.5 }, -- nightmare hook
		{ 20278, chance = 6.25 }, -- demonic tapestry
		{ 238, chance = 6.25, count = 8 }, -- great mana potion
		{ 20277, chance = 6.25 }, -- psychedelic tapestry
		{ 16126, chance = 6.25, count = 3 }, -- red crystal fragment
		{ 3098, chance = 6.25 }, -- ring of healing
		{ 5741, chance = 6.25 }, -- skull helmet
		{ 3554, chance = 6.25 }, -- steel boots
		{ 20276, chance = 3.25, unique = true }, -- dream warden mask
		{ 20279, chance = 2.5 }, -- eye pod
		{ "noble axe", chance = 1.4 }, -- ASSUMED(15.40): the chance
		{ "crystalline armor", chance = 0.79 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 50, energy = 50, earth = 50, fire = 100, ice = 50, holy = 50, death = 50 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", skill = 392, attack = 500 },
		{ "omrafir wave", damage = { 500, 1000 }, chance = 17 },
		{ "omrafir beam", damage = { 7000, 10000 }, chance = 15 },
		{ element = "fire", damage = { 1000, 3000 }, chance = 15, length = 10, spread = 3, effect = "fire attack" },
		{ element = "fire", damage = { 200, 400 }, chance = 20, radius = 3, effect = "red magic" },
		{ element = "fire", damage = { 150, 300 }, chance = 19, radius = 4, effect = "explosion hit" },
		{ element = "fire", damage = 0, chance = 15, radius = 1, effect = "burning", missile = "fire", aim = "target" },
		{ leaves = "fire field", chance = 12, radius = 3, effect = "fire attack", missile = "fire", aim = "target" },
	},

	armor = 155, defense = 165,
	defenses = {
		{ heals = { 440, 800 }, chance = 22 },
		{ "omrafir summon", chance = 50 },
		{ "omrafir healing 2", chance = 20 },
	},
})
