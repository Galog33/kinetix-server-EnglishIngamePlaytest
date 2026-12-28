-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The New Frontier, the quest of Farmine. `Questline` goes from 1, as Ongulf
-- sends the player out, to 29 at its end.
local farmine = include("quests/storyline").new("U8_54.TheNewFrontier.")

-- Second mission: the three trees for the beavers, as Melfar marks them on the
-- map of the player.
local TREES, CIRCLE = { { 32474, 31947 }, { 32515, 31927 }, { 32458, 31997 } }, 2

function farmine.mark_the_trees(player)
	for number, tree in ipairs(TREES) do
		player:mark_map(world.position(tree[1], tree[2], 7), CIRCLE, "Tree " .. number)
	end
end

-- Fifth mission: six people who have to be convinced, each in their own way.
-- What a player may try, and how it stands with each one.
local APPROACHES = { "flatter", "threaten", "impress", "bluff", "plea", "reason" }
local ASKED, ANGRY, CONVINCED = 1, 2, 3

-- ASSUMED(15.40): how often what may go either way works.
local LUCK = 2 -- one in two

-- The answers of one of them, to put before all others:
--
-- name    as in the quest
-- opens   what is said to "farmine"
-- wins    what convinces, by the word: what is said to it
-- fails   what does not. A word in both may go either way
-- angry   what is said to "farmine" after a failure
-- bribe   the type of the gift that brings another chance
-- again   what is said as it is given
function farmine.negotiation(given)
	local quest = "Mission05." .. given.name

	local function stands(at)
		return function(player)
			player = player:own()
			return farmine.at(player) == 14 and farmine.get(player, quest) == at
		end
	end
	local function ends(at)
		return function(player)
			farmine.set(player:own(), { [quest] = at })
		end
	end

	local tries = {}
	for _, word in ipairs(APPROACHES) do
		local wins, fails = given.wins[word], given.fails[word]
		if wins then
			tries[#tries + 1] = {
				word, text = wins, reset = true, action = ends(CONVINCED),
				when = fails and function() return math.random(LUCK) == 1 end or nil,
			}
		end
		if fails then
			tries[#tries + 1] = { word, text = fails, reset = true, action = ends(ANGRY) }
		end
	end

	return {
		{ "farmine", when = stands(ASKED), text = given.opens, answers = tries },
		{
			"farmine",
			when = stands(ANGRY),
			text = given.angry,
			answers = {
				{
					"yes",
					when = function(player) return player:own():carries(given.bribe) > 0 end,
					text = given.again,
					action = function(player)
						if player:own():take(given.bribe, 1) then
							ends(ASKED)(player)
						end
					end,
					answers = tries,
				},
				{ "yes", text = "Then come back when you have it with you.", reset = true },
			},
		},
	}
end

return farmine
