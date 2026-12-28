local bureaucrats = include("quests/bureaucrats")

-- ASSUMED(15.40): what he fears of a monk.
local WEAPONS = { sorcerer = "wand", druid = "rod", paladin = "bow", knight = "sword", monk = "fists" }

local npcHandler = npc("A Dead Bureaucrat (1)", bureaucrats.looks())

npcHandler:setCallback(CALLBACK_GREET, function(_, player)
	npcHandler:setMessage(MESSAGE_GREET, bureaucrats.greeting(player, 1, "You again. I told my master that you wish to end your stupid life in his domain but you need Form 356 to get there. What do you need this time?"))
	return true
end)

npcHandler:answers({
	bureaucrats.interview({
		step = 0,
		asks = "Sure, where else. Everyone likes to meet my master, he is a great demon, isn't he? Your name is ...?",
		about = function(vocation)
			return ("Huhu, please don't hurt me with your %s! Reason of your visit?"):format(WEAPONS[vocation] or "weapon")
		end,
		reason = "pumin",
		ends = "How very interesting. I need to tell that to my master immediately. Please go to my colleagues and ask for Form 356. You will need it in order to proceed.",
	}),
	{
		"411",
		when = bureaucrats.on_step(3),
		text = "Form 411? You need Form 287 to get that! Do you have it?",
		no = {
			text = "Oh, what a pity. Go see one of my colleagues. I give you the permission to get Form 287. Bye!",
			action = bureaucrats.goes_to(4),
			reset = true,
		},
	},
	{
		"411",
		when = bureaucrats.on_step(5),
		text = "Form 411? You need Form 287 to get that! Do you have it?",
		yes = {
			text = "Great. Here you are. Form 411. Come back anytime you want to talk. Bye.",
			action = bureaucrats.goes_to(6),
			reset = true,
		},
	},
	bureaucrats.form("356", 8, "INCREDIBLE, you did it!! Have fun at Pumin's Domain!", 9),
})
