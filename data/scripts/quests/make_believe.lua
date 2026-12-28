-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The way to the bosses of Make Believe. In the official game their portals are
-- in the room of Wayland Smythers, in the Radiant Ascendancy, which this map
-- does not have: here a portal beside him, in the temple of Thais, leads to a
-- hall with them. Mimar Haffar opens the way to Maior Domus, and Maior Domus
-- the way to Phosphorus; a win on the learning difficulty does not count.
-- ASSUMED(15.40): the Elite Fanatics are only for the first time: after that
-- the portal goes straight to Phosphorus. So are the words for who may not pass.
local make_believe, places = include("quests/make_believe"), include("quests/places")

local at = world.position
local STAFF = 4 -- the least rank that no rule holds back

local PORTAL = 34111
local TEMPLE, HALL = at(32373, 32240, 7), at(34328, 32327, 4)

local ways = {
	{ from = TEMPLE, to = HALL },
	{ from = at(34328, 32331, 4), to = at(32372, 32241, 7) },
	{ from = at(34323, 32323, 4), to = at(34328, 32363, 10) },
	{ from = at(34328, 32323, 4), to = at(34330, 32393, 4), after = "Mimar Haffar" },
	{ from = at(34333, 32323, 4), to = at(34330, 32423, 4), after = "Maior Domus", at_first = at(34328, 32456, 4) },
}

local function may_pass(player, boss)
	return not boss or player:rank() >= STAFF or player:difficulty_beaten(boss) > 0
end

for _, way in ipairs(ways) do
	on.step_in({
		position = way.from,
		run = function(step)
			local player = step.creature
			if not player:is_player() then
				return
			elseif not may_pass(player, way.after) then
				player:message(("You have to defeat %s first."):format(way.after))
				return player:teleport(HALL)
			end
			local to = way.at_first and not player:data(make_believe.PASSED) and way.at_first or way.to
			player:teleport(to)
			world.effect(to, "teleport")
		end,
	})
end

on.startup(function()
	if world.tile(TEMPLE) then
		places.put(PORTAL, TEMPLE)
	end
end)
