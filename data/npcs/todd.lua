local npcHandler = npc("Todd", {
	outfit = { look = 128, head = 115, legs = 67, feet = 114 },
	shop = {
		{ "scroll of heroic deeds", sell = 230 },
		{ "small notebook", sell = 480 },
	},
	messages = {
		greet = "Uhm oh hello |PLAYERNAME|... not so loud please... my {head}... What ... do you {want}?",
		farewell = "Yes, goodbye |PLAYERNAME|, just leave me alone.",
		walkaway = "Silence at last.",
	},
	answers = {
		{ "job", text = "I am... a traveler. Just leave me alone if you have nothing {interesting} to talk about." },
		{ "want", text = "I am... a traveler. Just leave me alone if you have nothing {interesting} to talk about." },
		{ "head", text = "Uhhh ohhhh one of the beers yesterday must have been bad." },
		{ "name", text = "My Name? I am To... ahm... hum... My name is {Hugo}." },
		{ "hugo", text = "Yes, that's my name of course." },
		{ "todd", text = "Uh .. I... I met a Todd on the road. He told me he was traveling to Venore, look there for your Todd." },
		{ "thais", text = "I love that city." },
		{ "carlin", text = "I never was there. Now leave me alone." },
		{ "resistance", text = "Resistance is futile... uhm... I wonder where I picked that saying up. Oh my head..." },
		{ "money", text = "I don't know anything about money, missing or not." },
		{ "eclesius", text = "He often comes here. But his constant confusion gives me a worse headache than Frodo's beer. I rather avoid him." },
		{ "karl", text = "Uhm, never heard about him... and you can't prove otherwise." },
		{ "william", text = "Thats a common name, perhaps I met a William, not sure about that." },
		-- Dialogue keywords the NPC answers on the official server
		{ "how are you", text = "Oh, this headache, one of the beers Frodo served me must have been foul." },
		{ "smuggler", text = "I am a honest person and don't like to be insulted!" },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "interesting") then
		npcHandler:say({
			"I'd really like to rebuild my reputation someday and maybe find a nice girl. If you come across scrolls of heroic deeds or addresses of lovely maidens... let me know! ...",
			"Oh no, it doesn't matter what name is on the scrolls. I'm, uhm... flexible! And money - yes, I can pay. My, erm... uncle died recently and left me a pretty sum. Yes.",
		}, npc, creature)
	end
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
