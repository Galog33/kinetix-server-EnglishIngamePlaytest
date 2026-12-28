-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The ore wagons of Beregar. They only go forward: whoever turns back lands in
-- the main hall, and the wagon there returns them to the last part they reached.
-- On the way a bridge, a tunnel, a crane under steam and a maze of rails.
local places = include("quests/places")
local quests = include("tools/quests")

local at = world.position
local BEREGAR = "U8_4.TheHiddenCityOfBeregar."
local STORY, RIDES, POFF = BEREGAR .. "RoyalRescue", 40023, 3

local HALL, STATION, MAZE = at(32580, 31487, 9), at(32692, 31501, 11), at(32687, 31470, 13)

local function ride(player, to, words)
	player:teleport(to)
	world.effect(to, "teleport")
	if words then
		player:say(words)
	end
end

-- The rescue only moves forward, one part after the other.
local function reaches(player, step)
	if player:quest(STORY) == step - 1 then
		player:set_quest(STORY, step)
	end
end

local wagons = {}

local function wagon(x, y, z, run)
	local key = ("%d %d %d"):format(x, y, z)
	assert(not wagons[key], "two wagons on the same place")
	wagons[key] = type(run) == "function" and run or function(player) ride(player, run) end
end

--------------------------------------------------------------- the main hall

-- By how far the rescue of the prince has come.
local reached = { at(32566, 31505, 9), at(32611, 31513, 9), at(32652, 31507, 10), STATION, MAZE, MAZE, MAZE, MAZE }

wagon(32578, 31488, 9, function(player)
	local to = reached[player:quest(STORY)]
	if to then
		ride(player, to)
	else
		player:message("You don't have permission to use this yet.")
	end
end)

----------------------------------------------- the bridge: beams, then rails

local GAP = at(32571, 31508, 9)
local WATER, BEAMS, RAILS, BROKEN = 4597, 5770, 7122, { 295, 291 }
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
	position = GAP,
	run = function(use, _, tile)
		if tile:item(BEAMS) then
			if not tile:item(RAILS) and spend(use.player, { { TIES, 1 }, { FITTING, 2 }, { NAIL, 3 } }) then
				world.create(RAILS, 1, GAP)
			end
		elseif tile:item(WATER) and spend(use.player, { { WOOD, 3 }, { NAIL, 3 } }) then
			for _, kind in ipairs(BROKEN) do
				places.take(kind, GAP)
			end
			world.create(BEAMS, 1, GAP):set_attribute("action_id", BRIDGE)
		end
	end,
})

on.step_in({
	position = GAP,
	run = function(step)
		if step.creature:is_player() then
			step.creature:teleport(at(32569, 31507, 9))
			step.creature:say("Use the wagon to pass the gap.")
		end
	end,
})

wagon(32570, 31508, 9, function(player)
	local tile = world.tile(GAP)
	if not tile:item(RAILS) then
		return ride(player, HALL, "You need to build a bridge to pass the gap.")
	end
	reaches(player, 2)
	ride(player, at(32578, 31507, 9), "You safely passed the gap but your bridge collapsed behind you.")
	places.take(RAILS, GAP)
	tile:item(BEAMS):become(WATER)
	world.create(BROKEN[1], 1, GAP):set_attribute("action_id", BRIDGE)
	world.create(BROKEN[2], 1, GAP)
end)
wagon(32577, 31508, 9, at(32611, 31513, 9))

-------------------------------------- the tunnel: an arch, then a clear track

local RUBBLE, HOLDS_UP = 5709, 40028
local debris = at(32619, 31514, 9)
local arch = { { 1272, at(32617, 31513, 9) }, { 1624, at(32617, 31514, 9) } }

local function is_held()
	for _, part in ipairs(arch) do
		if not places.find(part[1], part[2]) then
			return false
		end
	end
	return true
end

on.use({
	type = 7785, -- bricklayers' kit
	run = function(use)
		if not use.target or use.target:is_item() ~= true or use.target:action_id() ~= 40027 or is_held() then
			return false
		end
		use.item:remove(1)
		for _, part in ipairs(arch) do
			places.put(part[1], part[2])
		end
	end,
})

quests.want("pick", {
	action_id = HOLDS_UP,
	run = function(use, rubble)
		if is_held() then
			rubble:remove()
			world.effect(debris, POFF)
		else
			use.player:message("You can't remove this pile since it's currently holding up the tunnel.")
		end
	end,
})

on.step_in({
	action_id = 40029,
	run = function(step)
		if step.creature:is_player() then
			step.creature:teleport(at(32616, 31514, 9))
			step.creature:say("Use the ore wagon to pass this spot.")
		end
	end,
})

wagon(32615, 31514, 9, function(player)
	if places.find(RUBBLE, debris) then
		return ride(player, HALL, "You need to remove rubble to safely passed the tunnel.")
	end
	reaches(player, 3)
	ride(player, at(32624, 31514, 9), "You safely passed the tunnel.")
	world.create(RUBBLE, 1, debris):set_attribute("action_id", HOLDS_UP)
	for _, part in ipairs(arch) do
		places.take(part[1], part[2])
	end
	world.effect(at(32621, 31514, 9), POFF)
	world.effect(at(32622, 31514, 9), POFF)
end)
wagon(32628, 31514, 9, at(32652, 31507, 10))

---------------------------------------------------------- the broken bridge

wagon(32651, 31508, 10, HALL)
wagon(32633, 31508, 10, HALL)
wagon(32683, 31508, 10, function(player)
	reaches(player, 4)
	ride(player, STATION)
end)
wagon(32693, 31502, 11, HALL)

----------------------------------------------- the crane: coal, fire and air

-- The coal wagon stands on one of these places, and each push moves it by one:
-- away from the crane while empty, back to it once it is full.
local COAL, COAL_WAGON, track = 7921, 7131, {}
for x = 32699, 32717, 3 do
	track[#track + 1] = at(x, 31492, 11)
end

for place, here in ipairs(track) do
	wagon(here.x, here.y, here.z, function()
		local tile = world.tile(here)
		local coal, empty = tile:item(COAL), tile:item(COAL_WAGON)
		local to = track[coal and place - 1 or place + 1]
		if not to or not empty then
			return
		end
		for _, item in ipairs({ empty, coal }) do
			item:move_to(to)
		end
		world.effect(here, POFF)
		world.effect(to, POFF)
	end)
end

local CRUCIBLE, BURNING, FILLED = 7814, 7813, 50119
local BELLOWS = 40025
local furnace = at(32699, 31494, 11)
local heap = { at(32718, 31489, 11), at(32718, 31490, 11), at(32719, 31490, 11) }
local air = 0 -- how often the bellows were trodden since the fire burns

quests.want("shovel", {
	position = heap,
	run = function(_, _, tile)
		local rails = world.tile(track[#track])
		if not rails:item(COAL_WAGON) or rails:item(COAL) then
			return false
		end
		world.create(COAL, 1, rails.position):set_attribute("action_id", RIDES)
		world.effect(tile.position, POFF)
	end,
})

quests.want("shovel", {
	position = track[1],
	run = function(_, _, tile)
		local coal, crucible = tile:item(COAL), places.find(CRUCIBLE, furnace)
		if not coal or not crucible or crucible:action_id() == FILLED then
			return false
		end
		coal:remove()
		crucible:set_attribute("action_id", FILLED)
		world.effect(tile.position, POFF)
	end,
})

quests.want("fire_bug", {
	action_id = FILLED,
	run = function(_, crucible)
		if crucible:type() ~= CRUCIBLE then
			return false
		end
		crucible:become(BURNING)
		air = 0
	end,
})

local steam = {
	{ at(32697, 31494, 11) },
	{ at(32695, 31494, 10), at(32696, 31494, 10) },
}

on.step_in({
	action_id = BELLOWS,
	run = function(step)
		if not step.creature:is_player() then
			return
		end
		places.change(9121, 9120, step.position)
		if not places.find(BURNING, furnace) then
			return
		end
		air = air + 1
		for _, spot in ipairs(steam[air] or {}) do
			world.effect(spot, "smoke")
		end
		if air > #steam then
			step.creature:say("TSSSSHHHHH", at(32695, 31494, 11))
			step.creature:say("CHOOOOOOOHHHHH", at(32698, 31492, 11))
		end
	end,
})

on.step_out({
	action_id = BELLOWS,
	run = function(step)
		if step.creature:is_player() then
			places.change(9120, 9121, step.position)
		end
	end,
})

local SWITCHES, MINE_WAGON = 40024, 7132
-- ASSUMED(15.40): how long a wagon stays on the rails for those who follow.
local STAYS = 10 * 60 * 1000
local other = { [8913] = 8914, [8914] = 8913, [9125] = 9126, [9126] = 9125 }

-- Each lever of the station has its wagon to the west of it.
local function lower(lever)
	local rails = lever:position():offset(-1, 0, 0)
	local crucible = places.find(BURNING, furnace)
	if not crucible or air < #steam or places.find(MINE_WAGON, rails) then
		return
	end
	world.create(MINE_WAGON, 1, rails):set_attribute("action_id", RIDES)
	after(STAYS, function() places.take(MINE_WAGON, rails) end)
	crucible:become(CRUCIBLE)
	crucible:set_attribute("action_id", nil)
	air = 0
	lever:become(other[lever:type()])
end

-- ASSUMED(15.40): the first one leads to a cave with lava that nobody has
-- placed yet, so it brings back to the station.
wagon(32690, 31495, 11, STATION)
wagon(32692, 31495, 11, function(player)
	reaches(player, 5)
	ride(player, MAZE)
end)
wagon(32694, 31495, 11, at(32661, 31495, 13))
wagon(32696, 31495, 11, at(32704, 31507, 12))
wagon(32662, 31496, 13, STATION)
wagon(32703, 31506, 12, STATION)

------------------------------------------------------- the maze of the wagons

-- The crossings, each with the lever that turns it one step further.
local crossings = {
	first = { rails = at(32688, 31469, 13), lever = at(32689, 31470, 13) },
	coal = { rails = at(32690, 31465, 13), lever = at(32691, 31464, 13) },
	west = { rails = at(32684, 31464, 13), lever = at(32685, 31465, 13) },
	corner = { rails = at(32682, 31455, 13), lever = at(32683, 31455, 13) },
	north = { rails = at(32687, 31452, 13), lever = at(32686, 31452, 13) },
	centre = { rails = at(32692, 31453, 13), lever = at(32691, 31452, 13) },
	east = { rails = at(32696, 31453, 13), lever = at(32697, 31454, 13) },
	middle = { rails = at(32692, 31459, 13), lever = at(32693, 31458, 13) },
	entrance = { rails = at(32695, 31464, 13), lever = at(32696, 31465, 13) },
	{ rails = at(32688, 31456, 13), lever = at(32687, 31457, 13) },
	{ rails = at(32696, 31461, 13), lever = at(32696, 31462, 13) },
}
local FIRST_RAILS, LAST_RAILS = 7121, 7130

local function rails_of(crossing)
	for kind = FIRST_RAILS, LAST_RAILS do
		local rails = places.find(kind, crossing.rails)
		if rails then
			return rails
		end
	end
end

on.use({
	action_id = SWITCHES,
	run = function(use)
		local lever = use.item
		if not other[lever:type()] then
			return false
		end
		if lever:type() >= 9125 then
			return lower(lever)
		end
		for _, crossing in pairs(crossings) do
			if lever:position() == crossing.lever then
				local rails = rails_of(crossing)
				if rails then
					rails:become(rails:type() == LAST_RAILS and FIRST_RAILS or rails:type() + 1)
				end
				lever:become(other[lever:type()])
				return
			end
		end
	end,
})

-- Where the wagon comes out, by how the rails lie.
local tunnels = {
	{ to = STATION, rails = { first = 7124, coal = 7122 } },
	{ to = at(32549, 31407, 11), rails = { first = 7124, coal = 7125, west = 7123 } }, -- the infested tavern
	{ -- Kazordoon
		to = at(32638, 31960, 10), rails = { first = 7124, coal = 7125, west = 7122, corner = 7124 },
		achievement = "Unlikely Pathfinder",
	},
	{ -- Tehlim
		to = at(32701, 31448, 15),
		rails = { first = 7124, coal = 7125, west = 7122, corner = 7121, north = 7125, centre = 7126 },
	},
	{ to = at(32721, 31487, 15), rails = { first = 7121, middle = 7123, east = 7123 } }, -- the troll tribe
	{ to = at(32600, 31504, 13), rails = { first = 7123, entrance = 7123 } }, -- the way in
}

local function leads(tunnel)
	for name, kind in pairs(tunnel.rails) do
		if not places.find(kind, crossings[name].rails) then
			return false
		end
	end
	return true
end

wagon(32688, 31471, 13, function(player)
	for _, tunnel in ipairs(tunnels) do
		if leads(tunnel) then
			ride(player, tunnel.to)
			if tunnel.achievement then
				player:achieve(tunnel.achievement)
			end
			return
		end
	end
	ride(player, MAZE)
end)
wagon(32688, 31472, 13, HALL)
wagon(32548, 31408, 11, MAZE)
wagon(32700, 31449, 15, MAZE)
wagon(32720, 31488, 15, MAZE)

-- Between the crack on Fenrock and the city.
wagon(32599, 31505, 13, at(32604, 31338, 11))
wagon(32603, 31339, 11, at(32600, 31504, 13))
wagon(32700, 31452, 13, at(32604, 31338, 11))

on.use({
	action_id = RIDES,
	run = function(use)
		local here = use.item:position()
		local run = wagons[("%d %d %d"):format(here.x, here.y, here.z)]
		if not run then
			return false
		end
		if use.player:quest(BEREGAR .. "OreWagon") ~= 1 then
			use.player:message("You don't know how to use this yet.")
			return
		end
		run(use.player)
	end,
})
