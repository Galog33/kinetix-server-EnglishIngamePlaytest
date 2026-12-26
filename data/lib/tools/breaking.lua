-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Any melee weapon breaks furniture, crates, spider webs and the like.
local tools = include("tools/common")

local POFF, SPLASH = 3, 2886
-- ASSUMED(15.40): the chance, from Canary: the attack of the weapon, and at
-- least 10, in 80.
local LEAST, OF = 10, 80

-- What is left of each thing: a type, or two for all from one to the other.
-- ASSUMED(15.40): which kind of trash each one leaves goes by what it is made
-- of, or comes from Canary.
local trash = {
	-- wooden trash
	[3135] = {
		119, { 2453, 2454 }, 2469, 2472, { 2480, 2481 }, { 2523, 2524 }, { 2974, 2976 },
		{ 2979, 2980 }, 2982, { 2986, 2987 }, { 6367, 6370 }, { 10210, 10211 }, 17373, 17722,
	},
	[3136] = {
		{ 116, 118 }, { 404, 405 }, { 2314, 2316 }, 2319, { 2431, 2434 }, 2451, 2471, 2519,
		{ 17357, 17358 }, { 18019, 18020 },
	},
	[3137] = {
		{ 2348, 2351 }, { 2366, 2369 }, { 2374, 2381 }, 2384, { 2418, 2425 }, { 2441, 2444 },
		2904, { 11800, 11811 }, { 17359, 17366 },
	},
	[3138] = { { 2358, 2361 }, { 2382, 2383 }, 2385 },
	[3139] = {
		{ 2445, 2450 }, 2452, { 2483, 2486 }, { 2959, 2964 }, { 2997, 3000 }, 6085,
		{ 6109, 6112 }, 6123, 15155, 17367,
	},
	[3140] = {
		2352, 2426, { 2465, 2468 }, 2473, { 11812, 11813 }, { 14754, 14755 },
		{ 17353, 17356 }, { 17870, 17873 }, { 18015, 18018 },
	},
	-- stone rubbish
	[3141] = { { 7856, 7863 } },
	[3142] = {
		2025, { 2029, 2030 }, { 2043, 2048 }, { 2059, 2061 }, 3465, { 6355, 6362 },
		{ 10212, 10215 }, { 10286, 10287 },
	},
	[3143] = { { 3484, 3486 } },
	-- metal trash
	[6266] = { { 2346, 2347 }, 2353, { 2934, 2935 }, 3487 },
	-- crystal rubbish
	[16279] = { 9062 },
	-- A chest breaks in two steps.
	[2483] = { 2482 },
}

-- What stands there again after some seconds. The rest is gone for good.
-- ASSUMED(15.40): the wooden bars that can be broken are these, from Canary;
-- others look the same and cannot.
local WEBS, BARS, JARS = 60, 120, 300
local returning = {
	[188] = { seconds = WEBS, 182, 184, 186 },
	[189] = { seconds = WEBS, 183, 185, 187 },
	[3145] = { seconds = BARS, { 2293, 2296 } },
	[3146] = { seconds = BARS, { 2291, 2292 } },
	[4996] = { seconds = JARS, 4995 },
}

-- Barriers of Feyrist, which leave nothing while they are away.
-- ASSUMED(15.40): for how many seconds, from Canary.
local barriers, AWAY = tools.set(25798, 25800), { 13, 17 }

local things = {}

local function fill(from, into, seconds)
	for _, range in ipairs(from) do
		local first, last = range, range
		if type(range) == "table" then
			first, last = range[1], range[2]
		end
		for number = first, last do
			assert(not things[number], "two kinds of trash for one type")
			things[number] = { into = into, seconds = seconds }
		end
	end
end

for into, from in pairs(trash) do
	fill(from, into)
end
for into, from in pairs(returning) do
	fill(from, into, from.seconds)
end

local function break_for_a_while(target, thing, at)
	local before, into = target:type(), thing.into
	if not target:become(into) then
		return
	end
	after(thing.seconds * 1000, function()
		local tile = world.tile(at)
		-- What is left may turn by itself into another of its kind, just then.
		local left = tile and (tile:item(into) or tile:item(kind(into, "decays_into") or before))
		if left then
			left:become(before)
		end
	end)
end

local function take_away_for_a_while(target, at)
	local before = target:type()
	if target:remove() then
		after(math.random(AWAY[1] * 1000, AWAY[2] * 1000), function()
			local tile = world.tile(at)
			if tile and not tile:item(before) then
				world.create(before, 1, at)
			end
		end)
	end
end

local function break_for_good(target, into, at)
	-- What was inside stays there, on the floor.
	for _, item in ipairs(target:contents() or {}) do
		item:move_to(at)
	end
	local fluid = kind(target:type(), "fluid") and target:count() or 0
	if target:remove() then
		if fluid > 0 then
			world.create(SPLASH, fluid, at)
		end
		world.create(into, 1, at)
	end
end

return function(use)
	local target = tools.item_of(use)
	local number = target and target:type()
	local thing, is_barrier = things[number], barriers[number]
	if not thing and not is_barrier then
		return false
	end
	-- Those with a mark belong to some script.
	if target:unique_id() ~= 0 or target:action_id() ~= 0 then
		return false
	end
	local tile = tools.ground_of(use)
	if not tile or not use.player:may_change(tile.position) then
		use.player:refuse("Sorry, not possible.")
		return true
	end
	local at = tile.position
	world.effect(at, POFF)
	if math.random(OF) > math.max(LEAST, kind(use.item:type(), "attack") or 0) then
		return true
	elseif is_barrier then
		take_away_for_a_while(target, at)
	elseif thing.seconds then
		break_for_a_while(target, thing, at)
	else
		break_for_good(target, thing.into, at)
	end
	return true
end
