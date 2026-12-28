-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- How far one is in the quest of the gravedigger of Drefia. Each step leaves a
-- mark of its own, from 1 to 76; the last one tells where the player is.
local QUEST = "U10_10.TheGravediggerOfDrefia."
local LAST = 76

local drefia = {}

-- Steps that are done in any order: one is at the last of them only when all
-- are done, and before that at the step that leads to them.
local GRAVES, SHRINES = { 46, 47, 48 }, { 62, 63, 64, 65, 66 }
drefia.GRAVES, drefia.SHRINES = GRAVES, SHRINES
local together = {}
for _, steps in ipairs({ GRAVES, SHRINES }) do
	for _, step in ipairs(steps) do
		together[step] = steps
	end
end

local function name_of(step)
	return type(step) == "number" and ("%sMission%02d"):format(QUEST, step) or QUEST .. step
end

function drefia.has(player, step)
	return player:quest(name_of(step)) >= 1
end

function drefia.mark(player, step, value)
	player:set_quest(name_of(step), value or 1)
end

local function done(player, step)
	for _, each in ipairs(together[step] or { step }) do
		if not drefia.has(player, each) then
			return false
		end
	end
	return true
end

-- The step the player is at; zero for who has not begun.
function drefia.step(player)
	for step = LAST, 1, -1 do
		-- The bones of Omrabas, step 18, are only a gift on the way.
		if step ~= 18 and drefia.has(player, step) and done(player, step) then
			return step
		end
	end
	return 0
end

-- Between two steps, both counted.
function drefia.between(player, from, to)
	local step = drefia.step(player)
	return step >= from and step <= to
end

-- Goes back to a step, to do again what comes after it.
function drefia.go_back(player, step)
	for later = step + 1, LAST do
		if drefia.has(player, later) then
			player:set_quest(name_of(later), 0)
		end
	end
end

-- Several places that ask for the same, in any order. Marks this one and tells
-- whether it is new, and whether it was the last that was missing.
function drefia.each(player, name, number, count)
	local function key(index)
		return ("drefia %s %d"):format(name, index)
	end
	if player:data(key(number)) then
		return false, false
	end
	player:set_data(key(number), true)
	for index = 1, count do
		if not player:data(key(index)) then
			return true, false
		end
	end
	for index = 1, count do
		player:set_data(key(index), nil)
	end
	return true, true
end

return drefia
