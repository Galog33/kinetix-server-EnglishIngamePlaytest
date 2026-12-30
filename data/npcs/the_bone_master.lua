local orders = include("quests/dream_orders")

local npcHandler = npc("The Bone Master", {
	job = "trader",
	outfit = { look = 145, addons = 2 },
	shop = {
		{ "demonic essence", sell = 1000 },
		{ "soul orb", sell = 25 },
	},
	messages = {
		greet = "Welcome to my little realm.",
		farewell = "We will meet again.",
	},
})

npcHandler:answers(orders.answers(orders.brotherhood, {
	offers = {
		"The Brotherhood of Bones has suffered greatly in the past, but we did survive as we always will ...",
		"You have proven resourceful by beating the silly riddles the Nightmare Knights set up to test their candidates ...",
		"It's an amusing thought that after passing their test you might choose to join the ranks of their sworn enemies ...",
		"For the irony of this I ask you, |PLAYERNAME|: Do you want to join the Brotherhood of Bones?",
	},
	warns = {
		"But know that your decision will be irrevocable. You will abandon the opportunity to join any order whose doctrine is in contrast to our own ...",
		"Do you still want to join the Brotherhood?",
	},
	begins = {
		"Welcome to the Brotherhood! From now on you will walk the path of Bones. A life full of promises and power has just been offered to you ...",
		"Take it, if you are up to that challenge ... or perish in agony if you deserve this fate ...",
		"You can always ask me about your current rank and about the privileges the ranks grant to those who hold them.",
	},
	joined = "Bone Brother",
	highest = "Dread Lord",
	ranks = { "Hyaena", "Death Dealer", "Dread Lord" },
	shield = 6432,
}))
