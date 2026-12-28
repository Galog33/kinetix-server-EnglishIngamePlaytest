-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Lion's Den, the first mission of Wrath of the Emperor: a tunnel that one
-- crosses under a crate, past doors that watch and out of every light.
local emperor, places = include("quests/emperor"), include("quests/places")
local at = world.position

on.use({
	type = emperor.CRATE,
	run = function(use)
		local player = use.player
		if emperor.at(player) == 2 then
			player:say("You remove its top and pull the crate over yourself. Inside it is stifling and you can barely see a thing when looking outward.")
			player:disguise_as_item(emperor.CRATE)
			world.effect(player:position(), "poff")
		end
	end,
})

local function hides(player)
	return player:look_item() == emperor.CRATE
end

-- Runs with each player that steps there.
local function steps(place, run)
	on.step_in({
		position = place,
		run = function(step)
			if step.creature:is_player() then
				run(step.creature)
			end
		end,
	})
end

---------------------------------------------------------- the doors that watch

-- Their slits all open and close together.
local OPEN_SLIT, CLOSED_SLIT, SLITS_TURN = 11257, 11258, 10
local doors = {
	at(33385, 31139, 8), at(33385, 31134, 8), at(33385, 31126, 8), at(33385, 31119, 8), at(33385, 31118, 8),
	at(33380, 31093, 8), at(33380, 31085, 8),
}
local open = false

local function turn()
	local was, is = open and OPEN_SLIT or CLOSED_SLIT, open and CLOSED_SLIT or OPEN_SLIT
	for _, door in ipairs(doors) do
		if not places.change(was, is, door) then
			places.put(is, door)
		end
	end
	open = not open
end

on.startup(turn)
on.every(SLITS_TURN, turn)

for _, door in ipairs(doors) do
	for away = 1, 3 do
		steps(door:offset(away, 0), function(player)
			if open or not hides(player) then
				emperor.caught(player)
			end
		end)
	end
end

------------------------------------------------------------------- the lights

-- Whoever comes one step from a lamp that burns is seen, crate or not.
local lamps = {
	{ 33381, 31109 }, { 33377, 31111 }, { 33374, 31108 }, { 33378, 31105 }, { 33381, 31102 }, { 33376, 31101 },
	{ 33383, 31098 }, { 33385, 31079 }, { 33388, 31078 }, { 33382, 31076 }, { 33389, 31074 }, { 33385, 31073 },
	{ 33392, 31072 }, { 33382, 31072 }, { 33388, 31070 }, { 33383, 31069 }, { 33367, 31078 }, { 33369, 31079 },
	{ 33360, 31081 }, { 33367, 31083 },
}

-- And those that a switch below puts out, for half a minute.
local LIGHTS_OUT = 30
local switches = {
	{ at = at(33370, 31067, 9), lit = 10491, out = 10479, { 33369, 31075 }, { 33372, 31075 }, { 33375, 31075 } },
	{ at = at(33359, 31070, 9), lit = 10493, out = 10478, { 33357, 31077 }, { 33360, 31079 } },
	{ at = at(33351, 31069, 9), lit = 10493, out = 10478, { 33346, 31074 } },
}

local seen = {} -- a tile once, whatever lamps reach it

local function shines(lamp, is_out)
	for x = lamp[1] - 1, lamp[1] + 1 do
		for y = lamp[2] - 1, lamp[2] + 1 do
			local key = x .. "," .. y
			if not seen[key] then
				seen[key] = true
				steps(at(x, y, 8), function(player)
					if not is_out() then
						emperor.caught(player)
					end
				end)
			end
		end
	end
end

for _, lamp in ipairs(lamps) do
	shines(lamp, function() return false end)
end

-- Each lever of the den does its part for a while and only then can be pulled again.
local LEVER, PULLED = 9125, 9126

local function lever(place, seconds, begins, ends)
	local rests = false
	on.use({
		position = place,
		run = function()
			if rests then
				return
			end
			rests = true
			places.change(LEVER, PULLED, place)
			begins()
			after(seconds * 1000, function()
				rests = false
				places.change(PULLED, LEVER, place)
				ends()
			end)
		end,
	})
	return function() return rests end
end

for _, switch in ipairs(switches) do
	local function all(from, into)
		return function()
			for _, lamp in ipairs(switch) do
				places.change(from, into, at(lamp[1], lamp[2], 8))
			end
		end
	end
	local is_out = lever(switch.at, LIGHTS_OUT, all(switch.lit, switch.out), all(switch.out, switch.lit))
	for _, lamp in ipairs(switch) do
		shines(lamp, is_out)
	end
end

-- The iron wall below, which the lever above opens for much less.
local WALL_AWAY, ASIDE = 10, at(33356, 31069, 9)
local wall = {
	{ 8348, at(33355, 31068, 9) }, { 8291, at(33355, 31069, 9) }, { 8293, at(33355, 31070, 9) },
	{ 8348, at(33355, 31071, 9) },
}

lever(at(33349, 31075, 8), WALL_AWAY, function()
	for _, piece in ipairs(wall) do
		places.take(piece[1], piece[2])
	end
end, function()
	for _, piece in ipairs(wall) do
		places.clear(piece[2], ASIDE)
		places.put(piece[1], piece[2])
	end
end)

---------------------------------------------------------- the way and its ends

for y = 31110, 31114 do
	steps(at(33383, y, 8), function(player)
		if emperor.get(player, "Message") ~= 1 then
			emperor.set(player, { Message = 1 })
			player:say("Guards heavily patrol this area. Try to stay hidden and do not draw any attention to yourself by trying to attack.")
		end
	end)
end

steps(at(33323, 31080, 7), function(player)
	if hides(player) then
		player:end_disguise()
		player:say("On reaching the watchtower you remove your temporary disguise.")
	end
end)

-- The hole that only a beetle fits through. The crate waits on the other side.
local BESIDE_THE_DEN = at(33359, 31183, 8)

steps(at(33362, 31202, 8), function(player)
	if emperor.get(player, "PrisonReleaseStatus") ~= 1 then
		return
	end
	emperor.set(player, { PrisonReleaseStatus = 0, GuardcaughtYou = 0 })
	player:end_disguise()
	world.effect(player:position(), "teleport")
	player:teleport(BESIDE_THE_DEN)
	world.effect(BESIDE_THE_DEN, "teleport")
	if emperor.at(player) == 2 and player:carries(emperor.CRATE) == 0 then
		player:hand(emperor.CRATE)
	end
end)
