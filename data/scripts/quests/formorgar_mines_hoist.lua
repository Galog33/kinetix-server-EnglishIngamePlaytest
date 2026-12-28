-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The hoist of the Formorgar Mines, for who found how it works. In the middle
-- a lever tells whether it goes up or down.
local places, passages = include("quests/places"), include("quests/passages")
local at = world.position

local ICE = "U8_0.TheIceIslands.FormorgarMinesHoist"

local function knows(player)
	return player:quest(ICE .. "Skeleton") == 1 and player:quest(ICE .. "Chest") == 1,
		"You must first find the hoist instruction before using it."
end

passages.open({ position = { at(32157, 31126, 9), at(32157, 31126, 11) }, to = at(32157, 31125, 10), may = knows })

passages.open({
	position = at(32157, 31126, 10),
	may = knows,
	to = function()
		return at(32157, 31125, places.find(places.LEVER, at(32156, 31125, 10)) and 11 or 9)
	end,
})
