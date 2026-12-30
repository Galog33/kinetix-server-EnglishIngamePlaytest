-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The three asuri of the Asura Palace. Each keeps behind a sealed door, which
-- lets in who killed what guards it in the hidden rooms, once every 20 hours.
-- ASSUMED(15.40): the kills are spent as someone goes in, she is there as the
-- first one comes, and she goes away when nobody is left.
local hunts = include("quests/hunts")
local at = world.position

local AGAIN = 20 * 3600
local SEALED = "You see the images of liches, fire and energy elementals, hydras and destroyers over the doorframe. "
	.. "They're dark and faint."

local lairs = {
	{
		boss = "The Winter Bloom", door = at(32925, 32660, 8), inside = at(32924, 32660, 8), outside = at(32926, 32660, 8),
		place = at(32920, 32660, 8), room = world.region({ areas = { { 32916, 32656, 32924, 32664, 8 } } }),
		asks = { { "Solitary Frost Dragon", 1 }, { "Greater Energy Elemental", 2 } },
	},
	{
		boss = "The Moonlight Aster", door = at(32947, 32679, 2), inside = at(32946, 32679, 2), outside = at(32948, 32679, 2),
		place = at(32943, 32680, 2), room = world.region({ areas = { { 32940, 32676, 32946, 32682, 2 } } }),
		asks = { { "Vicious Lich", 2 }, { "Vile Destroyer", 2 } },
	},
	{
		boss = "The Flaming Orchid", door = at(32959, 32679, 2), inside = at(32958, 32679, 2), outside = at(32960, 32679, 2),
		place = at(32955, 32679, 2), room = world.region({ areas = { { 32952, 32676, 32958, 32682, 2 } } }),
		asks = { { "Cave Hydra", 3 }, { "Greater Fire Elemental", 2 } },
	},
}

local function killed_by(player, name)
	return player:data("quests.asura_palace." .. name:lower():gsub(" ", "_")) or 0
end

local function set_killed(player, name, amount)
	player:set_data("quests.asura_palace." .. name:lower():gsub(" ", "_"), amount)
end

for _, lair in ipairs(lairs) do
	for _, asked in ipairs(lair.asks) do
		local name, amount = asked[1], asked[2]
		hunts.each({
			monster = name,
			run = function(player) set_killed(player, name, math.min(amount, killed_by(player, name) + 1)) end,
		})
	end

	-- ASSUMED(15.40): any of the three is enough. Tarun tells of the other half.
	hunts.each({
		monster = lair.boss,
		run = function(player) player:collect_toward("Lost Palace Raider", "asura palace", 2) end,
	})

	local function enter(player)
		local left = player:boss_wait_left(lair.boss)
		if left > 0 then
			player:message(("You have to wait %d hours and %d minutes to face %s again.")
				:format(math.floor(left / 3600), math.floor(left % 3600 / 60), lair.boss))
			return
		end
		for _, asked in ipairs(lair.asks) do
			if killed_by(player, asked[1]) < asked[2] then
				player:message(SEALED)
				return
			end
		end
		for _, asked in ipairs(lair.asks) do
			set_killed(player, asked[1], nil)
		end
		player:start_boss_wait(lair.boss, AGAIN)
		if #lair.room:monsters(lair.boss) == 0 then
			world.monster(lair.boss, lair.place)
		end
		player:teleport(lair.inside)
		world.effect(lair.inside, "teleport")
	end

	on.use({
		position = lair.door,
		run = function(use)
			local player = use.player
			if lair.room:contains(player:position()) then
				player:teleport(lair.outside)
				world.effect(lair.outside, "teleport")
			else
				enter(player)
			end
		end,
	})

	lair.room:on_leave(function()
		after(0, function()
			if #lair.room:players() == 0 then
				lair.room:remove_monsters()
			end
		end)
	end)
end
