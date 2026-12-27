local DOLL = 8778
local DOLL_PARTS = { 8779, 8780, 8781, 8782, 8783, 8784 }
local function assembleDoll(player)
	for _, part in ipairs(DOLL_PARTS) do
		if player:getItemCount(part) == 0 then
			return false
		end
	end
	for _, part in ipairs(DOLL_PARTS) do
		player:removeItem(part, 1)
	end
	player:addItem(DOLL, 1)
	return true
end

local npcHandler = npc("Hoaxette", {
	-- ASSUMED(15.40): the sources do not show her clothes
	outfit = { look = 270, head = 94, body = 77, legs = 79, feet = 80, addons = 3 },
	walks = { squares = 6 },
	says = {
		"It's the prank month! Yeehaw!",
		"Got all six parts of a jester doll? Bring them to me!",
		"Surprise your friends with my... funny stuff... Ehehe...",
	},
	shop = {
		{ "present", buy = 199 },
		{ "spellwand", buy = 299 },
		{ "yellow pillow", id = 2397, buy = 299 },
	},
	messages = {
		greet = "Hiddeliho, |PLAYERNAME|!",
		trade = "Have fun with all my ... funny stuff.",
		farewell = "Bye |PLAYERNAME|, have fun pranking your friends!",
		walkaway = "Bye, have fun pranking your friends!",
	},
	answers = {
		-- The topics are the ones of her transcript, with shorter lines
		{ "name", text = "I'm Hoaxette, the lovely, the inimitable, the hilarious!" },
		{ "job", text = "I enrich lives with small trinkets of fun and joy. Ask me about my {goods}." },
		{ "friend", text = "I enrich lives with small trinkets of fun and joy. Ask me about my {goods}." },
		{ "goods", text = "I sell special {spellwands}, super soft {pillows} and {presents} with a funny effect. Just ask me for a {trade}." },
		{ "stuff", text = "I sell special {spellwands}, super soft {pillows} and {presents} with a funny effect. Just ask me for a {trade}." },
		{ "offer", text = "I sell special {spellwands}, super soft {pillows} and {presents} with a funny effect. Just ask me for a {trade}." },
		{ "equipment", text = "I sell special {spellwands}, super soft {pillows} and {presents} with a funny effect. Just ask me for a {trade}." },
		{ "ware", text = "I sell special {spellwands}, super soft {pillows} and {presents} with a funny effect. Just ask me for a {trade}." },
		{ "prank", text = "I sell special {spellwands}, super soft {pillows} and {presents} with a funny effect. Just ask me for a {trade}." },
		{ "joke", text = "I sell special {spellwands}, super soft {pillows} and {presents} with a funny effect. Just ask me for a {trade}." },
		{ "spellwand", text = "It casts minor magic spells on your target. Ask me for a {trade} to get one." },
		{ "pillow", text = "Super soft! Whoever steps on it will find out. Ask me for a {trade} to get one." },
		{ "present", text = "A present that cannot be returned once it was opened. Ask me for a {trade} to get one." },
		{ "explo", text = "<laughs> Did you like it? Oh, were you the victim? Then prank someone else!" },
		{ "frog", text = "A spellwand turned you into a frog? <giggles> I'm not sorry." },
		{ "sheep", text = "That was not planned, but it is a funny side effect!" },
		{ "king", text = "Oh, I would love to prank him if he showed up here." },
		{ "fun", text = "If you ask me, it should be prank time the whole year." },
		{ "news", text = "I'm in town for the whole month!" },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local playerId = player:getId()
	if MsgContains(message, "jester") or MsgContains(message, "doll") then
		npcHandler:say("Oh! <giggles> Have you found all six parts of a jester doll and would like me to assemble them?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif npcHandler:getTopic(playerId) == 1 then
		if MsgContains(message, "yes") then
			npcHandler:say(assembleDoll(player) and "Goodie! Here you are! <giggles>" or "You don't have all six body parts!", npc, creature)
		else
			npcHandler:say("Well, owning the parts of a doll can be just as fun.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
