npc("Graubart", {
	job = "sailor",
	outfit = { look = 128, head = 25, body = 107, legs = 57, feet = 114 },
	messages = {
		farewell = "Good bye and don't forget me!",
		greet = "Ahoi, young man |PLAYERNAME|. Looking for work on my ship?",
	},
	answers = {
		{ "name", text = "My name is Graubart, captain of the great SeaHawk!" },
		{ "ship", text = "Ah, my whole proud: My ship named SeaHawk. We rode out so many stormy nights together. I think I couldn't live without it." },
		{ "seahawk", text = "Ah, my whole proud: My ship named SeaHawk. We rode out so many stormy nights together. I think I couldn't live without it." },
		{ "job", text = "I'm a merchant. I sail all over the world with my ship and trade with many different races!" },
		{ "merchant", text = "A merchant is someone who trades goods with other people and tries to make a little profit. *laughs*" },
		{ "trade", text = "I trade nearly everything, for example weapons, food, water, and even magic runes." },
		{ "races", text = "You know; elves, dwarfs, lizardmen, minotaurs and many others." },
		{ "water", text = "Sorry, sold out." },
		{ "marlene", text = "Pssst. Marlene is not near right now...? You know... she is a lovely woman, but she talks too much! So I always try to keep distance from her because she can't stop talking." },
		{ "bruno", text = "Bruno is one of the best sailors I know. He is nearly as good as me. *laughs loudly*" },
		-- Dialogue keywords the NPC answers on the official server
		{ "work", text = "I'm sorry, but it is too dangerous nowadays. Too many storms out there. Too dangerous for the ship. Come back in some months and we will see." },
		{ "aneus", text = "Hmm, I don't know him very well. But he has a very nice story to tell." },
		{ "food", text = "Sorry, sold out. Ask Bruno." },
	},
})
