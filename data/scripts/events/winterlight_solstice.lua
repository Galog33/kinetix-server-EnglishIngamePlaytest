-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Winterlight Solstice: the island of the Percht Queen is always on the map, but
-- the boat of Svargrond only sails during the event. What happens on the island
-- is in scripts/quests/percht_island.lua and scripts/fights.
-- An event begins, and ends, as the server starts.
local at = world.position

local BOAT, BOAT_BACK = 35744, 35745 -- action ids
local ISLAND, SVARGROND = at(33776, 31111, 7), at(32326, 31105, 7)
local STAFF, PORTAL = 4, 1949
-- The underground of the Soul War begins right to the east, so each floor has
-- its own limit.
local island = world.region({
	areas = { { 33740, 30990, 33905, 31135, 5, 7 }, { 33740, 30990, 33880, 31135, 8 }, { 33740, 30990, 33865, 31135, 9 } },
})
-- The map sends these two to the open sea. The way in leads nowhere by itself:
-- its script only lets perchts pass.
local WAY_OUT, WAY_IN = { from = at(33790, 31106, 9), to = at(33808, 31090, 9) }, { from = at(33807, 31090, 9), to = at(0, 0, 0) }

local is_on = false

local function travel(player, to)
	world.effect(player:position(), "teleport")
	player:teleport(to)
	world.effect(to, "teleport")
end

on.use({
	action_id = BOAT,
	run = function(use)
		if is_on then
			travel(use.player, ISLAND)
		else
			use.player:message("This boat only sails during the Winterlight Solstice.")
		end
	end,
})

on.use({ action_id = BOAT_BACK, run = function(use) travel(use.player, SVARGROND) end })

-- Who logged out on the island comes back after the event.
on.login(function(player)
	if not is_on and player:rank() < STAFF and island:contains(player:position()) then
		travel(player, SVARGROND)
	end
end)

on.startup(function()
	is_on = world.has_event("Winterlight Solstice")
	for _, portal in ipairs({ WAY_OUT, WAY_IN }) do
		local tile = world.tile(portal.from)
		local item = tile and tile:item(PORTAL)
		if item then
			item:lead_to(portal.to)
		end
	end
end)
