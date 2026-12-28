local farmine = include("quests/farmine")
local yalahar = include("quests/yalahar")

local ALMANACH = 10025
local RESEARCH_NOTES = 9171
local SOCIETY = "U7_6.ExplorerSociety."

local function is_explorer(player)
	return player:quest(SOCIETY .. "QuestLine") >= 5 and player:quest(SOCIETY .. "JoiningTheExplorers") >= 5
end

local wyrdin = npc("Wyrdin", {
	job = "sailor",
	outfit = { look = 130, head = 76, body = 77, legs = 79, feet = 115 },
	says = {
		"<mumbles> So where was I again?",
		"<mumbles> Typical - you can never find a hero when you need one!",
		"<mumbles> Could the bonelord language be the invention of some madman?",
		"<mumbles> The curse algorithm of triplex shadowing has to be two times higher than an overcharged nanoquorx on the peripheral...",
	},
	messages = {
		greet = "Hello, what brings you here?",
		farewell = "Good luck for your travels, |PLAYERNAME|.",
	},
})
wyrdin:answers({
	{
		"mission",
		when = function(player)
			player = player:own()
			return yalahar.get(player, "TheWayToYalahar") == 0 and is_explorer(player)
		end,
		text = {
			"There is indeed something that needs our attention. In the far north, a new city named Yalahar was discovered. It seems to be incredibly huge. ...",
			"According to travelers, it's a city of glory and wonders. We need to learn as much as we can about this city and its inhabitants. ...",
			"Gladly the explorer's society already sent a representative there. Still, we need someone to bring us the information he was able to gather until now. ...",
			"Please look for the explorer's society's captain Maximilian in Liberty Bay. Ask him for a passage to Yalahar. There visit Timothy of the explorer's society and get his research notes. ...",
			"It might be a good idea to explore the city a bit on your own before you deliver the notes here, but please make sure you don't lose them.",
		},
		action = yalahar.moves({ sets = { TheWayToYalahar = 1 } }),
	},
	{
		"research",
		also = { "notes" },
		when = function(player) return yalahar.get(player:own(), "TheWayToYalahar") == 2 end,
		text = "Do you have the papers I asked you for with you?",
		answers = {
			{
				"yes",
				when = function(player) return player:own():carries(RESEARCH_NOTES) > 0 end,
				text = "Oh marvellous, please excuse me. I need to read this text immediately. Here, take this small reward of 500 gold pieces for your efforts.",
				reset = true,
				action = function(player)
					if player:own():take(RESEARCH_NOTES, 1) then
						yalahar.set(player:own(), { TheWayToYalahar = 3 })
						player:addMoney(500)
					end
				end,
			},
			{ "yes", text = "You do not have them with you.", reset = true },
		},
	},
})
wyrdin:answers(farmine.negotiation({
	name = "Wyrdin",
	bribe = ALMANACH,
	opens = "I've heard some odd rumours about this new dwarven outpost. But tell me, what has the Edron academy to do with Farmine?",
	wins = {
		flatter = "Hm, you are right, we are at the forefront of knowledge and innovation. Our dwarven friends could learn much from one of our representatives.",
		bluff = "What do you mean the druids of Carlin could provide the service as well? They are incompetent imposters! I will not allow them to ruin our reputation! I'll send some trader with supplies right away!",
		plea = "<sighs> Okay, sending some trader there won't hurt. I hope it will be worth the effort, though.",
		reason = {
			"Well, it can't be wrong to be there when new discoveries are made. Also, all those soldiers of fortune that might travel there could turn out to be a good source of income for a magic shop. ...",
			"I think we'll send a representative. At least, for some time.",
		},
	},
	fails = {
		threaten = "I still don't think that any success or failure of this project will have an impact on the academy. We will not intervene in this dwarven project.",
		impress = "Well, the efforts of the dwarfs are impressive but we really have no interest in mining or mineralogy.",
	},
	angry = "I'm not sure if I'm in the mood to talk about that matter again. Or do you have anything that might change my mind?",
	again = {
		"By Uman! That's one of the rare almanacs of Origus! I had no idea that you are a scholar yourself! And a generous one on top of it! ...",
		"This book must be worth some thousand crystal coins on the free market. Look at the signature here, it's Origus' very own! ...",
		"Of course we should talk again about your request. What do you say makes Farmine important?",
	},
}))
