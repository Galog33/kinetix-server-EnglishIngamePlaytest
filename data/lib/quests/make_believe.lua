-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What the fights of Make Believe share: the clock that moves each of them on,
-- who fights, what they bring and what several of them do.
local bosses = include("bosses")

local make_believe = {}

local TICK = 0.5 -- seconds
local TRIES = 60 -- to draw a place
-- The engine finds no way to what is farther than this. To go there, a monster
-- first goes near a place that is half as far.
local FARTHEST, HALF_WAY, AROUND = 12, 6, 2
local NORTH, EAST, SOUTH, WEST = 0, 1, 2, 3

-- What is kept about who passed the Elite Fanatics.
make_believe.PASSED = "make-believe.fanatics"

---------------------------------------------------------------------- drawing

function make_believe.count(list)
	local total = 0
	for _ in pairs(list) do
		total = total + 1
	end
	return total
end

-- One of a list, or nothing if it is empty.
function make_believe.one_of(list)
	return #list > 0 and list[math.random(#list)] or nil
end

local function is_free(place)
	local tile = world.tile(place)
	return tile ~= nil and tile:is_free() and #tile:creatures() == 0
end

-- A free place at most so many tiles across and down from another one, that
-- passes `accept` if there is one. Nothing if none was found.
function make_believe.place_near(middle, across, down, accept)
	for _ = 1, TRIES do
		local place = middle:offset(math.random(-across, across), math.random(-down, down))
		if is_free(place) and (not accept or accept(place)) then
			return place
		end
	end
end

--------------------------------------------------------------------- the fight

-- Runs think(state) twice a second while the fight goes on and someone is in
-- the room. `state` gets the `room`, the `boss`, the `level` of difficulty and
-- the `clock`, the seconds that the fight has had. `begin`, if there is one,
-- runs once these are known.
function make_believe.go_on(room, state, think, begin)
	state.room, state.boss, state.level = room, room.fight.boss, room.fight.level or 1
	state.clock, state.minions = 0, {}
	if begin then
		begin()
	end
	room:every(TICK, function()
		if bosses.lives(state.boss) and #make_believe.players(state) > 0 then
			state.clock = state.clock + TICK
			think(state)
		end
	end)
	think(state)
end

-- When something that takes from `range[1]` to `range[2]` seconds is due.
function make_believe.due(state, range)
	return state.clock + math.random(range[1], range[2])
end

-- Those of the team who are in the room, alive. Staff counts only if it fights.
function make_believe.players(state)
	local room, list = state.room, {}
	for name in pairs(room.fight and room.fight.team or {}) do
		local player = world.player_named(name)
		if player and player:health() > 0 and room.region:contains(player:position()) then
			list[#list + 1] = player
		end
	end
	return list
end

-- Words over a place, for each one in the fight.
function make_believe.shout(state, text, at)
	for _, player in ipairs(make_believe.players(state)) do
		player:say(text, at, player)
	end
end

-- Brings a monster that leaves with the fight, or with `dismiss`.
function make_believe.bring(state, name, at)
	local monster = state.room:bring(name, at)
	if monster then
		state.minions[monster:number()] = monster
		world.effect(at, "teleport")
	end
	return monster
end

-- Takes away all that it brought.
function make_believe.dismiss(state)
	for _, monster in pairs(state.minions) do
		if monster:exists() then
			monster:vanish()
		end
	end
	state.minions = {}
end

-- Keeps so many monsters of a kind alive: each one that is gone comes back
-- after some seconds. `group` is { alive = {}, returns = {} }. Given: name,
-- amount, back_in, places, a function that draws where one comes, and born,
-- run(monster). With `paused` none comes.
function make_believe.keep(state, group, given)
	for number, monster in pairs(group.alive) do
		if not bosses.lives(monster) then
			group.alive[number] = nil
			table.insert(group.returns, state.clock + given.back_in)
		end
	end
	for _ = make_believe.count(group.alive) + #group.returns + 1, given.amount do
		table.insert(group.returns, state.clock)
	end
	for index = given.paused and 0 or #group.returns, 1, -1 do
		local place = state.clock >= group.returns[index] and given.places()
		local monster = place and make_believe.bring(state, given.name, place)
		if monster then
			table.remove(group.returns, index)
			group.alive[monster:number()] = monster
			if given.born then
				given.born(monster)
			end
		end
	end
end

----------------------------------------------------------------------- damage

-- Agony takes a part of the highest health.
function make_believe.agony(player, part)
	player:wound({ element = "agony", from = math.floor(player:max_health() * part), effect = "agony" })
end

-- Everyone around a place loses a part of the health.
function make_believe.explode(at, reach, part)
	bosses.strike(bosses.circle(at, reach), "agony", function(player) make_believe.agony(player, part) end)
end

-- Runs with what hurts each player in a room, as `creature:when("hurt")` does.
function make_believe.when_hurt(room, run)
	room.region:on_enter(function(creature)
		if creature:is_player() then
			creature:when("hurt", run)
		end
	end)
	room.region:on_leave(function(creature)
		if creature:is_player() then
			creature:when("hurt")
		end
	end)
end

---------------------------------------------------------------------- walking

-- These are for monsters held in their place, which only go where they are told.

local function go(monster, to)
	local from = monster:position()
	monster:turn(to.x > from.x and EAST or to.x < from.x and WEST or to.y > from.y and SOUTH or NORTH)
	monster:teleport(to)
end

local function towards(from, to)
	return math.max(-HALF_WAY, math.min(HALF_WAY, to - from))
end

-- One step to within some tiles of a place. It waits if the way is closed.
function make_believe.step_to(monster, to, within)
	local from = monster:position()
	if from:distance(to) > FARTHEST then
		to = from:offset(towards(from.x, to.x), towards(from.y, to.y))
		within = AROUND
	end
	local place = monster:next_step(to, within)
	if place and is_free(place) then
		go(monster, place)
	end
end

function make_believe.wander(monster)
	local place = monster:position():ahead(math.random(NORTH, WEST))
	if is_free(place) then
		go(monster, place)
	end
end

return make_believe
