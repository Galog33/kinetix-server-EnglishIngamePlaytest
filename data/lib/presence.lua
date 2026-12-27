-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What the players in the world are doing, for lists of them.
local presence = {}

local IDLE_AFTER = 5 * 60 -- seconds

-- "training", "idle" or "active".
function presence.of(player)
	if player:is_training() then
		return "training"
	end
	return player:idle_time() >= IDLE_AFTER and "idle" or "active"
end

-- Everyone `viewer` may know about: hidden staff only shows to the staff.
function presence.seen_by(viewer)
	local GAMEMASTER = 4
	local list = {}
	for _, player in ipairs(world.players()) do
		if viewer:rank() >= GAMEMASTER or not player:is_hidden() then
			list[#list + 1] = player
		end
	end
	return list
end

return presence
