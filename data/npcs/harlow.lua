local BloodBrothers = Storage.Quest.U8_4.BloodBrothers

local npcHandler = npc("Harlow", {
	job = "sailor",
	outfit = { look = 151, head = 116, body = 77, legs = 113 },
	messages = {
		greet = "What do you want, |PLAYERNAME|? I'm a {busy} man.",
		farewell = "Good bye.",
		walkaway = "Good bye then.",
	},
	answers = {
		--Travel
		{
			"vengoth",
			text = "So you are saying you're looking for someone to take you to Vengoth?",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U8_4.BloodBrothers.VengothAccess) == 1
			end,
			answers = {
				{ "no", text = "Oh well.", reset = true },
				{
					"yes",
					text = "I could do that, it's not far from here. I don't run a charity organisation, though. Tell you what. Give me 100 gold pieces, and me and my boat are yours for the trip. Okay?",
					yes = { text = "Okay. Enjoy.", travel = Position(32858, 31549, 7), cost = 100 },
					no = "Oh well.",
				},
			},
		},
		{
			"transportation",
			text = "Want me to bring you to Vengoth again for 100 gold?",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U8_4.BloodBrothers.VengothAccess) == 1
			end,
			yes = { text = "Okay. Enjoy.", travel = Position(32858, 31549, 7), cost = 100 },
			no = "Oh well.",
		},
		{ "busy", text = "I have a {job}, you know?" },
		{ "job", text = "Well, I'm kind of a delivery man I guess. I take on small {transportation} jobs with my boat." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()
	if message then
		npcHandler:say("What the heck, stop bothering me with your questions.", npc, creature)
	end
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
