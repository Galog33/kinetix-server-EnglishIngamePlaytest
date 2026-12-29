-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Those who only stay in the world during an event of the year.
-- ASSUMED(15.40): the exact tiles; the sources only tell the part of the city.
local gathering = include("events/gathering")
local at = world.position

local function during(event)
	return function() return world.has_event(event) end
end

local visitors = {
	{ name = "Ned Nobel", at = at(32652, 31700, 7), when = during("New Year") }, -- northeast of the entrance of Ab'Dendriel
	{ name = "Valentina", at = at(32271, 32052, 7), when = during("Valentine's Day") }, -- Greenshore
	{ name = "Rosemarie", at = at(32606, 32763, 7), when = during("Flower Month") }, -- Port Hope
	{ name = "Jean Pierre", at = at(33066, 32530, 6), when = during("Hot Cuisine") }, -- west of the blue djinns
	-- At the crossroads of Thais in the whole month, longer than the event.
	{ name = "Hoaxette", at = at(32369, 32215, 7), when = function() return date("*t", time()).month == 4 end },
	{ name = "Desmond Cheers", at = at(32347, 32222, 6), when = function() return world.calendar_is_on() end }, -- depot of Thais
}

local LOOK_EVERY = 60

local function look()
	for _, visitor in ipairs(visitors) do
		local wanted = visitor.when()
		if wanted and not visitor.here then
			visitor.here = gathering.visitor(visitor.name, visitor.at)
		elseif not wanted and visitor.here then
			if visitor.here:exists() then
				world.effect(visitor.here:position(), "teleport")
				visitor.here:send_away()
			end
			visitor.here = nil
		end
	end
end

on.startup(look)
on.every(LOOK_EVERY, look)
