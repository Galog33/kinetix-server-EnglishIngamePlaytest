-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The votes that the citizens of Rathleton cast and the ranks they get for them.
-- Every other Monday the topics are counted: what won is there until the next
-- count. The words, the ranks and how many votes each takes are on TibiaWiki.
local oramond, days = include("quests/oramond"), include("events/days")

local rathleton = {}

local KEPT, COUNT, WON = "quests.rathleton", "rathleton.votes", "rathleton.won"
local LAST_COUNT = "rathleton.count"
local FORTNIGHT = 14 * 24 * 60 * 60
local FIRST_MONDAY = 4 * 24 * 60 * 60 -- January 5, 1970

-- What each rank takes, all votes together.
rathleton.ranks = {
	{ name = "commoner", votes = 50, achievement = "Rathleton Commoner" },
	{ name = "inhabitant", votes = 150, achievement = "Rathleton Inhabitant" },
	{ name = "citizen", votes = 300, achievement = "Rathleton Citizen" },
	{ name = "squire", votes = 500, achievement = "Rathleton Squire" },
}

-- From which rank on, what there is to vote for, and what is there while
-- nobody has voted yet. ASSUMED(15.40): the last.
rathleton.topics = {
	shortcut = {
		rank = 0, first = "minotaurs", asks = "Well, in the topic shortcut you have the possibility to vote for shortcuts back from the {minotaur}s, {fungi} or {catacomb}s.",
		options = {
			{ name = "minotaurs", word = "minotaur", told = "the shortcut to the minotaurs" },
			{ name = "fungi", word = "fungi", told = "the shortcut to the fungi" },
			{ name = "catacombs", word = "catacomb", told = "the shortcut to the catacombs" },
		},
	},
	dungeon = {
		rank = 1, first = "wrath of evil", asks = "Well, the dungeon you have the possibility to vote for can be full of {golem}s, {minotaur}s or the {wrath} of evil.",
		options = {
			{ name = "golems", word = "golem", told = "the golems" },
			{ name = "minotaurs", word = "minotaur", told = "the minotaurs" },
			{ name = "wrath of evil", word = "wrath", told = "the wrath of evil" },
		},
	},
	boss = {
		rank = 2, first = "Glooth Fairy", asks = "Well, in this topic you have the possibility to vote for bosses: the furious moohtant {Bullwark}, the poisonous {Lisa} or the mighty {Glooth Fairy}.",
		options = {
			{ name = "Bullwark", word = "bullwark", told = "Bullwark" },
			{ name = "Lisa", word = "lisa", told = "Lisa" },
			{ name = "Glooth Fairy", word = "glooth fairy", told = "the Glooth Fairy" },
		},
	},
	raid = {
		rank = 3, asks = "Well in the topic raid you have the possibility to vote for {minotaurs}, {mechanical creatures} or {wild life}.",
		options = {
			{ name = "minotaurs", word = "minotaur", told = "minotaurs" },
			{ name = "mechanical creatures", word = "mechanical creature", told = "mechanical creatures" },
			{ name = "wild life", word = "wild life", told = "wild life" },
		},
	},
}

local function kept(player)
	return player:data(KEPT) or { cast = 0, rank = 0, chosen = {} }
end

function rathleton.votes(player)
	return math.max(0, oramond.get(player, "VotingPoints"))
end

function rathleton.cast(player)
	return kept(player).cast
end

function rathleton.rank(player)
	return kept(player).rank
end

-- The next rank, if its votes were cast already.
function rathleton.next_rank(player)
	local mine = kept(player)
	local rank = rathleton.ranks[mine.rank + 1]
	return rank and mine.cast >= rank.votes and rank or nil
end

function rathleton.promote(player)
	local rank, mine = rathleton.next_rank(player), kept(player)
	if rank then
		mine.rank = mine.rank + 1
		player:set_data(KEPT, mine)
		player:achieve(rank.achievement)
	end
	return rank
end

-- Whether every option of a topic got a vote of this player.
function rathleton.has_chosen_all(player, topic)
	local chosen = kept(player).chosen
	for _, option in ipairs(rathleton.topics[topic].options) do
		if not chosen[topic .. "." .. option.name] then
			return false
		end
	end
	return true
end

function rathleton.vote(player, topic, option, amount)
	if amount < 1 or amount > rathleton.votes(player) then
		return false
	end
	oramond.add(player, "VotingPoints", -amount)
	local mine, all, key = kept(player), world.data(COUNT) or {}, topic .. "." .. option.name
	mine.cast, mine.chosen[key] = mine.cast + amount, true
	player:set_data(KEPT, mine)
	all[key] = (all[key] or 0) + amount
	world.set_data(COUNT, all)
	return true
end

-- The one vote for the archives, which counts for the rank as any other.
function rathleton.fund(player)
	if rathleton.votes(player) < 1 then
		return false
	end
	oramond.add(player, "VotingPoints", -1)
	local mine = kept(player)
	mine.cast = mine.cast + 1
	player:set_data(KEPT, mine)
	return true
end

-- What the city chose the last time.
function rathleton.won(topic)
	return (world.data(WON) or {})[topic] or rathleton.topics[topic].first
end

-- Counts the votes if two weeks have passed. A topic without votes stays.
function rathleton.count()
	local now = math.floor((days.save_before(time()) - FIRST_MONDAY) / FORTNIGHT)
	local last = world.data(LAST_COUNT)
	if last == now then
		return
	end
	world.set_data(LAST_COUNT, now)
	if not last then
		return
	end
	local all, won = world.data(COUNT) or {}, world.data(WON) or {}
	for topic, told in pairs(rathleton.topics) do
		local most = 0
		for _, option in ipairs(told.options) do
			local votes = all[topic .. "." .. option.name] or 0
			if votes > most then
				won[topic], most = option.name, votes
			end
		end
	end
	world.set_data(WON, won)
	world.set_data(COUNT, nil)
end

-- What the board and Marvin tell.
function rathleton.results()
	local boss = rathleton.won("boss")
	return {
		("The citizens of Rathleton voted for the shortcut back from the %s."):format(rathleton.won("shortcut")),
		("The citizens of Rathleton voted for the %s in the dungeon."):format(rathleton.won("dungeon")),
		("The citizens of Rathleton voted for %s."):format(boss),
	}
end

return rathleton
