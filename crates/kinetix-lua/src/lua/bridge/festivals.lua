-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The events of the year (data/systems/events) and the Anniversary Calendar
-- (data/systems/anniversary-calendar), as scripts see them.
local kinetix, parts = ...
local native, classes = kinetix.native, parts.classes
local Player, world = kinetix.members.creature, kinetix.members.world

-- Whether an event takes place now, by its name in events.toml.
function world.has_event(name)
	return native.has_festival(name)
end

-- What the events of now change: "experience", "skill", "loot", "boss_loot",
-- "births" or "boss_wait", where 100 is as usual, "forge", or whether there is
-- "double_bestiary", "double_bosstiary" or "fast_exercise".
function world.event_bonus(name)
	local bonus = native.festivity()[name]
	if bonus == nil then
		error(("events do not change '%s'"):format(tostring(name)), 2)
	end
	return bonus
end

local function whole(value, name, least, most)
	if type(value) ~= "number" or value ~= math.floor(value) or value < least or value > most then
		error(("'%s' has to be a whole number from %d to %d"):format(name, least, most), 3)
	end
	return value
end

-- More experience than usual, on top of the events, for what `name` did to the
-- world: world.give_experience("bewitched", { percent = 150 }), where 100 is as
-- usual. With `premium = true` only premium players have it, and with
-- `monsters`, a list of names, only these give it. Those of different names
-- multiply. It stays until `end_experience` or until the server closes.
function world.give_experience(name, given)
	for option in pairs(given) do
		if option ~= "percent" and option ~= "premium" and option ~= "monsters" then
			error(("give_experience has no option '%s'"):format(tostring(option)), 2)
		end
	end
	local races = {}
	for index, monster in ipairs(given.monsters or {}) do
		local kind = MonsterType(monster)
		local race = kind and kind:raceId() or 0
		if race == 0 then
			error(("the bestiary has no monster '%s'"):format(tostring(monster)), 2)
		end
		races[index] = race
	end
	if given.monsters and #races == 0 then
		error("'monsters' has no name", 2)
	end
	native.give_experience(tostring(name), whole(given.percent, "percent", 0, 10000), given.premium == true, races)
end

-- False if there was none with that name.
function world.end_experience(name)
	return native.end_experience(tostring(name))
end

-- Makes every potion better until the server closes: what it gives back, where
-- 100 is as usual, and points more for each skill it changes. It counts on top
-- of what others did.
function world.strengthen_potions(percent, points)
	native.strengthen_potions(whole(percent, "percent", 1, 10000), whole(points or 0, "points", 0, 100))
end

-- Whether the Anniversary Calendar is open, until its last mounts are gone.
function world.calendar_is_on()
	return native.calendar_is_on()
end

-- The mounts of the calendar: how many `claims` they take, `from` and `until`
-- when, in Unix time, and the `kinds`, each with a `name` and its `colors`.
function world.calendar_mounts()
	return native.calendar_mounts()
end

-- How far the player is from its mount: "claims" and how many rewards it took,
-- "waits" until the day comes, "ready", "chosen" or "over".
function Player:calendar_mount()
	return native.calendar_mount(self)
end

-- Gives the mount the player chose. False if it may not have it now.
function Player:choose_calendar_mount(kind, color)
	return native.choose_calendar_mount(self, kind, color)
end

---------------------------------------- the same for scripts yet to convert

local Old = _G.Player

Game.hasEvent = world.has_event
Game.getEventBonus = world.event_bonus
Game.isCalendarOpen = world.calendar_is_on
Game.getCalendarMounts = world.calendar_mounts

function Old:openCalendar()
	native.open_calendar(self)
	return true
end
function Old:getCalendarMount()
	return native.calendar_mount(self)
end
function Old:chooseCalendarMount(kind, color)
	return native.choose_calendar_mount(self, kind, color)
end

for _, run in ipairs({
	Game.hasEvent, Game.getEventBonus, Game.isCalendarOpen, Game.getCalendarMounts,
	Old.openCalendar, Old.getCalendarMount, Old.chooseCalendarMount,
}) do
	classes.own(run)
end

return {}
