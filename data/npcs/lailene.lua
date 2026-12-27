npc("Lailene", {
	outfit = { look = 279, head = 114, body = 94, legs = 113, feet = 114 },
	shop = {
		{ "batwing hat", sell = 8000 },
		{ "ethno coat", buy = 750, sell = 200 },
		{ "focus cape", sell = 6000 },
		{ "jade hat", sell = 9000 },
		{ "magicians robe", id = 7991, buy = 450 },
		{ "spellweavers rob", id = 10438, sell = 12000 },
		{ "spirit cloak", buy = 1000, sell = 350 },
		{ "zaoan robe", id = 10439, sell = 12000 },
	},
	messages = {
		greet = "What do you want in my magical robe store? I doubt I have anything that's of interest to you.",
		farewell = "See ya, |PLAYERNAME|.",
		walkaway = "See ya, |PLAYERNAME|.",
		trade = "Here.",
	},
	answers = {
		{ "brotherhood of bones", text = "... what?! Uh - no, no. Of course I wouldn't have anything to do with... them." },
	},
})
