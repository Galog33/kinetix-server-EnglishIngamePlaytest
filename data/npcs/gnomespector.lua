local bigfoots = include("quests/bigfoots")

npc("Gnomespector", {
	outfit = { look = 493, head = 59, body = 59, legs = 59, feet = 58 },
	messages = {
		greet = "Hello fearless {recruit}.",
	},
}):answers({
	bigfoots.step({
		word = "recruit",
		from = 6,
		says = {
			"Your examination is quite easy. Just step through the green crystal {apparatus} in the south! We will examine you with what we call g-rays. Where g stands for gnome of course ...",
			"Afterwards walk up to Gnomedix for your ear examination.",
		},
		to = 8,
	}),
	{ "apparatus", text = "Don't be afraid. It won't hurt! Just step in!" },
})
