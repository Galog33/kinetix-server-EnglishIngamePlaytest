-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Mini world changes of water and fire: the river that lays an isle bare south
-- of the outlaw camp, and the volcano of Goroma that erupts. What the board and
-- the criers tell, the places and the odds are those on TibiaWiki.
local mini_changes, gathering = include("mini_changes"), include("events/gathering")
local hunts, volcano = include("quests/hunts"), include("volcano")
local at = world.position

local KILLS = 50

---------------------------------------------------------------- the lost isle

-- Drawn after the picture of players: ~ ankle-deep water, "," grass, % tall grass.
local ISLE_AT = at(32580, 32301, 7)
local isle = {
	".........~~~...........",
	"........~~~~...........",
	".......~~,~~~~~~~......",
	".....~~~~,,~~~~~~~.....",
	"....~~~~~~,,~~~........",
	"...~,~~~~~~,~~~........",
	"...~~,,~~~,,,~~........",
	"...~~,,,~~,~,~~........",
	"...~~~,%~~~~~~.........",
	"....~~~~%%~~~..........",
	".......~~%~~...........",
	"........~~%~~..........",
	"........~~~,%~.........",
	"......~~~%,,~~.........",
	".....~~%%,,~~~.........",
	".....~~,,,~~~..........",
	"......~,~~.............",
}
local SHALLOW, GRASS, TALL_GRASS = 10113, 4515, 6217
local HOLE, HOLE_AT = 385, at(32590, 32314, 7)
local WET, OUT = "Water Elemental", at(32601, 32303, 7)
local IN_CAVE, ON_ISLE = 3, 1 -- the map has seven of the ten in the cave
local COME_BACK = 5 * 60

local cave = world.region({ areas = { { 32575, 32296, 32612, 32330, 8 } } })
local grotto = world.region({ areas = { { 32575, 32296, 32612, 32330, 7, 8 } } })

-- Those who were killed come back as long as the isle is there.
local fill = function() end
on.every(COME_BACK, function() fill() end)

mini_changes.add("down_the_drain", {
	choices = { {
		name = "Outlaw Camp",
		board = "The river south of the outlaw camp is flooding. A small island there should now be reachable safely.",
		cry = "Hear ye! Hear ye! A river is flooding, south of the outlaw base. Explore a new isle, an unknown place. Don't be afraid, but ready your blade.",
	} },
	opens = function()
		for down, row in ipairs(isle) do
			for right = 1, #row do
				local kind = row:sub(right, right)
				local place = ISLE_AT:offset(right - 1, down - 1)
				local tile = kind ~= "." and world.tile(place)
				local ground = tile and tile:items()[1]
				if ground then
					ground:become(place == HOLE_AT and HOLE or kind == "~" and SHALLOW or GRASS)
					if kind == "%" then
						world.create(TALL_GRASS, 1, place)
					end
				end
			end
		end
		local below, above = {}, {}
		function fill()
			below, above = gathering.left(below), gathering.left(above)
			for _, one in ipairs(gathering.monsters(WET, at(32591, 32312, 8), IN_CAVE - #below, 7)) do
				below[#below + 1] = one
			end
			for _, one in ipairs(gathering.monsters(WET, at(32588, 32309, 7), ON_ISLE - #above, 4)) do
				above[#above + 1] = one
			end
		end
		fill()
	end,
})

-- Who slept down there would not get out after the water is back.
on.login(function(player)
	if not mini_changes.now("down_the_drain") and grotto:contains(player:position()) then
		local where = player:position()
		if cave:contains(where) or where.x < OUT.x - 1 then
			player:teleport(OUT)
		end
	end
end)

hunts.each({
	monster = WET,
	within = grotto,
	run = function(player)
		if mini_changes.now("down_the_drain") then
			player:count_toward("Down the Drain", KILLS)
		end
	end,
})

---------------------------------------------------------------- the volcano

mini_changes.add("fire_from_the_earth", {
	choices = { {
		name = "Goroma",
		board = "The volcano on Goroma sends his fiery message into the sky. A lot of creatures are flooding the lands together with its lava.",
		cry = "Hear ye! Hear ye! The volcano on Goroma is spitting fire. Creatures are spawning, strong and dire. Lava is heading up the land. Adventurer, be careful or it will be your last stand!",
	} },
	opens = volcano.erupt,
})

on.startup(function()
	if not mini_changes.now("fire_from_the_earth") then
		volcano.rest()
	end
end)

hunts.each({
	monster = volcano.FIERY,
	within = volcano.REGION,
	run = function(player)
		if mini_changes.now("fire_from_the_earth") then
			player:count_toward("Fire from the Earth", KILLS)
		end
	end,
})
