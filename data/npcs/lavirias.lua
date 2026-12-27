npc("Lavirias", {
	outfit = { look = 159, head = 19, body = 41, legs = 117, feet = 116 },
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
