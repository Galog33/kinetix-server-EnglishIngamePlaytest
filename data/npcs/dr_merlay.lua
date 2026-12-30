local merlay = include("quests/merlay")

local function stage(value)
	return function(player) return merlay.get(player:own(), "Mission") == value end
end

local function made_the_pill(player)
	player = player:own()
	return merlay.get(player, "Mission") == merlay.DELIVERING and merlay.get(player, "Pill") == 1
end

local function has_mixture(player)
	return stage(merlay.DELIVERING)(player) and player:own():carries(merlay.MIXTURE) > 0
end

-- ASSUMED(15.40): his words for the mission, and that the rest means the same.
npc("Dr Merlay", {
	outfit = { look = 285 },
	says = {
		"So close! So close now!",
		"<sigh> Alone... always alone...",
		"<groan>",
		"<growl> <snarl> ROAAAARRRRR! <sob>",
		"To hold my dearest in my own arms again!",
	},
	messages = { greet = "Don't look at me! I'm {hideous}!", farewell = "<sadly> Good bye. I envy you." },
	answers = {
		{
			"help", when = made_the_pill, also = { "pill", "mission" },
			text = "The machine did its work! Is the pill ready? Did you do all of that for me?",
			yes = {
				text = "You have given me hope again! I will put in a good word for you: may the magistrate count one more vote for you.",
				reset = true,
				action = function(player)
					if made_the_pill(player) then
						merlay.finish(player:own())
					end
				end,
			},
			no = { text = "<groan>", reset = true },
		},
		{
			"cool gloothy mixture", when = has_mixture, also = { "help", "mission" }, reset = true,
			text = "That is it! Now use it on the particle accelerator in the southwest corner of my laboratory!",
		},
		{
			"help", when = stage(merlay.DELIVERING), also = { "mission" }, reset = true,
			text = "Please deliver my letters: to Maro, Alaistar, Azalea, Fyodor and to my dear Emily. Then pour what Alaistar gives you over what Azalea gives you.",
			action = function(player)
				player = player:own()
				if not merlay.has_delivered_all(player) and player:carries(merlay.LETTERS) == 0 then
					player:hand(merlay.LETTERS)
				end
			end,
		},
		{ "help", when = stage(merlay.HELPED), also = { "mission" }, text = "You have already done so much for me. Thank you!", reset = true },
		{
			"help", also = { "mission" },
			text = "Would you really help me? Someone has to take my {letters} to the people I once knew.",
			yes = {
				text = "Here they are. Ask Maro about a message, and Alaistar, Azalea, Fyodor and my Emily about a letter. Come back with a cool gloothy mixture!",
				reset = true,
				action = function(player) merlay.begin(player:own()) end,
			},
			no = { text = "Alone... always alone...", reset = true },
		},
		{ "hideous", text = "I was not born like this! Once I was a respected {scientist}." },
		{ "scientist", text = "It was the {glooth} that turned me into this. I hide down here ever since." },
		{ "glooth", text = "So versatile, so useful! And yet... look at me." },
		{ "name", text = "Once I was Dr Henry Merlay. Now... <howls>" },
		{ "merlay", text = "The one who vanished years ago, after what happened in the glooth {factory}." },
		{ "factory", text = "My pride! It made glooth and working units. Nobody built metal golems like I did." },
		{ "time", text = "The time? Tell me the year! How long have I been down here?" },
		{ "wife", also = { "emily" }, text = "My beloved Emily! I don't even know what became of her." },
		{ "graham", text = "Who? And he looks like me? Are you sure?" },
		{ "maro", text = "The only one who did not run from me. But he has his tool shop now, and I need someone else for my {letters}." },
		{ "letters", text = "My writing has changed since the accident, but my sigil has not. I hope they will know that it is me." },
		{ "alaistar", text = "My best friend, long ago. I asked him to look after Emily." },
		{ "mordecai", text = "We thought well of each other, though he was never as close to me as Alaistar." },
		{ "carefew", text = "He always stood against my family and all that is new. I fear that he turned the whole town against me." },
	},
})
