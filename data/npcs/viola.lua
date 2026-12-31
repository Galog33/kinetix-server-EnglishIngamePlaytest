local newhaven = include("newhaven")

local BOOK_OF_WISDOM, SCARF, EXPERIENCE = 51977, 3572, 800

local function at(step)
	return function(player)
		return player:own():quest(newhaven.BOOK) == step
	end
end

-- She teaches no spells since 15.22.
-- ASSUMED(15.40): her outfit, and the words without the book or after a "no".
npc("Viola", {
	outfit = { look = 138, head = 78, body = 90, legs = 90, feet = 115 },
	still = true,
	says = { "Greetings, adventurer!", "How may I help you today?" },
	messages = {
		greet = "Welcome |PLAYERNAME|! Are you here for new {wisdom} or do you have time for a {mission}?",
		farewell = "Goodbye and take care.",
		walkaway = "Goodbye and take care.",
	},
	answers = {
		{
			"mission",
			also = { "book", "quest" },
			when = at(0),
			text = "I've been looking for a lost book, could you help me find it? You're getting rewarded for your troubles, obviously.",
			yes = {
				text = "Thank you, I saw a ghost take it. I'm certain it disappeared into the mines. You will likely find it at the north-east part of the island.",
				reset = true,
				action = function(player)
					player:own():set_quest(newhaven.BOOK, 1)
				end,
			},
			no = "Goodbye and take care.",
		},
		{
			"mission",
			also = { "book", "quest" },
			when = at(1),
			text = "Glad to see you're back. Did you find my book by any chance?",
			answers = {
				{
					"yes",
					text = "Thank you for bringing back my book. Take my scarf as your reward! Although it doesn't look like much, I'm sure it will help in future combat.",
					reset = true,
					when = function(player)
						return player:own():carries(BOOK_OF_WISDOM) >= 1
					end,
					action = function(player)
						local own = player:own()
						own:take(BOOK_OF_WISDOM, 1)
						own:set_quest(newhaven.BOOK, 2)
						own:hand(SCARF, 1)
						own:gain_experience(EXPERIENCE)
					end,
				},
				{ "yes", text = "You do not have it with you. You will likely find it at the north-east part of the island.", reset = true },
				{ "no", text = "You will likely find it at the north-east part of the island.", reset = true },
			},
		},
		{ "mission", also = { "book", "quest" }, text = "Thank you for finding my book, now I can finally get back to reading more about magic." },
		{ "name", text = "My name is Viola. How can I help you?" },
		{ "wisdom", text = "I was fortunate enough to receive a good education, I especially enjoy reading books about restoration, illusion and alteration." },
		{
			"job",
			text = {
				"I used to teach new spells to young adventurers like you, |PLAYERNAME|. My knowledge in several different fields made it possible for me to teach spells to every vocation. But these days I'm focusing more on reading, on that note...",
				"One of my favorite {books} has gone missing.",
			},
		},
		{ "sell", text = "I'm sorry to disappoint you, only Avriel is buying goods from your adventures." },
		{ "boat", text = "The only boat that connects us to the island Targuna is owned by Anna. Her house is east of mine and has a super fancy door, I'm sure that you can't unsee it." },
		{ "time", text = "It's exactly |TIME|." },
		{ "newhaven", also = { "island" }, text = "Our little island once had a strong economy based on the mines. Lots of workers came from overseas to work here. I still remember that beautiful harbour we had here, good old times." },
		{ "mainland", text = "The mainland with its capital Thais" },
		{ "thais", text = "A good friend of mine used to live there, such a beautiful city. I always enjoyed my stay at Kingsday tho', can't recommend it enough." },
		{ "king", text = "The king's castle is in Thais, make sure to visit it someday." },
		{ "shop", text = "You can find the shop just east of here. Avriel will get you going with everything you need." },
		{ "bank", text = "The bank can be found just north of us. Flavius will take care of all your financial needs." },
		{ "guard", text = "Gustavo serves as our guard, keeping us safe from the northern part of the island. It can get pretty dangerous there, take care if you ever find yourself there." },
		{ "danger", text = "Those {muglex} have been terrorising our little village for a while now, maybe you could talk to Gustavo. I bet he knows more about them." },
		{ "muglex", text = "These little green goblins once arrived with ships, ever since our village has been under constant attack. Fortunately the wooden walls and Gustavo are keeping the danger out." },
		{
			"learn",
			also = { "teach", "spell" },
			text = {
				"Unfortunately here's nothing left to learn here. I gave up teaching spells some time ago. You will be fine, I'm sure!",
				"I could use some assistens with another matter, if you're interested. One of my favorite {books} has gone missing.",
			},
		},
		{ "knowledge", text = "My mother always told me, knowledge is power. I guess that's why it became such an important part of my life." },
		{ "mines", text = "These mines were once a thriving force for workers and investors alike, ever since the last ores have been mined, these trenches have been abandoned for good." },
		{ "hint", text = "Always eat as much food as possible. This way, you'll regenerate health points for a longer period of time." },
		{ "tibianus", text = "He's been ruling over Tibia for quite some time now, may he take good care of us for years to come!" },
		{ "anna", text = "Anna always enjoyed the thrill of the open sea. She often supplies Avriels shop with goods for all of us. Then you're ready to leave I suggest talking to her." },
		{ "avriel", text = "Avriel takes care of our little shop just west from my house. When you're looking for supplies or want to sell stuff, you should talk to him." },
		{ "flavius", text = "Flavius is the banker on our island. When you need any financial advice, you will find him just north of my house." },
		{ "gustavo", text = "Ahh, yes my dearest Gustavo. He's the guard of our little village protecting us from the muglex. If you're interested in helping, you should talk to him." },
		{ "rosina", text = "Rosina is well known for her positive attitude and even more for her great guesthouse on a small island west of Newhaven." },
		{ "viola", text = "Yes?" },
		{ "tim", text = "He once visited over from Thais, I heard Gustavo and him are good friends." },
	},
})
