-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Spike: the fame that its tasks give, which Gnommander takes for prizes.
local spike = {}

local FAME = "U10_20.SpikeTaskQuest.Spike_Fame_Points"

function spike.fame(player)
	return player:quest(FAME)
end

function spike.praise(player)
	player:set_quest(FAME, player:quest(FAME) + 1)
	player:message("You have received a fame point.")
end

-- False, taking nothing, if it has less.
function spike.spend(player, points)
	local fame = player:quest(FAME)
	if fame < points then
		return false
	end
	player:set_quest(FAME, fame - points)
	return true
end

return spike
