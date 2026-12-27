local npcHandler = npc("Dajcho The Monk", {
	job = "sailor",
	outfit = { look = 1816, head = 78, body = 78, legs = 78, feet = 78 },
	messages = {
		farewell = "Safe passage, friend!",
		walkaway = "Harmony, friend.",
	},
	answers = {
		{ "blue valley", "blue valley", text = "Our valley has been the center of our lives for generations. We are born here, learn the Merudri ways of our ancestors and no matter where our paths may take us, will return to this place eventually." },
		{
			"pilgrimage", "pilgrimage",
			text = {
				"I am currently on the path, my pilgrimage has led to severe difficulties, however and I have returned, prematurely, to the valley. ...",
				"My journey along the path is not yet complete. I am here to gather strength and focus to continue. My {experiences} have been straining and dire. ...",
				"Since you are a pilgrim as well, talk to our {Enpa-Deia}, she will help you on your path.",
			},
		},
		{ "experiences", "experiences", text = "The experiences I made on my pilgrimage are mine and mine alone. It is of my own free will to share them with fellow Merudri only as of now." },
		{ "enpa-deia", "enpa-deia", text = "Pema will be the successor to our Enpa Rudra. She will continue to fight for our legacy with just as much passion and wisdom when her time comes." },
	},
})

local function greetCallback(npc, creature)
	local player = Player(creature)
	local playerId = player:getId()
	local isMonk = player:getVocation():getBaseId() == VOCATION.BASE_ID.MONK

	local title = isMonk and "fellow monk" or "traveller"
	local message = string.format("Welcome, %s. Into this valley's blue, warm bosom you are invited. Stay with us, listen and learn.", title)

	npcHandler:setMessage(MESSAGE_GREET, message)
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
