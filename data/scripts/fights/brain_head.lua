-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Brain Head, of Feaster of Souls. The first one through the portals wakes it.
-- Others have half a minute to follow, up to five in all, and five minutes
-- after the first one came everybody has to be out.
local fights, words = include("fights"), include("words")

local BOSS = "Brain Head"
local LEAST_LEVEL, MOST_PLAYERS = 250, 5
local WAIT = 10 * 60 * 60 -- seconds
local INSIDE, OUTSIDE = world.position(31963, 32324, 10), world.position(31971, 32325, 10)
local EXIT = world.position(31946, 32334, 10)
local ROOM = { 31938, 32312, 31968, 32338, 10 } -- between the portals

-- By column of the map: the rows with a portal.
local PORTALS = {
	[31937] = { 32324, 32325, 32326 },
	[31951] = { 32310, 32339 },
	[31952] = { 32309, 32310, 32339 },
	[31953] = { 32309, 32310, 32339, 32340 },
	[31954] = { 32310, 32311, 32340 },
	[31955] = { 32311, 32340, 32341 },
	[31956] = { 32309, 32310, 32311 },
	[31957] = { 32308, 32309, 32310 },
	[31969] = { 32323, 32324, 32325, 32326, 32327 },
	[31970] = { 32323, 32324, 32326 },
}

local function at(...)
	local places = {}
	for index, spot in ipairs({ ... }) do
		places[index] = world.position(spot[1], spot[2], 10)
	end
	return places
end

local is_closed = false

local fight = fights.new({
	region = world.region({ areas = { ROOM }, bars_servants = true }),
	warning = 0,
	exit = OUTSIDE,
	stages = {
		{ clears = true, says = "You've entered the Brain Head's lair." },
		{
			lasts = 30,
			monsters = {
				{ BOSS, at = at({ 31954, 32325 }) },
				{
					"Cerebellum",
					at = at({ 31953, 32324 }, { 31955, 32324 }, { 31953, 32326 }, { 31955, 32326 }, { 31960, 32320 },
						{ 31960, 32330 }, { 31947, 32320 }, { 31947, 32330 }),
				},
			},
		},
		{ lasts = 270, run = function() is_closed = true end },
	},
	ended = function(fight)
		is_closed = false
		fight:send_out(0)
	end,
})

fight.region:on_enter(function(creature)
	if creature:is_player() and not fight:is_on() and #fight.region:players() > 0 then
		fight:start()
	end
end)

-- Why it may not go in, or nothing.
local function refusal(player)
	local left = player:boss_wait_left(BOSS)
	if player:level() < LEAST_LEVEL then
		return ("You need to be level %d or higher."):format(LEAST_LEVEL)
	elseif is_closed then
		return ("There's already someone fighting with %s."):format(BOSS)
	elseif #fight.region:players() >= MOST_PLAYERS then
		return "The boss room is full."
	elseif left > 0 then
		return ("You have to wait %s to face %s again!"):format(words.time(left), BOSS)
	end
end

local function move(player, to)
	player:teleport(to)
	world.effect(to, "teleport")
end

local places = {}
for column, rows in pairs(PORTALS) do
	for _, row in ipairs(rows) do
		places[#places + 1] = world.position(column, row, 10)
	end
end

on.step_in({
	position = places,
	run = function(event)
		local player = event.creature
		if not player:is_player() then
			return
		end
		local reason = refusal(player)
		if reason then
			move(player, OUTSIDE)
			return player:message(reason)
		end
		player:start_boss_wait(BOSS, WAIT)
		move(player, INSIDE)
	end,
})

on.step_in({
	position = EXIT,
	run = function(event)
		if event.creature:is_player() then
			move(event.creature, OUTSIDE)
		end
	end,
})
