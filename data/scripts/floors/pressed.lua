-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Tiles that change as someone walks over them.

------------------------------------------------------------------------ plates

-- What each looks like while someone stands on it. The action id of one in the
-- map may keep people out: from 1000 on it is 1000 plus the level it asks for,
-- and below that the number a quest keeps about the player.
local pressed = { [419] = 420, [431] = 430, [452] = 453, [563] = 564, [549] = 562, [10145] = 10146 }
local plain, released, held = {}, {}, {}
for up, down in pairs(pressed) do
	released[down] = up
	plain[#plain + 1], held[#held + 1] = up, down
end

local FROM_LEVEL = 1000
-- These say no level: the list of passages tells who goes over them.
local KEPT_ELSEWHERE = { [5555] = true, [50998] = true }
local KEPT_OUT = "The tile seems to be protected against unwanted intruders."

local function is_beside_depot(position)
	for direction = 0, 7 do
		local tile = world.tile(position:ahead(direction))
		for _, type in ipairs(tile and tile:types() or {}) do
			if kind(type, "role") == "depot" then
				return true
			end
		end
	end
	return false
end

local function amount(count)
	return ("%d item%s"):format(count, count == 1 and "" or "s")
end

local function tell_depot(player)
	local depot = player:depot()
	player:message(("Your depot contains %s using %d out of %d available slots. Your stash contains %s."):format(
		amount(depot.items), depot.slots, depot.limit, amount(depot.stashed)
	), "status")
	player:count_toward("Safely Stored Away", 1000)
end

on.step_in({
	type = plain,
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		end
		local mark, kept_out = step.item:action_id() or 0, nil
		step.item:become(pressed[step.item:type()])
		if KEPT_ELSEWHERE[mark] then
			return
		elseif mark >= FROM_LEVEL then
			kept_out = player:level() < mark - FROM_LEVEL and "look"
		elseif world.tile(step.position):is_protected() then
			if is_beside_depot(step.position) then
				tell_depot(player)
			end
		elseif mark ~= 0 then
			kept_out = player:storage(mark) <= 0 and "event"
		end
		if kept_out then
			player:teleport(step.from)
			world.effect(step.position, "blue magic")
			player:message(KEPT_OUT, kept_out)
		end
	end,
})

on.step_out({
	type = held,
	run = function(step)
		if step.creature:is_player() then
			step.item:become(released[step.item:type()])
		end
	end,
})

--------------------------------------------------------------------- footprints

-- Floors that break under someone, and mend by themselves.
on.step_in({
	type = { 293, 475, 1066 },
	run = function(step)
		if step.creature:is_player() then
			step.item:become(step.item:type() + 1)
			step.item:start_fading()
		end
	end,
})

-- Steps in the snow, that the wind covers.
local trodden = { [799] = 6594 }
local snow = { 799 }
for type = 6580, 6593 do
	trodden[type] = type + 15
	snow[#snow + 1] = type
end

on.step_out({
	type = snow,
	run = function(step)
		local player = step.creature
		if player:is_player() and not player:is_hidden() then
			step.item:become(trodden[step.item:type()])
			step.item:start_fading()
			player:count_toward("Snowbunny", 10000)
		end
	end,
})

-------------------------------------------------------------------- held open

-- Plates that keep something away for as long as someone stands on them.
local at, places = world.position, include("quests/places")

for _, plate in ipairs({
	{ at = at(32770, 32282, 10), kind = 389, holds = at(32771, 32297, 10) },
	{ at = at(32810, 31595, 5), kind = 1270, holds = at(32796, 31594, 5) },
	{ at = at(32794, 31595, 5), kind = 1270, holds = at(32796, 31576, 5) },
}) do
	on.step_in({
		position = plate.at,
		run = function(step)
			if step.creature:is_player() then
				places.take(plate.kind, plate.holds)
			end
		end,
	})
	on.step_out({
		position = plate.at,
		run = function(step)
			if step.creature:is_player() then
				places.put(plate.kind, plate.holds)
			end
		end,
	})
end

------------------------------------------------------------------------- pillow

on.step_in({
	type = 2397,
	run = function(step)
		local player = step.creature
		if player:is_player() and not player:is_hidden() then
			player:say("Faaart!")
			world.effect(step.position, "poff")
		end
	end,
})
