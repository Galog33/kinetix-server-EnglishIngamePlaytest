local bureaucrats = include("quests/bureaucrats")

local npcHandler = npc("A Dead Bureaucrat (3)", bureaucrats.looks())

npcHandler:setCallback(CALLBACK_GREET, function(_, player)
	npcHandler:setMessage(MESSAGE_GREET, bureaucrats.greeting(player, 3, "Back again? How can I help you this time?"))
	return true
end)

npcHandler:answers({
	bureaucrats.interview({
		step = 2,
		asks = "Tell me if you liked it when you come back. What is your name?",
		about = function(vocation)
			return ("I was a %s, too, before I died!! What do you want from me?"):format(vocation)
		end,
		reason = "145",
		ends = "That's right, you can get Form 145 from me. However, I need Form 411 first. Come back when you have it.",
	}),
	bureaucrats.form("145", 6, "Well done! You have form 411!! Here is Form 145. Have fun with it.", 7),
})
