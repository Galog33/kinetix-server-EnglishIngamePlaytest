-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Hidden City of Beregar.
local quests = include("tools/quests")

local POFF = 3
local BEREGAR = "U8_4.TheHiddenCityOfBeregar."

-- The way in, a crack on Mistrock that Maris tells about.
quests.want("pick", {
	action_id = 50090,
	run = function(use)
		if use.player:quest(BEREGAR .. "WayToBeregar") ~= 1 then
			return false
		end
		use.player:teleport(world.position(32566, 31338, 10))
	end,
})

-- Rubble on the rails. It holds the tunnel up until there are beams to do it.
quests.want("pick", {
	action_id = 40028,
	run = function(use, rubble, tile)
		local wall = world.tile(world.position(32617, 31513, 9))
		local archway = world.tile(world.position(32617, 31514, 9))
		if wall:item(1272) and archway:item(1624) then
			rubble:remove()
			world.effect(tile.position, POFF)
		else
			use.player:message("You can't remove this pile since it's currently holding up the tunnel.")
		end
	end,
})

-- Coal goes from the pile to the wagon, and from there to the crucible.
local COAL, WAGON, CRUCIBLE = 7921, 7131, 7814
local RIDES, FILLED = 40023, 50119

quests.want("shovel", {
	action_id = 50118,
	run = function(_, _, tile)
		local rails = world.tile(world.position(32717, 31492, 11))
		if not rails:item(WAGON) or rails:item(COAL) then
			return false
		end
		world.create(COAL, 1, rails.position):set_attribute("action_id", RIDES)
		world.effect(tile.position, POFF)
	end,
})

quests.want("shovel", {
	position = world.position(32699, 31492, 11),
	run = function(_, _, tile)
		local coal, wagon = tile:item(COAL), tile:item(WAGON)
		local crucible = world.tile(world.position(32699, 31494, 11)):item(CRUCIBLE)
		if not coal or not wagon or not crucible then
			return false
		end
		coal:remove()
		wagon:set_attribute("action_id", RIDES)
		crucible:set_attribute("action_id", FILLED)
		world.effect(tile.position, POFF)
	end,
})

-- Firewalker Boots: letting the steam out cools the lava on the way to
-- Pythius. Stepping into the portal puts everything back.
local LAVA, COOLED, ROCK, PORTAL, TO_PYTHIUS = 21477, 5815, 1791, 1949, 50126

quests.want("pick", {
	action_id = 50127,
	run = function(use, steam, tile)
		if use.player:quest(BEREGAR .. "FirewalkerBoots") == 1 then
			return false
		end
		steam:remove()
		local rock = tile:item(ROCK)
		if rock then
			rock:remove()
		end
		for x = 32550, 32551 do
			for y = 31373, 31379 do
				local at = world.position(x, y, 15)
				local here = world.tile(at)
				local lava = here and here:item(LAVA)
				if lava then
					lava:become(COOLED)
				end
				if x == 32551 and y > 31373 then
					world.effect(at, POFF)
				end
			end
		end
		local portal = world.create(PORTAL, 1, world.position(32551, 31376, 15))
		if portal then
			portal:set_attribute("action_id", TO_PYTHIUS)
		end
	end,
})

-- The bridge of the mine: first the beams, then the rails.
local BEAM_BELOW, BEAMS, RAILS, broken = 4597, 5770, 7122, { 295, 291 }
local BRIDGE, WOOD, TIES, FITTING, NAIL = 40021, 5901, 9114, 9115, 953

local function spend(player, things)
	for _, thing in ipairs(things) do
		if player:carries(thing[1]) < thing[2] then
			return false
		end
	end
	for _, thing in ipairs(things) do
		player:take(thing[1], thing[2])
	end
	player:say("KLING KLONG!")
	return true
end

quests.want("hammer", {
	position = world.position(32571, 31508, 9),
	run = function(use, _, tile)
		if tile:item(BEAMS) then
			if not tile:item(RAILS) and spend(use.player, { { TIES, 1 }, { FITTING, 2 }, { NAIL, 3 } }) then
				world.create(RAILS, 1, tile.position)
			end
		elseif tile:item(BEAM_BELOW) and spend(use.player, { { WOOD, 3 }, { NAIL, 3 } }) then
			for _, kind in ipairs(broken) do
				local item = tile:item(kind)
				if item then
					item:remove()
				end
			end
			world.create(BEAMS, 1, tile.position):set_attribute("action_id", BRIDGE)
		end
	end,
})
