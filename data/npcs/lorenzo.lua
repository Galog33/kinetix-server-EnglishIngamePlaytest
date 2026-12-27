-- The keeper of the Tibiadrome of Thais. Tells levels and points, lowers the
-- starting level and trades drome points for rewards. The rules are in
-- lib/tibiadrome.lua, and scripts/fights/tibiadrome.lua brings him.
-- What he says is from TibiaWiki ("Lorenzo", "Emilio/Transcripts").
local drome = include("tibiadrome")

local TOPIC_LOWER, TOPIC_REWARD = 1, 2
local wanted = {} -- reward, by player

local function reward_list()
	local names = {}
	for index, reward in ipairs(drome.rewards) do
		names[index] = ("{%s} (%d)"):format(reward.name, reward.price)
	end
	return table.concat(names, ", ")
end

local npcHandler = npc("Lorenzo", {
	-- ASSUMED(15.40): his outfit.
	outfit = { look = 128, head = 78, body = 76, legs = 58, feet = 95 },
	still = true,
	says = { "Drome fighters! You can trade your hard earned drome points here!" },
	messages = {
		greet = "Hello, brave fighter! What can I do for you? Do you want {information}, to {trade} drome points or take a look at our famous {Phants} and {attires}?",
		farewell = "Good luck in the arena!",
	},
	answers = {
		{ "name", text = "Name's Lorenzo!" },
		{ "job", text = "I keep the register of the Tibiadrome fighters and trade drome points." },
	},
})

-- What he answers to who asked for a reward and says yes.
local function hand_over(player, reward)
	local bought, reason = drome.buy(player, reward)
	if bought then
		return ("Here you are! You have %d drome points left."):format(drome.points(player))
	elseif reason == "points" then
		return ("For %d drome points the %s could be yours! As of now you amounted %d points."):format(reward.price, reward.name, drome.points(player))
	elseif reason == "owned" then
		return "You already have that."
	end
	return "Your store inbox is full. Make some room there and come back."
end

local function creatureSayCallback(npc, creature, type, message)
	local id, player = Player(creature):getId(), Player(creature):own()
	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local topic, reward = npcHandler:getTopic(id), wanted[id]
	npcHandler:setTopic(id, 0)
	wanted[id] = nil

	local function ask_about(chosen, question)
		wanted[id] = chosen
		npcHandler:setTopic(id, TOPIC_REWARD)
		npcHandler:say(question, npc, creature)
	end

	if topic == TOPIC_LOWER and MsgContains(message, "yes") then
		if drome.start_level(player) == 0 then
			npcHandler:say("I can't lower your level any further!", npc, creature)
		else
			drome.lower_start_level(player)
			npcHandler:say(("There you go! I lowered your starting level to %d. Do you want to lower it again by five?"):format(drome.start_level(player)), npc, creature)
			npcHandler:setTopic(id, TOPIC_LOWER)
		end
	elseif topic == TOPIC_REWARD and reward then
		local yes = MsgContains(message, "yes")
		npcHandler:say(yes and hand_over(player, reward) or "Alright, take your time and ask me again once you made up your mind.", npc, creature)
	elseif MsgContains(message, "starting level") then
		npcHandler:say(("Your starting level for the current rotation will be %d. Do you want me to lower your starting level by five?"):format(drome.start_level(player)), npc, creature)
		npcHandler:setTopic(id, TOPIC_LOWER)
	elseif MsgContains(message, "information") then
		npcHandler:say({
			"We keep a register of every fighter that comes through. If you want to know your personal drome {level}, {starting level} or {drome points} you came to the right place! ...",
			"If you want to know how all this works I have to ask you to refer to the leaderboard over there.",
		}, npc, creature)
	elseif MsgContains(message, "points") then
		npcHandler:say(("You accumulated %d drome points."):format(drome.points(player)), npc, creature)
	elseif MsgContains(message, "level") then
		npcHandler:say(("Your current drome level is %d."):format(drome.level(player)), npc, creature)
	elseif MsgContains(message, "trade") then
		npcHandler:say("What do you want to exchange your points for? It's your choice! " .. reward_list(), npc, creature)
	elseif MsgContains(message, "phants") then
		npcHandler:say("They are our pride and joy. Take care of your {Phant} and it will make for a most trustworthy companion!", npc, creature)
	elseif MsgContains(message, "attires") then
		ask_about(drome.reward_in("lion of war"), "You're interested in the Lion of War attire? That would be a well-invested 12500 drome points. Sound good to you?")
	else
		local chosen = drome.reward_in(message)
		if chosen then
			ask_about(chosen, ("Do you want to exchange %d drome points for the %s?"):format(chosen.price, chosen.name))
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
