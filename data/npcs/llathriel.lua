npc("Llathriel", {
	outfit = { look = 63 },
	messages = {
		farewell = "Good bye!",
	},
	answers = {
		-- Greeting message
		{ "ashari", text = "Greetings, |PLAYERNAME|.", greets = true },
		--Farewell message
		{ "asgha thrazi", text = "Goodbye, |PLAYERNAME|.", parts = true },
	},
})
