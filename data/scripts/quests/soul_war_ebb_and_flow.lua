-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The water of the Ebb and Flow, of the Soul War: every two minutes it rises or
-- goes down. While it is high, rafts lead from one roof to the next and the
-- doors below do not open. As it goes down, who is on a raft lands below; as it
-- rises, who is on one lands on the nearest roof and anyone else below is
-- washed back to the entrance.
local EACH = 120 -- seconds
local MAPS = "world/quest/soul_war/ebb_and_flow/"
local RAFT = 7272 -- its ground
local DOOR = 33767
local ROOFS, STREETS = 8, 9 -- floors
local ENTRANCE = world.position(33893, 31020, ROOFS)

local place = world.region({ areas = { { 33869, 30991, 33964, 31147, ROOFS, STREETS } } })
local is_high = false

------------------------------------------------------------------- the pools

-- They tell that the water comes back soon.
local POOL, FULLER_POOL, FILLS_AFTER = 33772, 33773, 80
local pools = { { 33906, 31026 }, { 33901, 31026 }, { 33932, 31011 }, { 33941, 31033 }, { 33946, 31037 }, { 33939, 31056 } }

local function turn_pools(from, to)
	for _, pool in ipairs(pools) do
		local tile = world.tile(world.position(pool[1], pool[2], STREETS))
		local item = tile and tile:item(from)
		if item then
			item:become(to)
		end
	end
end

--------------------------------------------------------------- the two tides

-- Where who is on a raft below lands as the water rises, by a corner of it.
local landings = {
	{ 33929, 31020, 33939, 31021 }, { 33929, 31047, 33938, 31047 }, { 33918, 31047, 33903, 31049 },
	{ 33898, 31054, 33903, 31049 }, { 33940, 31054, 33938, 31047 }, { 33940, 31064, 33937, 31074 },
	{ 33937, 31086, 33937, 31074 }, { 33937, 31098, 33929, 31109 }, { 33933, 31109, 33929, 31109 },
	{ 33921, 31113, 33929, 31109 }, { 33912, 31113, 33904, 31117 }, { 33901, 31108, 33904, 31117 },
	{ 33901, 31098, 33904, 31082 }, { 33899, 31064, 33904, 31082 },
}

local function landing(at)
	local best, least
	for _, row in ipairs(landings) do
		local far = math.max(math.abs(at.x - row[1]), math.abs(at.y - row[2]))
		if not best or far < least then
			best, least = row, far
		end
	end
	return world.position(best[3], best[4], ROOFS)
end

local function is_on_raft(player)
	local tile = world.tile(player:position())
	return tile ~= nil and tile:types()[1] == RAFT
end

local function send(player, to)
	player:teleport(player:free_place(to, 2) or to)
	world.effect(player:position(), "teleport")
end

local function goes_down()
	local rafting = {}
	for _, player in ipairs(place:players()) do
		if player:position().z == ROOFS and is_on_raft(player) then
			rafting[#rafting + 1] = player
		end
	end
	world.lay_map(MAPS .. "ebb-flow-empty.otbm")
	is_high = false
	for _, player in ipairs(rafting) do
		send(player, player:position():offset(0, 0, 1))
	end
	turn_pools(FULLER_POOL, POOL)
	after(FILLS_AFTER * 1000, function()
		if not is_high then
			turn_pools(POOL, FULLER_POOL)
		end
	end)
end

local function rises()
	local moves = {}
	for _, player in ipairs(place:players()) do
		local at = player:position()
		if at.z == STREETS then
			moves[#moves + 1] = { player, is_on_raft(player) and landing(at) or ENTRANCE }
		end
	end
	for _, move in ipairs(moves) do
		send(move[1], move[2])
	end
	world.lay_map(MAPS .. "ebb-flow-inundate.otbm")
	is_high = true
end

on.startup(function()
	world.lay_map(MAPS .. "ebb-flow.otbm")
	goes_down()
end)

on.every(EACH, function()
	if is_high then
		goes_down()
	else
		rises()
	end
end)

------------------------------------------------------------------- the rafts

-- Each gap has a line on either side. Whoever steps on the first comes out
-- beyond the second, and the other way round: { first line, second line, from,
-- to }, the last two along the lines.
local across = { -- from west to east
	{ 33919, 33922, 31019, 31022 }, { 33926, 33929, 31019, 31022 }, { 33919, 33922, 31045, 31048 },
	{ 33926, 33929, 31045, 31048 }, { 33913, 33916, 31112, 31116 }, { 33918, 33921, 31112, 31116 },
	{ 33934, 33937, 31108, 31112 }, { 33942, 33945, 31108, 31112 },
}
local down = { -- from north to south
	{ 31055, 31058, 33896, 33901 }, { 31061, 31064, 33896, 33901 }, { 31099, 31102, 33899, 33905 },
	{ 31105, 31108, 33899, 33905 }, { 31087, 31090, 33936, 33941 }, { 31055, 31058, 33939, 33944 },
	{ 31061, 31064, 33939, 33944 },
}

local function jump(from, to)
	on.step_in({
		position = from,
		run = function(step)
			if is_high and step.creature:is_player() then
				step.creature:teleport(to)
				world.effect(to, "teleport")
			end
		end,
	})
end

for _, gap in ipairs(across) do
	for y = gap[3], gap[4] do
		jump(world.position(gap[1], y, ROOFS), world.position(gap[2] + 1, y, ROOFS))
		jump(world.position(gap[2], y, ROOFS), world.position(gap[1] - 1, y, ROOFS))
	end
end
for _, gap in ipairs(down) do
	for x = gap[3], gap[4] do
		jump(world.position(x, gap[1], ROOFS), world.position(x, gap[2] + 1, ROOFS))
		jump(world.position(x, gap[2], ROOFS), world.position(x, gap[1] - 1, ROOFS))
	end
end
-- The one in the south east is not straight.
for x = 33936, 33941 do
	jump(world.position(x, 31095, ROOFS), world.position(x - 2, 31099, ROOFS))
end
for x = 33934, 33940 do
	jump(world.position(x, 31098, ROOFS), world.position(x + 2, 31094, ROOFS))
end

------------------------------------------------------------------- the doors

on.use({
	type = DOOR,
	run = function(use)
		local door, player = use.item:position(), use.player
		if is_high then
			return player:message("The water holds the door shut.")
		end
		local goes_south = player:position().y < door.y
		player:teleport(door:offset(0, goes_south and 1 or -1))
		world.effect(player:position(), "teleport")
	end,
})
