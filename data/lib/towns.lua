-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The towns of the map by their numbers, for who has to know one apart.
local towns = {
	DAWNPORT = 2, ROOKGAARD = 3, AB_DENDRIEL = 5, CARLIN = 6, KAZORDOON = 7, THAIS = 8, VENORE = 9, ANKRAHMUN = 10,
	EDRON = 11, FARMINE = 12, DARASHIA = 13, LIBERTY_BAY = 14, PORT_HOPE = 15, SVARGROND = 16, YALAHAR = 17,
	GRAY_BEACH = 18, KRAILOS = 19, RATHLETON = 20, ROSHAMUUL = 21, ISSAVI = 22, COBRA_BASTION = 24, BOUNAC = 25,
	FEYRIST = 26, BLUE_VALLEY = 32, NEWHAVEN = 33, TARGUNA = 34,
}

-- "Arrival in Thais" (hints 7 to 10), by the number of the vocation. ASSUMED(15.40): one for
-- each, in the order of the hints 3 to 6 (Combat Basics); the monk gets the
-- first.
local HINTS = { [4] = 7, [3] = 8, [1] = 9, [2] = 10 }

-- The hint for who comes to the main continent, if there is one.
function towns.arrival_hint(vocation, town)
	return town == towns.THAIS and (HINTS[vocation] or 7) or nil
end

return towns
