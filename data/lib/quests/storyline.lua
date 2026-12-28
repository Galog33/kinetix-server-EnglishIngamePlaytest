-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Quests that are one long story: a single number, `Questline`, tells how far a
-- player is, and the other values are for the quest log, for doors and so on.
-- `storyline.new(prefix, "QuestLine")` is for one that has another name for it.
--
--     local story = storyline.new("U8_54.TheNewFrontier.")
--
--     story.at(player)                      -- how far they are
--     story.get(player, "Mission01")        -- another value; 0 without one
--     story.set(player, { Mission01 = 2 })
--
-- And what an NPC says to who is there, to put among its answers:
--
--     story.step({ from = 1, says = "Go and find the way.", to = 2, sets = { Mission01 = 1 } })
--
-- from     where a player has to be; or { first, last }
-- word     what they say; "mission" if it does not say
-- says     what is said to that
-- to       where the story goes
-- sets     other values, by name
-- when     when(player), for one more rule
-- run      run(player), after all that
-- yes, no, answers  what comes after the question, instead of going on at
--          once. `story.moves` makes the action of one of these answers
local storyline = {}

local known = {
	from = 1, word = 1, also = 1, says = 1, to = 1, sets = 1, when = 1, run = 1, yes = 1, no = 1, answers = 1,
}

function storyline.new(prefix, number)
	number = number or "Questline"
	local story = { QUEST = prefix }

	function story.at(player)
		return player:quest(prefix .. number)
	end

	function story.get(player, name)
		return player:quest(prefix .. name)
	end

	function story.set(player, values)
		for name, value in pairs(values) do
			player:set_quest(prefix .. name, value)
		end
	end

	-- What an answer does: `to`, `sets` and `run`, as above.
	function story.moves(given)
		return function(player)
			player = player:own()
			if given.to then
				story.set(player, { [number] = given.to })
			end
			if given.sets then
				story.set(player, given.sets)
			end
			if given.run then
				given.run(player)
			end
		end
	end

	function story.step(given)
		for option in pairs(given) do
			if not known[option] then
				error(("a step has no option '%s'"):format(tostring(option)), 2)
			end
		end
		local from = type(given.from) == "table" and given.from or { given.from, given.from }
		local asks = given.yes or given.no or given.answers
		return {
			given.word or "mission",
			also = given.also,
			text = given.says,
			when = function(player)
				player = player:own()
				local at = story.at(player)
				return at >= from[1] and at <= from[2] and (not given.when or given.when(player)) and true or false
			end,
			action = (given.to or given.sets or given.run) and story.moves(given) or nil,
			reset = not asks or nil,
			yes = given.yes,
			no = given.no,
			answers = given.answers,
		}
	end

	return story
end

return storyline
