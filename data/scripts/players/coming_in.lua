-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Where a character comes in without premium, and the channels it finds open.
local DAWNPORT_TUTORIAL, DAWNPORT, THAIS = 1, 2, "Thais"
local FREE_TOWNS = {
	["Ab'Dendriel"] = true, Carlin = true, Kazordoon = true, Thais = true, Venore = true, Rookgaard = true,
	Dawnport = true, ["Dawnport Tutorial"] = true, ["Island of Destiny"] = true,
	Newhaven = true, ["Rookgaard Tutorial Island"] = true,
}
local CITIZEN = { male = 128, female = 136, colours = { 114, 120, 132, 115 } }

-- A house without premium is given up at the server save, by the server.
on.login(function(player)
	local town, home = world.town(player:town()), world.town(THAIS)
	if not town or not home or FREE_TOWNS[town.name] or player:is_premium() then
		return
	end
	player:set_town(THAIS)
	player:teleport(home.temple)
	player:set_look(player:is_male() and CITIZEN.male or CITIZEN.female, CITIZEN.colours)
	player:refuse("Your premium time has expired!")
end)

on.login(function(player)
	player:open_channel("world")
	local town = player:town()
	if town ~= DAWNPORT and town ~= DAWNPORT_TUTORIAL then
		player:open_channel("advertising")
		player:open_channel("guild") -- only of who is in one
	end
end)
