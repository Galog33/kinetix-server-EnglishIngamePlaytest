local emperor = include("quests/emperor")

npc("Gate Guardian", {
	outfit = { look = 334 },
	still = true,
	messages = {
		greet = "Chhhhzzz. Ugly humanzzz! You better have a good reazzzon to be here!",
	},
}):answers({
	emperor.step({
		from = 13,
		also = { "pass" },
		says = "You want entranzzze to zzze zzzity?",
		yes = {
			text = "Mh, zzzezzze paperzzz zzzeem legit, I have orderzzz to let you pazzz. Zzzo be it.",
			reset = true,
			action = emperor.moves({ to = 22, sets = { Mission05 = 2 } }),
			travel = Position(33114, 31197, 7),
		},
	}),
})
