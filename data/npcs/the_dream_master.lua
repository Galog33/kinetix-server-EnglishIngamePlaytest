local orders = include("quests/dream_orders")

local npcHandler = npc("The Dream Master", {
	job = "trader",
	outfit = { look = 130, head = 19, body = 39, legs = 20, feet = 58 },
	shop = {
		{ "demonic essence", sell = 1000 },
		{ "soul orb", sell = 25 },
	},
	messages = {
		greet = "Be greeted, visitor.",
		farewell = "Good bye. May the gods watch over your path.",
	},
})

npcHandler:answers(orders.answers(orders.nightmare, {
	offers = {
		"The Nightmare Knights are almost extinct now, and as far as I know I am the only teacher that is left. But you might be right and its time to accept new disciples ...",
		"After all you have passed the Dream Challenge to reach this place, which used to be the process of initiation in the past...",
		"So I ask you: do you wish to become a member of the ancient order of the Nightmare Knights, |PLAYERNAME|?",
	},
	warns = {
		"Please know that your decision is irrevocable. You will abandon the opportunity to join any order whose doctrine is in contrast to our own ...",
		"Do you still want to join our order?",
	},
	begins = {
		"So I welcome you as the latest member of the order of the Nightmare Knights. You entered this place as a stranger, but you will leave this place as a friend ...",
		"You can always ask me about your current rank and about the privileges the ranks grant to those who hold them.",
	},
	joined = "Nightmare Knight",
	highest = "Lord Protector",
	ranks = { "Initiate", "Dreamer", "Lord Protector" },
	shield = 6390,
}))
