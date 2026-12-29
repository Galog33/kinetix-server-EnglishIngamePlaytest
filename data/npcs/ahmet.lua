local dreams = include("quests/threatened_dreams")
local errands = include("quests/errands")

local npcHandler = npc("Ahmet", {
	outfit = { look = 130, head = 57, body = 116, legs = 97, feet = 114 },
	shop = {
		{ "basket", buy = 6 },
		{ "bottle", buy = 3 },
		{ "bucket", buy = 4 },
		{ "candelabrum", id = 2912, buy = 8 },
		{ "candlestick", buy = 2 },
		{ "closed trap", buy = 280, sell = 75 },
		{ "crowbar", buy = 260, sell = 50 },
		{ "crusher", buy = 500 },
		{ "cup", buy = 2 },
		{ "deed of ownership", buy = 1000 },
		{ "document", id = 2818, buy = 12 },
		{ "fishing rod", buy = 150, sell = 40 },
		{ "golden backpack", buy = 10 },
		{ "golden bag", buy = 4 },
		{ "hand auger", buy = 25 },
		{ "machete", buy = 35, sell = 6 },
		{ "net", id = 31489, buy = 50 },
		{ "parchment", id = 2817, buy = 8 },
		{ "pick", buy = 50, sell = 15 },
		{ "plate", buy = 6 },
		{ "present", id = 2856, buy = 10 },
		{ "rope", buy = 50, sell = 15 },
		{ "scroll", id = 2815, buy = 5 },
		{ "scythe", buy = 50, sell = 10 },
		{ "shovel", buy = 50, sell = 8 },
		{ "torch", buy = 2 },
		{ "vial of oil", id = 2874, buy = 20, count = 7 },
		{ "vial of water", id = 2874, buy = 20, count = 1 },
		{ "watch", buy = 20, sell = 6 },
		{ "waterskin of water", id = 2901, buy = 40, count = 1 },
		{ "wooden hammer", sell = 15 },
		{ "worm", buy = 1 },
	},
	messages = {
		greet = "Be mourned pilgrim in flesh. I'm selling general goods. Just ask me for a {trade}.",
	},
})

local GUILD = "U8_2.TheThievesGuildQuest."
local DOCUMENTS, STOLEN_BAG = GUILD .. "Mission04", GUILD .. "StealFromThieves"
local OLD_BOOK, NEW_BOOK = 25235, 25239

local function at(quest, first, last)
	return function(player)
		local value = player:own():quest(quest)
		return value >= first and value <= (last or first)
	end
end

local function sets(quest, value)
	return function(player)
		player:own():set_quest(quest, value)
	end
end

local FRIEND = {
	"You need some forged documents? But I will only forge something for a friend. ...",
	"The nomads at the northern oasis killed someone dear to me. Go and kill at least one of them, then we talk about your document.",
}

npcHandler:answers({
	-- The forged documents of the Thieves Guild.
	{ "documents", when = at(DOCUMENTS, 2), text = FRIEND, action = sets(DOCUMENTS, 3), reset = true },
	{ "documents", when = at(DOCUMENTS, 3), text = FRIEND, reset = true },
	{
		"documents", when = at(DOCUMENTS, 4),
		text = "The slayer of my enemies is my friend! For a mere 1000 gold I will create the documents you need. Are you interested?",
		answers = errands.deal({
			price = 1000, gives = { { 7866, 1 } }, action = sets(DOCUMENTS, 5),
			thanks = "And here they are! Now forget where you got them from.",
			poor = "You don't have enough money.",
		}),
	},
	-- What the thieves took from him.
	{
		"mission", also = { "quest" }, when = at(STOLEN_BAG, 0),
		text = {
			"What are you talking about?? I was robbed!!!! Someone catch those filthy thieves!!!!! GUARDS! ...",
			"<nothing happens>....<SIGH> Like usual, they hide at the slightest sign of trouble! YOU! Want to earn some quick money?",
		},
		yes = {
			text = {
				"Of course you do! Go hunt down the thieves and bring back the stuff they have stolen from me. ...",
				"I saw them running out of town and then to the north. Maybe they hide at the oasis.",
			},
			action = sets(STOLEN_BAG, 1), reset = true,
		},
	},
	{
		"mission", also = { "quest" }, when = at(STOLEN_BAG, 1, 2), text = "Did you find my stuff?",
		answers = errands.deal({
			takes = { { 235, 1 } }, gives = { { 3031, 100 }, { 3725, 100 } }, action = sets(STOLEN_BAG, 3),
			thanks = "GREAT! If you ever need a job as my personal security guard, let me know. Here is the reward I promised you.",
			missing = "Come back when you find my stuff.", refuses = "Come back when you find my stuff.",
		}),
	},
	-- A story about white deer, for Alkestios.
	{
		"book",
		when = function(player)
			return dreams.animals.at(player:own()) == 1 and player:own():carries(OLD_BOOK) >= 1
		end,
		text = "I see: You want me to add an additional story to this book. A legend about how it brings ill luck to kill a white deer. I could do that, yes. It costs 5000 gold, however. Are you still interested?",
		answers = errands.deal({
			price = 5000, takes = { { OLD_BOOK, 1 } }, gives = { { NEW_BOOK, 1 } }, action = dreams.animals.moves({ to = 2 }),
			thanks = {
				"Well then. Here, take the book, I added the story. Oh, just a piece of advice: Not to inflame prejudice but poachers are of rather simple disposition. I doubt they are ardent readers. ...",
				"So if you want to make sure they read this anytime soon, perhaps don't hide the book in a shelf or chest. Make sure to place it somewhere where they will find it easily, like very obviously on a table or something.",
			},
			poor = "You need 5000 gold for that.", missing = "You do not have the book with you.",
		}),
	},
})
