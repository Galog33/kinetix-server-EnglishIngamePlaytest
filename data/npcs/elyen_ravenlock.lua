local npcHandler = npc("Elyen Ravenlock", {
	outfit = { look = 58 },
	says = {
		"<hums a dark tune>",
		"<chants> Re Ha, Omrah, Tan Ra...",
		"The rats... the rats in the walls...",
	},
	messages = {
		greet = "A shadow preceded you. You wish a {scroll} or a {mission}?",
	},
})

local drefia = include("quests/drefia")

local function at(from, to)
	return function(player)
		return drefia.between(player:own(), from, to or from)
	end
end

local function goes_to(step)
	return function(player)
		drefia.mark(player:own(), step)
	end
end

local FLUTE = 18932

-- She speaks only to necromancers, or to who looks like one.
-- ASSUMED(15.40): what she says to others.
local NECROMANCER = 9
npcHandler:setCallback(CALLBACK_GREET, function(npc, player)
	if player:getOutfit().lookType ~= NECROMANCER then
		npcHandler:say("Time is money, hurry.", npc, player)
		return false
	elseif at(60)(player) then
		npcHandler:setMessage(MESSAGE_GREET, "Hello, brother. You come with a question to me, I believe?")
	elseif at(61, 66)(player) then
		npcHandler:setMessage(MESSAGE_GREET, "Hello, brother. You have finished the dance?")
	else
		npcHandler:setMessage(MESSAGE_GREET, "A shadow preceded you. You wish a {scroll} or a {mission}?")
	end
	return true
end)

npcHandler:answers({
	{
		"yes", also = { "scroll", "mission" }, when = at(60),
		text = "And what is it you want? Do you bring news from the undead, or do you seek a dark {artefact}?",
		answers = {
			{
				"artefact", also = { "yes" },
				text = {
					"The scroll piece there? The symbols look promising, but it is incomplete. ...",
					"It is of little use to us. But it seems to be of interest to you ...",
					"In exchange for the scroll piece, you must assist me with something. {Agreed}?",
				},
				answers = {
					{
						"agreed", also = { "yes" }, reset = true,
						text = {
							"I would have to sing to the Dark Shrines, but I cannot. ...",
							"I... cannot bear Urgith's breed. Everywhere, I hear them - scrabbling, squeaking ...",
							"Take this bone flute and play it in front of the five Dark Shrines so that they answer with song in return. You will find them in the Gardens of Night. ...",
							"If you have done that, you may have the scroll piece. Now go.",
						},
						action = function(player)
							goes_to(61)(player)
							player:own():hand(FLUTE, 1)
						end,
					},
				},
			},
		},
	},
	{
		"yes", also = { "scroll", "mission" }, when = at(66),
		text = {
			"You have indeed. The shrines have sung back to you. Well done, brother. Not many men take such an interest in our art. ...",
			"I will take the flute back. Our bargain stands. You may take the scroll.",
		},
		action = function(player)
			player:own():take(FLUTE, 1)
			goes_to(67)(player)
		end,
	},
	-- ASSUMED(15.40): another flute for who lost it.
	{
		"mission", also = { "flute", "lost" }, when = at(61, 65),
		text = "If you have done that, you may have the scroll piece. Now go.",
		action = function(player)
			if player:getItemCount(FLUTE) < 1 then
				player:own():hand(FLUTE, 1)
			end
		end,
	},
	{ "", text = "Time is money, hurry." },
})
