-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Every pirat that someone fought is worth points with Eustacio.
-- ASSUMED(15.40): wherever they are; players only tell the points of those that
-- come ashore.
local hunts, pirats = include("quests/hunts"), include("quests/pirats")

for _, name in ipairs(pirats.names) do
	hunts.each({
		monster = name,
		run = function(player) pirats.earn(player, pirats.EACH) end,
	})
end
