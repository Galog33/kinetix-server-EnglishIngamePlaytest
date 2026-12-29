-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The sound of the cities, by day and by night: systems/ambience.
local places = system("ambience/ambience").places or {}
local SILENCE, EVERY = 0, 3 -- seconds

local by_part = {}
for index, place in ipairs(places) do
	for _, part in ipairs(place.parts) do
		if by_part[part] then
			log.warn(("ambience: '%s' is told of twice"):format(part))
		end
		by_part[part] = places[index]
	end
end

local heard = {} -- the sound each player hears, by its number

on.every(EVERY, function()
	local time_of_day = world.is_night() and "night" or "day"
	for _, player in ipairs(world.players()) do
		local place = by_part[world.map_part(player:position()) or ""]
		local sound, number = place and place[time_of_day] or SILENCE, player:number()
		if sound ~= (heard[number] or SILENCE) then
			heard[number] = sound
			player:hear_around(sound)
		end
	end
end)

on.logout(function(player) heard[player:number()] = nil end)
