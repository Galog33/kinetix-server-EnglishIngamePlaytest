local bigfoots = include("quests/bigfoots")

npc("Gnomewart", {
	outfit = { look = 493, head = 41, body = 100, legs = 100, feet = 95 },
	messages = {
		greet = "Oh! Hi there! I guess you are here for the {endurance} test!",
	},
}):answers({
	bigfoots.step({
		word = "endurance",
		from = { 0, 14 },
		says = "Your endurance will be tested here when the time comes. For the moment please continue with the other phases of your recruitment.",
	}),
	bigfoots.step({
		word = "endurance",
		from = 15,
		says = {
			"Ah, the test is a piece of mushroomcake! Just take the teleporter over there in the south and follow the hallway. ...",
			"You'll need to run quite a bit. It is important that you don't give up! Just keep running and running and running and ... I guess you got the idea. ...",
			"At the end of the hallway you'll find a teleporter. Step on it and you are done! I'm sure you'll do a true gnomerun! Afterwards talk to me.",
		},
		to = 17,
	}),
	bigfoots.step({
		word = "endurance",
		from = 17,
		says = "Just take the teleporter over there to the south and follow the hallway. At the end of the hallway you'll find a teleporter. Step on it and you are done!",
	}),
	bigfoots.step({
		word = "endurance",
		from = 18,
		says = "You have passed the test and are ready to create your soul melody. Talk to Gnomelvis in the east about it.",
		to = 19,
	}),
	{ "endurance", text = "You have passed the test. If you consider what huge feet you have to move it's quite impressive." },
})
