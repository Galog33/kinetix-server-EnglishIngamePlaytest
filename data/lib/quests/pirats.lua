-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The points that Eustacio counts for who fights the pirats.
local pirats = {}

local POINTS = "quests.pirats.points"
pirats.PIED_PIPER, pirats.EACH = 5000, 3
pirats.names = { "Pirat Artillerist", "Pirat Bombardier", "Pirat Cutthroat", "Pirat Mate", "Pirat Scoundrel" }

function pirats.points(player)
	return player:data(POINTS) or 0
end

function pirats.earn(player, points)
	player:set_data(POINTS, pirats.points(player) + points)
end

return pirats
