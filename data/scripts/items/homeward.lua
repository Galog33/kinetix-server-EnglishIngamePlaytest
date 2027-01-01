-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Items that take their owner somewhere.
local TEMPLE_SCROLL, ADVENTURERS_STONE = 25718, 16277

local function travel(player, to)
	local from = player:position()
	if player:teleport(to) then
		world.effect(from, "teleport")
		world.effect(to, "teleport")
		return true
	end
end

on.use({
	type = TEMPLE_SCROLL,
	run = function(use)
		local player = use.player
		if player:in_instance() then
			world.effect(player:position(), "poff")
			return player:refuse("You cannot use this to leave an instance.")
		elseif not player:may_leave() then
			world.effect(player:position(), "poff")
			return player:refuse("You can't use this when you're in a fight.")
		end
		local home = world.town(player:town())
		if not home then
			return player:refuse("Sorry, not possible.")
		elseif travel(player, home.temple) then
			use.item:remove(1)
		end
	end,
})

-- The middle of each temple, and the number of its town: who comes back from
-- the guild gets there again.
local temples = {
	{ 5, { 32727, 31632, 32736, 31639, 7 } }, -- Ab'Dendriel
	{ 6, { 32358, 31777, 32364, 31787, 7 } }, -- Carlin
	{ 7, { 32642, 31921, 32656, 31929, 11 } }, -- Kazordoon
	{ 8, { 32365, 32231, 32374, 32243, 7 } }, -- Thais
	{ 9, { 32953, 32072, 32963, 32081, 7 } }, -- Venore
	{ 10, { 33188, 32844, 33201, 32857, 8 } }, -- Ankrahmun
	{ 11, { 33208, 31803, 33225, 31819, 8 } }, -- Edron
	{ 12, { 33018, 31514, 33032, 31531, 11 } }, -- Farmine
	{ 13, { 33210, 32450, 33217, 32457, 1 } }, -- Darashia
	{ 14, { 32313, 32818, 32322, 32830, 7 } }, -- Liberty Bay
	{ 15, { 32590, 32740, 32600, 32750, 7 } }, -- Port Hope
	{ 16, { 32209, 31130, 32215, 31136, 7 } }, -- Svargrond
	{ 17, { 32785, 31275, 32789, 31279, 7 } }, -- Yalahar
	{ 18, { 33444, 31313, 33452, 31324, 9 } }, -- Gray Beach
	{ 20, { 33586, 31895, 33602, 31902, 6 } }, -- Rathleton
	{ 21, { 33510, 32360, 33516, 32365, 6 } }, -- Roshamuul
	{ 22, { 33916, 31474, 33926, 31480, 5 } }, -- Issavi
}
for _, temple in ipairs(temples) do
	temple.region = world.region({ areas = { temple[2] } })
end
local GUILD, CAME_FROM = world.position(32210, 32300, 6), "U9_80.AdventurersGuild.Stone"

on.use({
	type = ADVENTURERS_STONE,
	run = function(use)
		local player = use.player
		local at = player:position()
		local tile = world.tile(at)
		if tile:is_protected() and not tile:is_house() then
			for _, temple in ipairs(temples) do
				if temple.region:contains(at) then
					if travel(player, GUILD) then
						player:set_quest(CAME_FROM, temple[1])
					end
					return
				end
			end
		end
		world.effect(at, "poff")
		player:message("Try to move more to the center of a temple to use the spiritual energy for a teleport.")
	end,
})

-- The way out of the guild leads back there, or home.
on.step_in({
	position = { world.position(32209, 32292, 6), world.position(32210, 32292, 6) },
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		end
		local town = world.town(player:quest(CAME_FROM))
		player:forget_quest(CAME_FROM)
		travel(player, town and town.temple or player:temple())
	end,
})
