-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Podzilla, the plant that walks the sea: Captain Seahorse sails into its mouth,
-- and vortices join the floors.
-- Not done: the quest against Doctor Marrow and its rooms.
-- ASSUMED(15.40): where each vortex stands and comes out; players tell only
-- that one leads to the stalk and another to the plant people.
local passages = include("quests/passages")
local at = world.position

local VORTEX = 22761
local EDRON = at(33175, 31764, 6)

-- Those the map has, between the mouth and the maw.
passages.open({ position = at(33815, 31997, 7), to = at(33818, 31998, 7) })
passages.open({ position = at(33817, 31998, 7), to = at(33814, 31997, 7) })

local ways = {
	{ at(33832, 32021, 7), EDRON },
	{ at(33810, 31986, 7), at(33830, 31986, 8) },
	{ at(33832, 31986, 8), at(33811, 31988, 7) },
	{ at(33812, 32013, 8), at(33812, 32010, 9) },
	{ at(33812, 32012, 9), at(33812, 32011, 8) },
}
on.startup(function()
	for _, way in ipairs(ways) do
		world.create(VORTEX, 1, way[1])
	end
end)
for _, way in ipairs(ways) do
	passages.open({ position = way[1], to = way[2] })
end
