npc("Dane", {
	outfit = { look = 136, head = 79, body = 97, legs = 86, feet = 96 },
	shop = {
		{ "bottle of lemonade", id = 2875, buy = 12, count = 12 },
		{ "bottle of milk", id = 2875, buy = 4, count = 9 },
		{ "bottle of water", id = 2875, buy = 2, count = 1 },
	},
	messages = {
		greet = "Welcome to the wave cellar, |PLAYERNAME|.",
		farewell = "Please come back from time to time.",
	},
	answers = {
		{ "job", text = "I am the owner of this place of relaxation." },
		{ "wave cellar", text = "It's pretty, isn't it?" },
		{ "name", text = "I am Dane." },
		{ "time", text = "It is exactly |TIME|." },
		{ "offer", text = "I can offer you milk, water, and lemonade." },
		{ "alcohol", text = "Alcohol makes people too aggressive. We don't need such stuff in Carlin." },
		{ "beer", text = "Alcohol makes people too aggressive. We don't need such stuff in Carlin." },
		{ "wine", text = "Alcohol makes people too aggressive. We don't need such stuff in Carlin." },
	},
})
