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

-- What everyone learns on top of the events, where 100 is as usual. It stays
-- until it is changed again or the server closes.
function world.set_extra_experience(percent)
	if type(percent) ~= "number" or percent ~= math.floor(percent) or percent < 0 or percent > 10000 then
		error("the experience has to be a whole number from 0 to 10000", 2)
	end
	native.set_extra_experience(percent)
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
Game.setExtraExperience = world.set_extra_experience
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
	Game.hasEvent, Game.getEventBonus, Game.setExtraExperience, Game.isCalendarOpen, Game.getCalendarMounts,
	Old.openCalendar, Old.getCalendarMount, Old.chooseCalendarMount,
}) do
	classes.own(run)
end

return {}
