local bureaucrats = include("quests/bureaucrats")

local npcHandler = npc("A Dead Bureaucrat (2)", bureaucrats.looks())

npcHandler:setCallback(CALLBACK_GREET, function(_, player)
	npcHandler:setMessage(MESSAGE_GREET, bureaucrats.greeting(player, 1, "Hey! You are back! How can I help you this time?"))
	return true
end)

npcHandler:answers({
	bureaucrats.form("287", 4, "Sure, you can get it from me. Here you are. Bye", 5),
})
