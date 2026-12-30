local rathleton = include("quests/rathleton")
local TRAILS = "U10_50.DarkTrails."

local npcHandler = npc("Marvin", {
	outfit = { look = 132, head = 38, body = 109, legs = 14, feet = 57, addons = 2 },
	still = true,
	messages = {
		greet = "Greetings! I guess you are here for the {voting}.",
	},
	answers = {
		{
			"voting",
			text = "I'm responsible for overseeing the voting process. Are you here to {learn} more about the voting, your {amount} of voting rights, your citizen rank {status} or do you want to vote on a {topic}?",
		},
		-- ASSUMED(15.40): the words of this one.
		{ "learn", text = "Help the city and you get voting rights. Every other Monday the votes are counted, and what won will be there for two weeks. The more you vote, the higher your rank." },
		{ "amount", text = function(player) return ("So far you earned %d votes."):format(rathleton.votes(player:own())) end },
		{
			"status",
			text = function(player)
				local own = player:own()
				local rank = rathleton.ranks[rathleton.rank(own)]
				return (rank and ("Your current citizen rank is %s."):format(rank.name) or "Currently, you have no citizen rank.")
					.. (rathleton.next_rank(own) and " You can ask me for a {promotion}." or "")
			end,
		},
		{
			"promotion",
			text = function(player)
				local own = player:own()
				local rank = rathleton.promote(own)
				if not rank then
					return "You have not cast enough votes for a promotion yet."
				end
				return ("You cast %d votes. I will promote your citizen rank to %s. Congratulations, %s! From now on, you can cast your votes on new topics."):format(rathleton.cast(own), rank.name, own:name())
			end,
		},
	},
})

local order = { "shortcut", "dungeon", "boss", "raid" }
local choosing = {} -- { topic, option, amount }, by the number of the player

local function is_open(player, topic)
	return rathleton.rank(player) >= rathleton.topics[topic].rank
end

local function open_topics(player)
	local names = {}
	for _, topic in ipairs(order) do
		if is_open(player, topic) then
			names[#names + 1] = "{" .. topic .. "}"
		end
	end
	local last = table.remove(names)
	return #names > 0 and table.concat(names, ", ") .. " or " .. last or last
end

-- What is said of the project that the Dark Trails ask for.
local function funds(player, message, state)
	local seeks = player:quest(TRAILS .. "Mission07") == 1 and player:quest(TRAILS .. "Mission08") < 1
	if MsgContains(message, "funding") then
		if not seeks or rathleton.votes(player) < 1 then
			return "You can't vote yet."
		end
		choosing[player:number()] = { funding = "asked" }
		return {
			("So far you earned %d votes. Each single vote can be spent on a different topic or you're also able to cast all your votes on one voting. ..."):format(rathleton.votes(player)),
			"Well in the topic b you have the possibility to vote for the funding of the {archives}, import of bug {milk} or street {repairs}.",
		}
	elseif state and state.funding == "asked" and MsgContains(message, "archives") then
		state.funding = "amount"
		return ("How many of your %d votes do you want to cast?"):format(rathleton.votes(player))
	elseif state and state.funding == "amount" and MsgContains(message, "1") then
		state.funding = "sure"
		return "Did I get that right: You want to cast 1 of your votes on funding the {archives}?"
	elseif state and state.funding == "sure" and MsgContains(message, "yes") then
		choosing[player:number()] = nil
		if rathleton.fund(player) then
			player:set_quest(TRAILS .. "Mission08", 1)
			return "Thanks, you successfully cast your vote. Feel free to continue gathering votes by helping the city! Farewell."
		end
		return "You can't vote yet."
	end
end

local function votes(player, message, state)
	local who = player:number()
	if MsgContains(message, "topic") then
		return ("Today you might vote for a %s. If you are interested some {background} information, feel free to ask me."):format(open_topics(player))
	elseif state and state.amount then
		choosing[who] = nil
		if MsgContains(message, "yes") and rathleton.vote(player, state.topic, state.option, state.amount) then
			return "Thanks, you successfully cast your vote. Feel free to continue gathering votes by helping the city! Farewell."
		end
		return "Then not."
	elseif state and state.option then
		local amount, has = tonumber(message:match("%d+")), rathleton.votes(player)
		if not amount or amount < 1 or amount > has then
			return ("You have %d votes. How many of them do you want to cast?"):format(has)
		end
		state.amount = amount
		return ("Did I get that right: You want to cast %d of your votes on %s?"):format(amount, state.option.told)
	elseif state and state.topic then
		for _, option in ipairs(rathleton.topics[state.topic].options) do
			if MsgContains(message, option.word) then
				state.option = option
				return ("How many of your %d votes do you want to cast?"):format(rathleton.votes(player))
			end
		end
	end
	for _, topic in ipairs(order) do
		if MsgContains(message, topic) and is_open(player, topic) then
			if rathleton.votes(player) < 1 then
				return "You have no votes left. Help the city to earn some."
			end
			choosing[who] = { topic = topic }
			return {
				("So far you earned %d votes. Each single vote can be spent on a different topic, but you can also cast all your votes on one voting. ..."):format(rathleton.votes(player)),
				rathleton.topics[topic].asks,
			}
		end
	end
	if MsgContains(message, "background") then
		return rathleton.results()
	end
end

npcHandler:setCallback(CALLBACK_GREET, function(_, creature)
	local player = creature:own()
	choosing[player:number()] = nil
	local greeting = "Greetings! I guess you are here for the {voting}."
	if player:quest(TRAILS .. "Mission07") == 1 and player:quest(TRAILS .. "Mission08") < 1 then
		greeting = "Ah, you come just in time for the special voting about the most recent {funding} project. I guess you want to participate in it."
	elseif rathleton.next_rank(player) then
		greeting = "Welcome back, |PLAYERNAME|! You gathered enough points to advance in your citizen rank. Ask me anytime for {promotion}. Tell me if you want to participate in a {voting}."
	end
	npcHandler:setMessage(MESSAGE_GREET, greeting)
	return true
end)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, function(npc, creature, _, message)
	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local player = creature:own()
	local state = choosing[player:number()]
	local text = funds(player, message, state) or not (state and state.funding) and votes(player, message, state)
	if text then
		npcHandler:say(text, npc, creature)
	end
	return true
end)
