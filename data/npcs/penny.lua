local npcHandler = npc("Penny", {
	outfit = { look = 137, head = 58, body = 116, legs = 117, feet = 59 },
	messages = {
		farewell = "Farewell, and may Justice be with you!",
		walkaway = "Wait... will you take me a diamond when you're back?",
	},
	answers = {
		{ "name", text = "I am miss Penny, your secretary." },
		{ "penny", text = "Yep, Penny's my name. You seem to be as smart as you're talkative." },
		{ "job", text = "I'm a secretary. I'm organising all those papers and your mail." },
		{ "criminal", text = "<Sigh> It's an evil world, isn't it?" },
		{ "record", text = "<Sigh> It's an evil world, isn't it?" },
		{ "paper", text = "<Sigh> It's an evil world, isn't it?" },
		{ "mail", text = "You can get a letter from me." },
		{
			"letter",
			text = "Here you are.",
			action = function(player)
				player:own():hand(3505, 1)
			end,
		},
		{ "?", text = "Don't stare at me." },
	},
})

local function greetCallback(npc, creature)
	local playerId = creature:getId()
	npcHandler:setMessage(MESSAGE_GREET, "Welcome home, " .. Player(creature):getSex() == PLAYERSEX_FEMALE and "Lady" or "Sir" .. " |PLAYERNAME|.")
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
