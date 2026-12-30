local oramond = include("quests/oramond")

-- Whoever has the devices is at PROBING; READY is who already brought data.
local MISSION, FAVOURS, PROBING, READY = "Probing.Mission", "Probing.Favours", 1, 2
local DETECTOR, DEVICE, PRINTOUT = 21192, 21208, 21301
local NEW_ONES_AFTER = 30 * 60
local asked = {}

local function mission(player)
	return oramond.get(player:own(), MISSION)
end

local function is_probing(player)
	return mission(player) == PROBING
end

local function favours(player)
	return math.max(0, oramond.get(player:own(), FAVOURS))
end

local function hand_out(player)
	local own = player:own()
	own:hand(DETECTOR, 1)
	own:hand(DEVICE, 1)
	own:start_wait("probing_device", NEW_ONES_AFTER)
end

local function begin(player)
	oramond.begin(player:own())
	oramond.set(player:own(), MISSION, PROBING)
	hand_out(player)
end

local npcHandler = npc("Doubleday", {
	job = "trader",
	outfit = { look = 132, head = 20, body = 57, legs = 39, feet = 20 },
	messages = {
		greet = "Hello there, hmm just... just wait right there, I'll be with you in a second. Just getting this {experiment} done...",
	},
})

local offers_the_probe = {
	text = {
		"Because of my {experiments} with the {glooth}, some things in the new sewers of Rathleton aren't exactly 'in order' anymore - if you follow me. A sort of mushroom has formed down there and some... 'things' now nest in the lower drainage areas. ...",
		"Could you please just go down there and check if this is caused by... my... version of the {glooth}? You know, just some experiments I did to alter the basic elemental structure of the {glooth}, nothing personal. ...",
		"If you'd just take this very tiny probing device I designed to analyse the {coloured glooth} and, you know, go down there and place it - oh, and I'll also give you this really tiny {detector}, modified to find a spot where to place the {probe} - so?",
	},
	yes = {
		text = "Very nice, there you go! Just bring me the printout from the probe after deploying it! You can request a new probing {device} or a new {detector} if you lose it - but it takes some time for me to get a new one ready so be careful with that stuff.",
		action = begin, reset = true,
	},
	no = "A pity. Come back if you change your mind.",
}

-- The same as an answer to these words.
local function probe(words, when)
	local row = { when = when }
	for index, word in ipairs(words) do
		row[index] = word
	end
	for option, value in pairs(offers_the_probe) do
		row[option] = value
	end
	return row
end

local function may_have_new_ones(player)
	return is_probing(player) and player:own():wait_left("probing_device") <= 0
end

local new_ones = {
	text = {
		"To actually 'find' a suitable location to deploy the probing device for my measurements, you should use my mono detector. The device detects singular chemical structures of any material or fabric I feed it with and signals it! ...",
		"If you have lost your detector or your probing device, I can hand out another - it will take some time, however. Do you need a new one?",
	},
	yes = {
		text = "Alright, there you go - please, try to be more careful with my equipment next time!",
		reset = true,
		action = function(player)
			if may_have_new_ones(player) then
				hand_out(player)
			end
		end,
	},
	no = "Good, good. Take care of them.",
}

local function asks_for_new_ones(word)
	return {
		word, when = may_have_new_ones, text = new_ones.text, yes = new_ones.yes, no = new_ones.no,
	}, {
		word, when = is_probing, text = "You must wait until the detector is ready again.", reset = true,
	}
end

local new_detector, no_detector = asks_for_new_ones("detector")
local new_device, no_device = asks_for_new_ones("device")

-- ASSUMED(15.40): his words here.
local combinatorics = {
	"combinatorics",
	text = function(player)
		return ("In the new sewers, some things have to be put in order: glooth golems, devourers and glooth anemones, one after the other as your notes say. You have %d consecutive chains. Do you want to report them?"):format(oramond.chains(player:own()))
	end,
	yes = {
		text = function(player)
			local chains = oramond.report_chains(player:own(), FAVOURS)
			return chains > 0 and ("Fascinating! That's %d chains, I will remember them. You can {exchange} them for votes."):format(chains)
				or "There is nothing to report yet. Be careful with the order, a single mistake ruins it all!"
		end,
		reset = true,
	},
	no = { text = "Take your time. But a single mistake ruins it all!", reset = true },
}

npcHandler:answers({
	combinatorics,
	{
		"experiment",
		when = function(player)
			return mission(player) < PROBING
		end,
		text = {
			"Yes, well I am working on something very time-consuming at the moment. You see, a lot of us don't have time to go out much, to converse even just to meet and talk about recent discoveries. ...",
			"So I thought about a device to help communication in this wonderful city. I already had a helper, he was easily... 'stressed' and quit. Didn't have time to find a new one. ...",
			"So, if you'd like to help - there is a lot to do for me to bring my plans to fruition - and if you help me, you will earn my {votes} for the {magistrate} in turn! Are you in?",
		},
		yes = {
			text = {
				"Good! Quite good! You know, there are actually several things I want you to address. ...",
				"First, there is the problem with {communication}, second I need someone to {probe} part of the sewers and last - {combinatorics}!",
			},
			answers = { probe({ "probe" }), combinatorics },
		},
		no = "A pity. Come back if you change your mind.",
	},
	{
		"probe", reset = true,
		when = function(player)
			return is_probing(player) and player:own():carries(PRINTOUT) > 0
		end,
		text = {
			"Very good, these readings do tell me a lot - the coloured glooth may be instable but it has some... 'interesting' effects on its surroundings. Oh - no worries, you will be perfectly safe. I will also take back my detector now, thanks. ...",
			"Feel free to help me deploy more probes whenever you like.",
		},
		action = function(player)
			local own = player:own()
			local printouts = own:carries(PRINTOUT)
			if printouts > 0 and own:take(PRINTOUT, printouts) then
				if own:carries(DETECTOR) > 0 then
					own:take(DETECTOR, 1)
				end
				oramond.add(own, FAVOURS, printouts)
				oramond.set(own, MISSION, READY)
				own:set_quest("U10_50.DarkTrails.OramondTaskProbing", 1)
			end
		end,
	},
	{
		"probe", when = is_probing, reset = true,
		text = "Just bring me the printout from the probe after deploying it! If you lost my equipment, ask me for a new {detector}.",
	},
	probe({ "probe" }),
	{
		"exchange",
		when = function(player)
			return favours(player) > 0
		end,
		text = function(player)
			return ("Well, let's see, you helped me %d times before exchanging any votes - how many votes do you want me to give you in exchange?"):format(favours(player))
		end,
		answers = {
			{
				"%d+",
				when = function(player, found)
					local votes = tonumber(found[1])
					if votes and votes >= 1 and votes <= 10000 then
						asked[player:getId()] = votes
						return true
					end
				end,
				text = function(player)
					return ("Alright then, that's %d vote(s) you want - I won't take them back, are you sure?"):format(asked[player:getId()])
				end,
				answers = {
					{
						"yes", reset = true,
						when = function(player)
							return asked[player:getId()] <= favours(player)
						end,
						text = function(player)
							return ("Good, you just gained %d genuine votes in the magistrate!"):format(asked[player:getId()])
						end,
						action = function(player)
							local votes = asked[player:getId()]
							oramond.vote(player:own(), FAVOURS, votes, votes)
						end,
					},
					{
						"yes", reset = true,
						text = "Hey, let's try to be reasonable here, alright? That's a bit too much for what you did, isn't it? It may seem that way but the number of votes I can offer isn't limitless.",
					},
					{ "no", text = "As you wish.", reset = true },
				},
			},
		},
	},
	{ "exchange", text = "You have to help me first before I can give you any votes.", reset = true },
	new_detector, no_detector, new_device, no_device,
})
