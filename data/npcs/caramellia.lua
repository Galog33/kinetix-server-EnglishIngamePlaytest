local npcHandler = npc("Caramellia", {
	outfit = { look = 140, head = 96, body = 34, legs = 34, feet = 34, addons = 1 },
	says = {
		"Can I finally have some peace...?",
		"Please leave me alone in my mourning.",
	},
	messages = {
		greet = "Hello, |PLAYERNAME|. Please leave me alone in my {mourning}.",
	},
	answers = {
		{ "mourning", text = "All is lost. With {Winfred} dead, my love has died and I'm only an empty shell without hope or purpose." },
		{ "port hope", text = "We put all our hope in this far away colony. Sadly, we never made it there and I will never know what our life would have been like in Port Hope." },
		{ "druid", text = "I guess he was the one that put my father up to the whole thing. He spied on Winfred and me and it was certainly him that suggested my {imprisonment} in this tower." },
		{ "imprisonment", text = "This forsaken place seems as remote from the rest of the world as my heart is." },
		{ "job", text = "Please leave me alone in my mourning." },
		{ "thais", text = "The bustling streets of Thais are all but a faint memory to me." },
		{ "carlin", text = "Carlin is a lovely and green city as far as I remember." },
		{ "venore", text = "My father wanted me to marry a wealthy Venorean. He understood so little about love and the ways of the heart." },
		{ "ab'dendriel", text = "The city of the elves is an exotic wonder." },
		{ "kazordoon", text = "The city is like the dwarfs that built it. Stony, never-changing and hard to understand for an outsider." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "winfred") then
		npcHandler:say({
			"He was my one and only true love. He was a mere commoner and so my {father} forbid me to see him ...",
			"We met anyway, we had plans to flee to {Port Hope} and to start a new life there ...",
			"A {druid}, in service of my father, had spied on us. So they brought me here and locked me into this {tower}. The druid cast a spell on the plants at the entrance which kept everyone from entering the tower ...",
			"I could see Winfred from the window but he could not come to me. One day he disappeared. I knew immediately that something horrible had happened to him.",
		}, npc, creature)
	elseif MsgContains(message, "father") then
		npcHandler:say({
			"He wasn't a bad man. He was only misguided by false friends who told him what society expected of him ...",
			"By trying to uphold a respectable image in society, he ruined not only my life but also his own.",
		}, npc, creature)
	elseif MsgContains(message, "tower") then
		npcHandler:say({
			"Once, this tower has been my prison but after the death of Winfred it has become my refuge from the rest of the world. ...",
			"I welcome the loneliness here because it mirrors the state of my heart.",
		}, npc, creature)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
