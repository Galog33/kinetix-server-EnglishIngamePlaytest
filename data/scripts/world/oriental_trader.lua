-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Yasir, who buys what creatures leave, comes by ship to one of three cities.
-- ASSUMED(15.40): how often, from the days that players counted. Weeks may pass
-- without him, and he may come several days in a row.
local mini_changes, places = include("mini_changes"), include("quests/places")
local at = world.position

local MAPS = "world/world_changes/oriental_trader/"
local BOARD = "Oriental ships sighted! A trader for exotic creature products may currently be visiting Carlin, Ankrahmun or Liberty Bay."
local CRY = "Hear ye! Hear ye! What a lucky and beautiful day! Visit Carlin, Ankrahmun, or Liberty Bay. Yasir, the oriental trader might be there. Gather your creature products, for this chance is rare."

mini_changes.add("oriental_trader", {
	choices = {
		{
			name = "Ankrahmun", map = "ankrahmun", stands = at(33102, 32884, 6), board = BOARD, cry = CRY,
			-- What his ship takes the place of.
			clears = {
				{ 4977, at(33096, 32882, 6) }, { 4977, at(33096, 32883, 6) }, { 4920, at(33096, 32883, 6) },
				{ 4920, at(33096, 32884, 6) }, { 4920, at(33096, 32885, 6) },
			},
		},
		{ name = "Carlin", map = "carlin", stands = at(32400, 31815, 6), board = BOARD, cry = CRY },
		{ name = "Liberty Bay", map = "libertybay", stands = at(32314, 32895, 6), board = BOARD, cry = CRY },
	},
	opens = function(city)
		for _, thing in ipairs(city.clears or {}) do
			places.take(thing[1], thing[2])
		end
		world.lay_map(MAPS .. city.map .. ".otbm")
		if not world.npc("Yasir", city.stands) then
			log.warn("Yasir could not come to " .. city.name .. ".")
		end
	end,
})
