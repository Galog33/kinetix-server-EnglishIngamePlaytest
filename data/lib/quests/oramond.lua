-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The tasks of Oramond, each of them worth a vote in the magistrate of
-- Rathleton, and how often as one likes. The things players do count for
-- themselves, so what is left after a vote is there for the next one.
local oramond = {}

oramond.QUEST = "U10_50.OramondQuest."
oramond.ROOTS, oramond.POLLEN, oramond.REPAIRS = 5, 15, 20 -- what a vote takes

local TRAILS = "U10_50.DarkTrails."

function oramond.get(player, name)
	return player:quest(oramond.QUEST .. name)
end

function oramond.set(player, name, value)
	player:set_quest(oramond.QUEST .. name, value)
end

function oramond.add(player, name, more)
	oramond.set(player, name, math.max(0, oramond.get(player, name)) + (more or 1))
end

function oramond.begin(player)
	if oramond.get(player, "QuestLine") < 1 then
		oramond.set(player, "QuestLine", 1)
	end
end

-- Pays with what was done: false if it is not enough.
function oramond.vote(player, counter, price, votes)
	if oramond.get(player, counter) < price then
		return false
	end
	oramond.add(player, counter, -price)
	oramond.add(player, "VotingPoints", votes or 1)
	return true
end

---------------------------------------------------------------- combinatorics

-- What to kill next in the new sewers, by its number. From the ninth right one
-- on, each three more make a chain, and each chain is worth a vote.
oramond.ELIGIBLE = { "Glooth Golem", "Devourer", "Glooth Anemone" }
local BEFORE_CHAINS, A_CHAIN, COMBO = 9, 3, 10
local COMBINATORICS = "Combinatorics."

function oramond.chains(player)
	return math.max(0, oramond.get(player, COMBINATORICS .. "Chains"))
end

-- ASSUMED(15.40): each next one is drawn; players only tell that the log and
-- the messages say it.
local function draw_next(player)
	oramond.set(player, COMBINATORICS .. "Next", math.random(#oramond.ELIGIBLE))
end

function oramond.next_of_chain(player)
	local wanted = oramond.get(player, COMBINATORICS .. "Next")
	if wanted < 1 then
		draw_next(player)
		wanted = oramond.get(player, COMBINATORICS .. "Next")
	end
	return oramond.ELIGIBLE[wanted]
end

function oramond.slay(player, name)
	oramond.begin(player)
	-- It begins with whatever is killed first.
	local begins = oramond.get(player, COMBINATORICS .. "Next") < 1
	local right = begins or oramond.next_of_chain(player) == name
	if not right then
		oramond.set(player, COMBINATORICS .. "Kills", 0)
		oramond.set(player, COMBINATORICS .. "Chains", 0)
	else
		oramond.add(player, COMBINATORICS .. "Kills")
		local more = oramond.get(player, COMBINATORICS .. "Kills") - BEFORE_CHAINS
		if more > 0 and more % A_CHAIN == 0 then
			oramond.add(player, COMBINATORICS .. "Chains")
			if oramond.chains(player) == COMBO then
				player:achieve("Combo Master")
			end
		end
	end
	draw_next(player)
	-- ASSUMED(15.40): the words.
	player:message(("%s Kills in a row: %d. Consecutive chains: %d. Next: %s."):format(
		right and "Right!" or "That was the wrong one!",
		math.max(0, oramond.get(player, COMBINATORICS .. "Kills")), oramond.chains(player), oramond.next_of_chain(player)
	))
end

-- Turns the chains into votes that may be taken, and begins anew.
function oramond.report_chains(player, favours)
	local chains = oramond.chains(player)
	oramond.set(player, COMBINATORICS .. "Chains", 0)
	oramond.set(player, COMBINATORICS .. "Kills", 0)
	if chains > 0 then
		oramond.add(player, favours, chains)
	end
	return chains
end

------------------------------------------------- Elliott and Jacob, the sewers

-- Whoever got the vote is at REPORTED until they ask for the abandoned part.
local WORKING, REPORTED = 1, 22

local function sewers(least, most)
	return function(player)
		local now = oramond.get(player:own(), "TheAncientSewers.Mission")
		return now >= least and (not most or now < most)
	end
end

local function has_seen_the_site(player)
	return player:own():quest(TRAILS .. "Mission05") == 1
end

local function has_repaired(player)
	return oramond.get(player:own(), "TheAncientSewers.Repairs") >= oramond.REPAIRS
end

-- What both brothers answer.
function oramond.brothers()
	return {
		{
			"abandoned sewers", when = has_seen_the_site,
			text = "I'm glad to see you back alive and healthy. Did you find anything interesting that you want to {report}?",
			answers = {
				{
					"report", reset = true,
					text = {
						"A sacrificial site? Damn, sounds like some freakish cult or something. Just great. And this ancient structure you talked about that's not part of the sewers? You'd better see the local historian about that, man. ...",
						"He can make more sense of what you found there. His name is Barazbaz. He should be in the magistrate building.",
					},
					action = function(player)
						if player:own():quest(TRAILS .. "Mission06") < 1 then
							player:own():set_quest(TRAILS .. "Mission06", 1)
						end
					end,
				},
			},
		},
		{
			"abandoned sewers", when = sewers(REPORTED), reset = true,
			text = {
				"Wow, you already did it, that's fast. I'm used to a more laid-back attitude from most people. It's a shame to risk losing you to some collapsing tunnels, but a deal is a deal. ...",
				"I hereby grant you the permission to enter the abandoned part of the sewers. Take care, man! ...",
				"If you find something interesting, come back to talk about the {abandoned sewers}.",
			},
			action = function(player)
				local own = player:own()
				if own:quest(TRAILS .. "Mission04") < 1 then
					own:set_quest(TRAILS .. "Mission04", 1)
				end
				oramond.set(own, "TheAncientSewers.Mission", 0)
			end,
		},
		{
			"abandoned sewers", reset = true,
			text = {
				"You want to enter the abandoned sewers? That's rather dangerous and not a good idea, man. That part of the sewers was not sealed off for nothing, you know? ...",
				"But hey, it's your life, bro. So here's the deal. I'll let you into the abandoned sewers if you help me with our {mission}.",
			},
		},
		{
			"mission", when = sewers(REPORTED), reset = true,
			text = "If you want to redo this task just say {abandoned sewers} to repeat it.",
		},
		{
			"mission", when = sewers(WORKING),
			text = "Elliott's keeps calling it that. It's just another job! You fixed some broken pipes and stuff? Let me check, {ok}?",
			answers = {
				{
					"ok", when = has_repaired, reset = true,
					text = "Good. Thanks, man. That's one vote you got for helping us with this. If you want to redo this task just say {abandoned sewers} to repeat it.",
					action = function(player)
						if oramond.vote(player:own(), "TheAncientSewers.Repairs", oramond.REPAIRS) then
							oramond.set(player:own(), "TheAncientSewers.Mission", REPORTED)
						end
					end,
				},
				{
					"ok", reset = true,
					text = function(player)
						return ("Nah, not enough yet. That's %d of twenty. Look for the smoke, man."):format(
							math.max(0, oramond.get(player:own(), "TheAncientSewers.Repairs"))
						)
					end,
				},
			},
		},
		{
			"mission", text = "The sewers need repair. You in?",
			yes = {
				text = "Good. Broken pipe and generator pieces, there's smoke evading. That's how you recognise them. See how you can fix them using your hands. Need about, oh, twenty of them at least repaired. Report to me or Jacob.",
				reset = true,
				action = function(player)
					local own = player:own()
					oramond.begin(own)
					oramond.set(own, "TheAncientSewers.Mission", WORKING)
					oramond.set(own, "TheAncientSewers.Door", 1)
				end,
			},
			no = "Your choice, man.",
		},
	}
end

return oramond
