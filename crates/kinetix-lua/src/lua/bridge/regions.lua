-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What happens in a region and to one creature, told to the scripts of this
-- server that ask for it. Added to the own API of kinetix.lua.
local kinetix, parts = ...
local native = kinetix.native
local Creature = kinetix.members.creature
local regions = kinetix.regions
local world = kinetix.members.world

local function run_safely(what, run, ...)
	local ok, answer = pcall(run, ...)
	if ok then
		return answer
	end
	native.log("error", ("script error in %s: %s"):format(what, tostring(answer)))
end

local function needs_function(run, what)
	if type(run) ~= "function" then
		error(what .. " needs a function", 3)
	end
	return run
end

-------------------------------------------------------------------- regions

local zones = kinetix.hooks.region
function kinetix.hooks.region(who, number, entered)
	local region = regions[number]
	for _, run in ipairs(region and (entered and region.entered or region.left) or {}) do
		run_safely("a region", run, who)
	end
	return zones(who, number, entered)
end

------------------------------------------------ what happens to one creature

local followed = {} -- { hurt, healed, dying, death, heard, strikes, steps, challenged }, by number of the creature
-- What the engine is asked to tell for each; the others are always told.
local told = { hurt = "hurt", healed = "hurt", dying = "dying", heard = "hears", strikes = "strikes", steps = "steps", death = false, challenged = false }

-- Runs a function each time something happens to this creature, until it dies
-- or leaves; without a function, no more.
--
-- "hurt": { creature, by, damage, melee, element }, before the damage is done.
-- The number it returns multiplies the damage: 0 for none.
-- "healed": { creature, by, amount }, before it gets better, with the same answer.
-- "dying": { creature, by }. With false it does not die.
-- "death": { creature, corpse, killer, worst }, as in `on.death`.
-- "heard": { creature, by, text }, as a player says something near a monster.
-- "strikes": { creature, target }, as it hits a monster itself, and not with a
-- field or with something that goes on hurting.
-- "steps": { creature, from, to }, after each tile it goes to, however it does.
-- "challenged": { creature, by }. With false it goes on as it was.
function Creature:when(event, run)
	local tells = told[event]
	if tells == nil then
		error(("nothing tells when '%s'"):format(tostring(event)), 2)
	end
	local number = native.creature(self, "number")
	if not number then
		return
	end
	local runs = followed[number] or {}
	followed[number] = runs
	runs[event] = run and needs_function(run, "when") or nil
	if tells then
		local wanted = parts.follows(number, tells)
		for other, what in pairs(told) do
			wanted = wanted or what == tells and runs[other] ~= nil
		end
		native.heed(self, tells, wanted)
	end
end

local function following(who, event)
	local runs = followed[native.creature(who, "number") or 0]
	return runs and runs[event]
end

local names = {} -- of the elements, by number
for name, number in pairs(kinetix.checks.elements) do
	names[number] = name
end

local before_hurt, before_dying, after_death = kinetix.hooks.hurt, kinetix.hooks.dying, kinetix.hooks.death

function kinetix.hooks.hurt(who, by, one, first, two, second, origin)
	one, first, two, second = before_hurt(who, by, one, first, two, second, origin)
	local heals = one == COMBAT_HEALING
	local run = following(who, heals and "healed" or "hurt")
	if run and first then
		local amount = first + (second or 0)
		local times = run_safely(heals and "when healed" or "when hurt", run, heals and {
			creature = who, by = by, amount = amount,
		} or {
			creature = who, by = by, damage = amount, melee = origin == ORIGIN_MELEE, element = names[one],
		})
		if type(times) == "number" and times >= 0 then
			first, second = first * times, (second or 0) * times
		end
	end
	return one, first, two, second
end

function kinetix.hooks.dying(who, by)
	local run = following(who, "dying")
	if run and run_safely("when dying", run, { creature = who, by = by }) == false then
		return false
	end
	return before_dying(who, by)
end

function kinetix.hooks.death(who, corpse, killer, worst)
	local number, run = native.creature(who, "number"), following(who, "death")
	after_death(who, corpse, killer, worst)
	if run then
		run_safely("when dead", run, { creature = who, corpse = corpse, killer = killer, worst = worst })
	end
	followed[number or 0] = nil
end

-- Asked as someone challenges a monster.
function parts.challenged(who, by)
	local run = following(who, "challenged")
	return not run or run_safely("when challenged", run, { creature = who, by = by }) ~= false
end

function kinetix.hooks.struck(target, by)
	local run = following(by, "strikes")
	if run then
		run_safely("when it strikes", run, { creature = by, target = target })
	end
end

function kinetix.hooks.stepped(who, x, y, z, to_x, to_y, to_z)
	local run = following(who, "steps")
	if run then
		run_safely("when it steps", run, { creature = who, from = world.position(x, y, z), to = world.position(to_x, to_y, to_z) })
	end
end

local hear = parts.monsters.hear
function parts.monsters.hear(who, by, text)
	hear(who, by, text)
	local run = following(who, "heard")
	if run then
		run_safely("when heard", run, { creature = who, by = by, text = text })
	end
end

-- Those that left without dying are forgotten from time to time.
local FORGETS_EVERY = 60000
local function forget()
	kinetix.after(FORGETS_EVERY, forget)
	for number in pairs(followed) do
		if not native.numbered(number) then
			followed[number] = nil
		end
	end
end
kinetix.listen("startup", forget, function() end)
