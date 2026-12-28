local dreams = include("quests/threatened_dreams")
local errands = include("quests/errands")

local npcHandler = npc("Chief Grarkharok", {
	job = "trader",
	outfit = { look = 281 },
	says = {
		"Grarkharok's bestest troll tribe! Yeee, good name!",
		"Grarkharok make new tribe here! Me Chief now!",
		"Me like to throw rocks, me also like frogs! Yumyum!",
	},
	messages = {
		greet = "Me Chief Grarkharok! No do {nothing}!",
		farewell = "Grarkharok be {chief}!",
		walkaway = "Grarkharok be {chief}!",
	},
	answers = {
		{ "tribe", also = { "troll", "other" }, text = "Me tribe in production! Only need troll lady!" },
		{ "gold", also = { "crystal", "platinum", "money", "pay" }, text = "Me no nothing! Need all money to make Grarkharok tribe!" },
		{ "boom", text = "Grarkharok like BOOM, BOOM sound! Go mountain, push rock and BOOM!" },
		{ "bottom", also = { "butt" }, text = "Like it?? Hope troll lady also like it!" },
		{ "human", text = "Me no like human. Need quiet to make tribe! Only need troll lady!" },
		{ "chief", text = "Yeye, me stole chief club from Fragratosh, hrhrhrh! Now make me own tribe!" },
		{ "fragratosh", text = "Fragratosh stupid. He chief of me old tribe. No frogs, no snakes, no smashing humans withrocks. Booooooring tribe! Now me make own tribe!!" },
		{ "necklace", also = { "do", "reason", "why" }, text = "Grarkharok no listen to talk of stinky human! Lalalalalala! Like song? Grarkharok made!" },
		{ "destroy", text = "You have what want! Go go, find lady so be Grarkharok tribe!!" },
		{ "name", also = { "grarkharok" }, text = "Me be Grarkharok!!" },
		{ "gurak cha rak", text = "You say troll speak!! Hmmm, sound like south tribe! You know Ingortrak ?? He chief of big tribe in jungle! Good chief he is!" },
		{ "item", text = "I Tem?!?!? No know! Maybe YOU Tem?" },
		{ "job", also = { "nothing" }, text = "Me be Grarkharok. No me name Job!" },
		{ "tibia", text = "Tribe Grarkharok will rules Tibia! Me only need troll lady, then start tribe!" },
		{ "mission", also = { "quest" }, text = "Grarkharok destroy human cave down hill! Human away, my mission done,hrhrhrhrhr!" },
	},
})

local SABOTAGE = "U8_2.TrollSabotageQuest.Questline"
local BIG_WORDS = "Hrhrhrhr! Me no fear of human! Me Chief Grarkharok!!"
local ANGRY = "Grarkharok angry now!! Want throw rock on human cave down hill again!"
local BURP = "Gimme gimme! Yumyumyum! <BUUUURP>."

npcHandler:answers({
	dreams.animals.step({
		from = 12, word = "cloak", also = { "feather", "swan", "maiden" },
		says = "Hahaha! Grarkharok take cloak from pretty girl. Then ... girl is swan. Grarkharok wants eat but flies away. Grarkharok not understand. Not need cloak, too many feathers. Give cloak to To ... Ta ... Tereban in Edron. Getting shiny coins and meat.",
	}),
	{
		"cloak", also = { "feather", "swan", "maiden" }, reset = true,
		text = "Grarkharok already say everything! Not want talk! Go away!",
	},
	{
		"kill", also = { "hurt", "pain" }, text = BIG_WORDS,
		when = function(player) return player:own():quest(SABOTAGE) == 1 end,
		answers = {
			{
				"lady", also = { "queen", "woman", "cave", "house" }, text = "You help?? Human know troll lady for Grarkharok??",
				yes = {
					text = "What name of troll lady??",
					answers = {
						{
							"", reset = true, -- whatever the name
							text = "|PLAYERNAME|?!? Sound good! Bring troll lady to Grarkharok!! Here, give troll lady! Take take! Bring lady to Grarkharok for make tribe!! Now GO!",
							action = function(player)
								player:own():set_quest(SABOTAGE, 2)
								player:own():hand(7754, 1)
							end,
						},
					},
				},
			},
		},
	},
	{ "kill", also = { "hurt", "pain" }, text = BIG_WORDS },
	{
		"lady", also = { "queen", "woman", "cave", "house" },
		text = "Found lady for Grarkharok?!? Must be good-looking, hairy lady, yknow! Go find!!",
	},
	{
		"frog", text = "Have dead frog for Grarkharok??",
		answers = errands.deal({
			takes = { { 5934, 1 } }, thanks = BURP, refuses = ANGRY,
			missing = "You no have dead frog! Bring dead frog!!! Grarkharok hungry!!",
		}),
	},
	{
		"snake", text = "Have tasty snake for Grarkharok??",
		answers = errands.deal({
			takes = { { 3998, 1 } }, thanks = BURP, refuses = ANGRY,
			missing = "You no have tasty snake! Bring tasty snake!!! Grarkharok hungry!!",
		}),
	},
})
