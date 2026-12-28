local bigfoots = include("quests/bigfoots")

local LEVEL, TELEPORT_CRYSTAL, CRYSTALS = 80, 16167, 4

local function joins(player)
	return player:level() >= LEVEL
end

local enlists = bigfoots.step({
	word = "join",
	from = 0,
	when = joins,
	says = {
		"I am glad to hear that. In the spirit of our own foreign legion we suggested the gnomes might hire heroes like you to build some kind of troop. They gave me that strange crystal to allow people passage to their realm. ...",
		"I hereby grant you permission to use the basic gnomish teleporters. I also give you four gnomish teleport crystals. One will be used up each time you use the teleporter. ...",
		"You can stock up your supply by buying more from me. Just ask me for a {trade}. Gnomette in the teleport chamber of the gnome outpost will sell them too. ...",
		"The teleporter here will transport you to one of the bigger gnomish outposts. ...",
		"There you will meet Gnomerik, the recruitment officer of the Gnomes. If you are lost, Gnomette in the teleport chamber might be able to help you with directions. ...",
		"Good luck to you and don't embarrass your race down there! Keep in mind that you are a representative of the big people.",
	},
	to = 1,
	run = function(player)
		player:hand(TELEPORT_CRYSTAL, CRYSTALS)
	end,
})

npc("Xelvar", {
	job = "sailor",
	outfit = { look = 70 },
	shop = {
		{ "teleport crystal", buy = 150 },
	},
	messages = {
		greet = "Greetings. Are you interested in {adventures}?",
	},
}):answers({
	{ "adventure", also = { "job" }, text = "Right now I am sort of {recruiting} people." },
	{ "recruit", text = "Ok, so listen. Your help is needed. That is if you're the hero type. Our ... {partners} need some help in urgent matters." },
	{ "partner", text = "I guess the time of secrecy is over now. Well, we have an old alliance with another underground dwelling race, the {gnomes}." },
	{
		"existence",
		text = {
			"Gnomes ... ah. You will see for yourself. You will need some good nerves though, I'm warning you. But I have to admit those gnomes are a capable lot and valuable allies. Their incredible self-esteem sometimes is irritating though. ...",
			"I guess though you'd need such a mindset to survive in an environment as they are living in. Don't underestimate them ever. I have seen some of the things the gnomes have fought and they have fought them for centuries. ...",
			"I have to admit that even dwarfs would be hard pressed to best such foes and circumstances.",
		},
	},
	{
		"gnome",
		text = {
			"The gnomes preferred to keep our alliance and their whole {existence} a secret. They are a bit distrustful of others. ...",
			"They are quite self-sufficient and the fact that they are actually accepting some help is more than alarming. The gnomes are in real trouble and I am kind of an ambassador to find some people willing to {help}.",
		},
	},
	{
		"help",
		text = {
			"The gnomes are locked in a war with an enemy that thins out their resources but foremost their manpower. We have suggested that people like you could be just the specialists they are looking for. ...",
			"If you are interested to {join} the gnomish cause I can arrange a meeting with their recruiter.",
		},
	},
	bigfoots.step({
		word = "join",
		from = 0,
		when = function(player)
			return not joins(player)
		end,
		says = "Sorry you are too inexperienced to be of any use for the gnomes right now. Do some more adventuring and then return to me. It surely won't take long for you to become a suitable recruit.",
	}),
	enlists,
	{ "join", text = "You already talked with me." },
})
