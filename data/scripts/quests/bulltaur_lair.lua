-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Bulltaur Lair: an ominous trashcan near the Pits of Inferno leads there.
-- Not done: 20 Years a Cook, the quest of the Draccoon that opens it.
-- ASSUMED(15.40): until then a level does.
local passages = include("quests/passages")
local at = world.position

local LEVEL = 250

passages.open({
	position = at(32799, 32365, 8),
	to = at(32874, 32377, 8),
	may = function(player)
		return player:level() >= LEVEL, ("You need at least level %d to enter."):format(LEVEL)
	end,
})
passages.open({ position = at(32875, 32376, 8), to = at(32800, 32366, 8) })
