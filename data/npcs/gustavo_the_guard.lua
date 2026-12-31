local newhaven = include("newhaven")

local GUARDIAN_RING, EXPERIENCE = 52732, 800

local function at(step)
	return function(player)
		return player:own():quest(newhaven.GOBLINS) == step
	end
end

-- ASSUMED(15.40): his outfit, and the words while the hunt goes on.
npc("Gustavo, the Guard", {
	outfit = { look = 131, head = 19, body = 19, legs = 19, feet = 19 },
	still = true,
	says = {
		"Hey there, young adventurer! Need a hint?",
		"Bloody goblins!",
		"Long live the king!",
		"Those bloody goblins are too close to the village for my liking.",
	},
	messages = {
		greet = "Those bloody {goblins} are too close to the village for my liking.",
		farewell = "Take care!",
		walkaway = "Take care!",
	},
	answers = {
		{
			"goblins",
			also = { "quest", "mission" },
			when = at(0),
			text = {
				"They call themselves the Muglex Clan. They may be small, but don't be fooled, they can be quite dangerous. You seem capable enough, though. ...",
				"Please take down twenty of these Muglex goblins. That should make life in the village safer again.",
			},
			action = function(player)
				player:own():set_quest(newhaven.GOBLINS, 1)
			end,
		},
		{
			"goblins",
			also = { "quest", "mission" },
			when = at(1),
			text = function(player)
				local killed = player:own():quest(newhaven.KILLED)
				return ("Please take down twenty of these Muglex goblins. There are still %d left."):format(newhaven.WANTED - killed)
			end,
		},
		{
			"goblins",
			also = { "quest", "mission" },
			when = at(2),
			text = {
				"You rendered a great favour to this village. Thank you! Now take this ring as a form of my gratitude, I'm sure it will aid you in combat. Oh, and if you did not talk to {Viola} yet, you should visit her. ...",
				"She might also have a small task for you. I've heard she's missing one of her books.",
			},
			action = function(player)
				local own = player:own()
				own:set_quest(newhaven.GOBLINS, 3)
				own:hand(GUARDIAN_RING, 1)
				own:gain_experience(EXPERIENCE)
			end,
		},
		{ "goblins", also = { "quest", "mission" }, text = "You rendered a great favour to this village. Thank you!" },
		{ "name", text = "My name is Gustavo." },
		{ "job", text = "I used to serve in Thais, but I volunteered to protect this village. I wonder how {Tim} is doing in the capital." },
		{
			"newhaven",
			text = {
				"Though it might not seem like it, our island once had a promising future ahead of it. Many workers came from abroad, looking for jobs in the mines and as helpers around the village.",
				"Anyway...",
			},
		},
		{ "island", text = "Being the only trained guard here on Newhaven makes things difficult sometimes. Fortunately for us, many young adventurers come to help with the ever growing danger from the goblins and the mines." },
		{ "thais", text = "Thais is our beautiful capital, ruled by our benevolent king Tibianus III." },
		{ "king", also = { "tibianus" }, text = "Tibianus III is our beloved king! He resides in the castle in the city of Thais." },
		{ "avriel", text = "Avriel runs a small shop here in the village. You can buy useful things there, but you can also sell things you no longer need. You will find his shop in the south of the village." },
		{ "anna", text = "She offers a passage to Targuna. You can find her at the ferry house." },
		{ "viola", text = "She's a well-read woman who knows a thing or two about magic and literature. She might have a small task for you. I've heard she's missing one of her books." },
		{ "flavius", text = "Flavius runs the small bank in this village. You can find him over there in his house." },
		{ "rosina", text = "She runs a guesthouse on the small island west of here. A very friendly woman." },
		{ "tim", text = "Tim is a good friend of mine. He works as a guard in the city of Thais." },
		{ "ben", text = "You're talking about the bear, aren't you? Yes, it's a long story. And one that I don't necessarily want to share with everyone. It's personal, you could say." },
		{ "banor", text = "Praise Banor! May the great warrior be with us!" },
		{
			"crunor",
			text = {
				"Crunor is the god of nature, trees, plants and fertility. He created all plants of Tibia after his own image. He is also called the Lord of The Trees and the Great Tree. ...",
				"Crunor also created the wolves in order to protect his forests against the orcs. There is a small shrine in his honour in the woods south of the village.",
			},
		},
		{ "spells", text = "I heard Viola gave up teaching spells, though maybe she might need your help with something else. She was talking about one of her books that went missing. If you're interested, she lives in the house south of the bank." },
		{ "bank", text = "You can find the bank right over there." },
		{ "shop", text = "Visit Avriel's shop to buy or sell wares. You can find him south of here." },
		{ "news", text = "I can give you some {hints} about Tibia, if you wish." },
		{
			"hint",
			text = {
				"If you seek more information, look at or click on objects near you, like wall signs, blackboards or books in book cases - many of them have useful information on Tibia or maybe even a quest you are doing. ...",
				"By the way, to receive more of my hints, just say {hint} again.",
			},
		},
		{ "tibia", text = "Tibia is the world we live in, my friend." },
	},
})
