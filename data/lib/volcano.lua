-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The volcano of Goroma, and who lives in it when it rests and when it erupts.
local volcano = {}

-- The map has who comes with the lava. On other days others live there.
-- ASSUMED(15.40): how many of each there are on those days, and how many of the
-- hatchlings are dragonlings when it erupts.
volcano.REGION = world.region({ areas = { { 32044, 32584, 32090, 32625, 2, 7 } } })
volcano.FIERY = {
	"Demon", "Diabolic Imp", "Dragon", "Dragon Hatchling", "Dragon Lord", "Dragon Lord Hatchling", "Dragonling",
	"Fire Devil", "Fire Elemental", "Hellfire Fighter",
}
local QUIET, QUIET_ON_TOP = { "Fire Devil", "Stone Golem", "Fire Elemental" }, { "Fire Devil", "Stone Golem", "Dragon" }
local ONE_DRAGONLING_IN = 6
local summit = world.region({ areas = { { 32044, 32584, 32090, 32625, 2, 4 } } })
local slopes = world.region({ areas = { { 32044, 32584, 32090, 32625, 5, 7 } } })

local comes_with_lava = {}
for _, name in ipairs(volcano.FIERY) do
	comes_with_lava[name:lower()] = true
end

local function rests(region, quiet)
	local place = 0
	region:change_births(function(name)
		if comes_with_lava[name] then
			place = place + 1
			return quiet[place % #quiet + 1]
		end
	end)
end

function volcano.rest()
	rests(slopes, QUIET)
	rests(summit, QUIET_ON_TOP)
end

function volcano.erupt()
	slopes:change_births(function() end) -- as the map has them
	summit:change_births(function(name, nth)
		if name == "dragon hatchling" and nth % ONE_DRAGONLING_IN == 0 then
			return "Dragonling"
		end
	end)
end

return volcano
