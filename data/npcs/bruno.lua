npc("Bruno", {
	job = "trader",
	outfit = { look = 128, head = 94, body = 66, legs = 114, feet = 95 },
	shop = {
		{ "fish", id = 3578, buy = 5 },
	},
	messages = {
		greet = "Ahoi, |PLAYERNAME|. You want to buy some fresh fish?",
		farewell = "Good bye and come again!",
		trade = "Buy all the fish you want. It's fresh and healthy, promised.",
	},
	answers = {
		{ "offer", text = "Well, I sell freshly caught fish. You like some? Of course, you can buy more than one at once. *grin* Just ask me for a {trade}." },
		{ "buy", text = "Well, I sell freshly caught fish. You like some? Of course, you can buy more than one at once. *grin* Just ask me for a {trade}." },
		{ "fish", text = "Well, I sell freshly caught fish. You like some? Of course, you can buy more than one at once. *grin* Just ask me for a {trade}." },
		{ "name", text = "My name is Bruno." },
		{ "job", text = "My job is to catch fish and to sell them here." },
		{ "marlene", text = "Ah yes, my lovely wife. God forgive her, but she can't stop talking. So my work is a great rest for my poor ears. *laughs loudly*" },
		{ "graubart", text = "I like this old salt. I learned much from him. Whatever. You like some fish? *grin*" },
		-- Dialogue keywords the NPC answers on the official server
		{ "aneus", text = "Hmm, I don't know him very well. But he has a very nice story to tell." },
	},
})
