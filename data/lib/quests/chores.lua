-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Tasks that an NPC gives again and again, one at a time, with a rest between
-- them. Each player has one state of each keeper of chores:
--
--     local chores = include("quests/chores").new("curos", 20 * 3600)
--     chores.current(player)          -- the name of the one they are on, or nil
--     chores.start(player, "milk")
--     chores.advance(player, "milk")  -- did what was asked for, if on that one
--     chores.is_done(player)
--     chores.finish(player)           -- told about it: the rest begins
--     chores.rests(player)            -- seconds until the next one
local chores = {}

function chores.new(name, rest)
	local ON, DONE, WAIT = "chores." .. name, "chores." .. name .. ".done", "chores." .. name
	local mine = {}

	function mine.current(player)
		return player:data(ON)
	end

	function mine.start(player, chore)
		player:set_data(ON, chore)
		player:set_data(DONE, nil)
	end

	function mine.is_done(player)
		return player:data(DONE) == true
	end

	function mine.advance(player, chore)
		if mine.current(player) ~= chore or mine.is_done(player) then
			return false
		end
		player:set_data(DONE, true)
		return true
	end

	function mine.finish(player)
		player:set_data(ON, nil)
		player:set_data(DONE, nil)
		player:start_wait(WAIT, rest)
	end

	function mine.rests(player)
		return player:wait_left(WAIT)
	end

	return mine
end

return chores
