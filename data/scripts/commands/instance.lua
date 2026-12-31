-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What the window of instances does, for clients that do not have it.
on.say({
	words = "!instance",
	about = "Enters the instance of the hunt you are at, or leaves it. For a boss, with room, chooses the common room.",
	takes = { { "where", "choice", of = { "room" }, optional = true } },
	run = function(player, given)
		if world.choose_boss_room(player, given.where ~= "room") then
			return
		elseif player:in_instance() then
			player:leave_instance()
			return
		end
		local ok, reason = player:enter_instance()
		if not ok then
			player:refuse(reason)
		end
	end,
})
