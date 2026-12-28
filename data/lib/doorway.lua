-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What all doors do: open, close and let no one be caught in between.
local OPEN_SOUND, CLOSE_SOUND = 2674, 2675

local doorway = {}

-- Rows of a list by one of their types. A few closed doors share the open one,
-- which then closes as the first of them.
function doorway.by(list, column)
	local found = {}
	for _, row in ipairs(list) do
		-- Some doors with a lock have no locked type.
		local kind = row[column]
		if kind then
			found[kind] = found[kind] or row
		end
	end
	return found
end

function doorway.types(...)
	local found = {}
	for _, map in ipairs({ ... }) do
		for kind in pairs(map) do
			found[#found + 1] = kind
		end
	end
	return found
end

function doorway.open(door, kind)
	if door:become(kind) then
		world.sound(door:position(), OPEN_SOUND)
	end
end

-- A free tile beside the door, first where people come out.
local function beside(position)
	for _, step in ipairs({ { 1, 0 }, { 0, 1 }, { 0, -1 }, { -1, 0 } }) do
		local tile = world.tile(position:offset(step[1], step[2]))
		if tile and tile:is_free() then
			return tile.position
		end
	end
end

-- Moves aside who and what is in the way. False if there is no room: a door
-- never closes on anyone, nor destroys what was left in it.
function doorway.clear(position)
	local tile = world.tile(position)
	local creatures, things = tile:creatures(), {}
	for _, item in ipairs(tile:items()) do
		if kind(item:type(), "movable") then
			things[#things + 1] = item
		end
	end
	if #creatures == 0 and #things == 0 then
		return true
	end
	local free = beside(position)
	if not free then
		return false
	end
	for _, creature in ipairs(creatures) do
		if not creature:teleport(free) then
			return false
		end
	end
	for _, item in ipairs(things) do
		if not item:move_to(free) then
			return false
		end
	end
	return true
end

function doorway.close(door, kind)
	local position = door:position()
	if not position or not doorway.clear(position) then
		return false
	end
	-- Clearing the way lets other scripts run, which may have closed it.
	if door:exists() and door:type() ~= kind then
		door:become(kind)
		world.sound(position, CLOSE_SOUND)
	end
	return true
end

-- Some look like a plain door once open. Those that are have no action id.
local plain = doorway.by(include("doors").plain, 2)
local function is_plain(door)
	return door:action_id() == 0 and plain[door:type()] ~= nil
end

-- Doors that open for one player, who is taken in, and close behind. `may_pass`
-- tells of a player, the action id of the door and where it is, and may give
-- its own refusal after the answer. With `mark` it is only about the doors with
-- that action id.
function doorway.restrict(rows, refusal, may_pass, mark)
	local closed, open = doorway.by(rows, 1), doorway.by(rows, 2)

	on.use({
		action_id = mark,
		type = not mark and doorway.types(closed, open) or nil,
		run = function(use)
			local door, player = use.item, use.player
			local row = closed[door:type()]
			if not row then
				row = is_plain(door) and plain[door:type()] or open[door:type()]
				if not doorway.close(door, row[1]) then
					player:refuse("Sorry, not possible.")
				end
				return
			end
			local passes, reason = may_pass(player, door:action_id(), door:position())
			if passes then
				doorway.open(door, row[2])
				player:teleport(door:position())
			else
				player:message(reason or refusal)
			end
		end,
	})

	on.step_in({
		action_id = mark,
		type = not mark and doorway.types(open) or nil,
		run = function(step)
			local player, door = step.creature, step.item
			-- What lies under a door may have the same action id.
			if not player:is_player() or not open[door:type()] or is_plain(door) then
				return
			end
			local passes, reason = may_pass(player, door:action_id(), step.position)
			if not passes then
				player:message(reason or refusal)
				player:teleport(step.from)
			end
		end,
	})

	on.step_out({
		action_id = mark,
		type = not mark and doorway.types(open) or nil,
		run = function(step)
			local row = open[step.item:type()]
			if row and not is_plain(step.item) and #world.tile(step.position):creatures() == 0 then
				doorway.close(step.item, row[1])
			end
		end,
	})
end

-- Doors of a quest that have an action id in common and each its own rule, in
-- a list of { place, may_pass(player), refusal }. The refusal may be left out.
function doorway.guard(mark, guards)
	local rows, lists = {}, include("doors")
	for _, list in ipairs({ lists.quest, lists.level }) do
		for _, row in ipairs(list) do
			rows[#rows + 1] = row
		end
	end
	doorway.restrict(rows, "The door seems to be sealed against unwanted intruders.", function(player, _, place)
		for _, guard in ipairs(guards) do
			if guard[1] == place then
				return guard[2](player), guard[3]
			end
		end
		return false
	end, mark)
end

return doorway
