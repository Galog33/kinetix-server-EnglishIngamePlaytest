local bureaucrats = include("quests/bureaucrats")

local npcHandler = npc("A Dead Bureaucrat (4)", bureaucrats.looks())

npcHandler:setCallback(CALLBACK_GREET, function(_, player)
	npcHandler:setMessage(MESSAGE_GREET, bureaucrats.greeting(player, 2, "Hey! You are back!! How can I help you this time?"))
	return true
end)

npcHandler:answers({
	bureaucrats.interview({
		step = 1,
		asks = "I'm not sure if you know what you are doing but anyway. Your name is?",
		about = function(vocation)
			-- He spells it out.
			local letters = vocation:upper():gsub("%a", "%0 "):sub(1, -2)
			return letters .. ", is that right?! What do you want from me?"
		end,
		reason = "356",
		ends = "Sorry, you need Form 145 to get Form 356. Come back when you have it",
	}),
	bureaucrats.form("356", 7, "You are better than I thought! Congratulations, here you are: Form 356!", 8),
})
