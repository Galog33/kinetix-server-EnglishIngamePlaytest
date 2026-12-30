-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Upper Roshamuul: what the Dream Butterfly and Morax ask for, how far one is
-- in each of it and what it is worth. Where it is done is in
-- `scripts/quests/upper_roshamuul.lua`.
local dreams = {}

local QUEST = "U10_30.UpperRoshamuul."
local HOUR = 3600

dreams.DREAD, dreams.WISHFUL, dreams.SOLACE = 20138, 20139, 20062
dreams.ON, dreams.REPORTED = 1, 2

function dreams.get(player, name)
	return math.max(0, player:quest(QUEST .. name))
end

function dreams.set(player, name, value)
	player:set_quest(QUEST .. name, value)
	player:set_quest(QUEST .. "Started", 1)
end

function dreams.add(player, name)
	dreams.set(player, name, dreams.get(player, name) + 1)
	return dreams.get(player, name)
end

function dreams.is_on(player, name)
	return dreams.get(player, name) == dreams.ON
end

---------------------------------------------------------------------- the tasks

-- `rest` is how long until it may be taken again. Those with a `monster` count
-- all of them, also before the task was taken. `give` is handed out by who
-- asked for it; without it, the reward waits somewhere else.
dreams.tasks = {
	Horrors = { monster = "Retching Horror", amount = 100, give = { dreams.DREAD, 3 }, rest = 3 * HOUR, achievement = "Ending the Horror" },
	Fears = { monster = "Choking Fear", amount = 500, give = { dreams.DREAD, 12 }, rest = 3 * HOUR },
	-- ASSUMED(15.40): the rest; players do not tell of one here.
	Terrors = { monster = "Terrorsleep", amount = 100, give = { dreams.DREAD, 2 }, rest = 3 * HOUR },
	Mend = { amount = 3, rest = 2 * HOUR },
	Soothe = { amount = 5, rest = 3 * HOUR },
}

local function rest_of(name)
	return "upper_roshamuul." .. name
end

function dreams.rests(player, name)
	return player:wait_left(rest_of(name)) > 0
end

function dreams.may_take(player, name)
	return dreams.get(player, name) == 0 and not dreams.rests(player, name)
end

-- How much is done, of a task without monsters only while it lasts.
function dreams.done(player, name)
	return dreams.get(player, name .. "Count")
end

function dreams.is_done(player, name)
	return dreams.is_on(player, name) and dreams.done(player, name) >= dreams.tasks[name].amount
end

-- One more of it. False if no more of them count.
function dreams.advance(player, name)
	local task = dreams.tasks[name]
	if not task.monster and (not dreams.is_on(player, name) or dreams.is_done(player, name)) then
		return false
	end
	dreams.add(player, name .. "Count")
	return true
end

-- Hands the task in: with its reward, or on to where that waits.
function dreams.report(player, name)
	if not dreams.is_done(player, name) then
		return false
	end
	local task = dreams.tasks[name]
	dreams.set(player, name .. "Count", 0)
	player:start_wait(rest_of(name), task.rest)
	if not task.give then
		dreams.set(player, name, dreams.REPORTED)
		return true
	end
	dreams.set(player, name, 0)
	player:hand(task.give[1], task.give[2])
	if task.achievement then
		player:achieve(task.achievement)
	end
	return true
end

-- What waits somewhere else for who handed a task in.
function dreams.fetch(player, name, kind, count)
	if dreams.get(player, name) ~= dreams.REPORTED then
		player:message("It is empty.")
		return false
	end
	local given, reason = player:give(kind, count)
	if not given then
		player:refuse(reason)
		return false
	end
	dreams.set(player, name, 0)
	player:message("You have found essences.") -- ASSUMED(15.40): the end of the words
	return true
end

------------------------------------------------------------------ sleepwalking

-- Three missions of Morax make one achievement, whatever their order.
local OF_MORAX = { "Tea", "Nebulise", "Waters" }

function dreams.finish(player, name)
	dreams.set(player, name, 0)
	dreams.set(player, name .. "Done", 1)
	for _, mission in ipairs(OF_MORAX) do
		if dreams.get(player, mission .. "Done") == 0 then
			return
		end
	end
	player:achieve("Sleepwalking")
end

return dreams
