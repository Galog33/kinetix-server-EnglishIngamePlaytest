local farmine = include("quests/farmine")

local BABY_ROTWORM = 10026

npc("Humgolf", {
	job = "trader",
	outfit = { look = 69 },
	shop = {
		{ "dead rat", id = 3994, sell = 2 },
		{ "ham", id = 3582, sell = 4 },
		{ "meat", sell = 2 },
		{ "tentacle piece", sell = 5000 },
	},
	messages = {
		greet = "|PLAYERNAME|, good day .. or night, whatever.",
	},
}):answers(farmine.negotiation({
	name = "Humgolf",
	bribe = BABY_ROTWORM,
	opens = "Bah, Farmine here, Farmine there. Is there nothing else than Farmine to talk about these days? Hrmpf, whatever. So what do you want?",
	wins = {
		flatter = "Yeah, of course they can't do without my worms. Mining and worms go hand in hand. Well, in the case of the worms it is only an imaginary hand of course. I'll send them some of my finest worms.",
		threaten = "Hah! Now you talk like a dwarf! That's the spirit! Of course you can have some of my worms. I'll send a bunch to Farmine as soon as possible.",
	},
	fails = {
		impress = "It takes more to impress a dwarf. A lot more.",
		bluff = "Some of my relatives are working there and you dare to tell me such a lie? Your tongue is good for nothing but worm food.",
	},
	angry = "You are here to apologise? Have you got anything that would make me reconsider my decision never to talk to you again about this subject?",
	again = "Uh, how cute! Look how he's snapping for my fingers! You really know how to make an old dwarf happy! Well, so let's try again. Why do you think I should send my precious worms to Farmine?",
}))
