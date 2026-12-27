-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What happens in a region and to one creature, told to the scripts of this
-- server that ask for it. Added to the own API of kinetix.lua.
local kinetix, parts = ...
local native = kinetix.native
local Creature = kinetix.members.creature
local regions, fights = kinetix.regions, kinetix.fights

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
	if not region then
		return zones(who, number, entered)
	end
	for _, run in ipairs(entered and region.entered or region.left) do
		run_safely("a region", run, who)
	end
end

------------------------------------------------ what happens to one creature

local followed = {} -- { hurt, dying, death }, by number of the creature
local told = { hurt = "hurt", dying = "dying", death = false }

-- Runs a function each time something happens to this creature, until it dies
-- or leaves; without a function, no more.
--
-- "hurt": { creature, by, damage, melee }, before the damage is done. The
-- number it returns multiplies the damage: 0 for none.
-- "dying": { creature, by }. With false it does not die.
-- "death": { creature, corpse, killer, worst }, as in `on.death`.
function Creature:when(event, run)
	local tells = told[event]
	if tells == nil then
		error(("nothing tells when '%s'"):format(tostring(event)), 2)
	end
	local number = native.creature(self, "number")
	if not number then
		return
	end
	followed[number] = followed[number] or {}
	followed[number][event] = run and needs_function(run, "when") or nil
	if tells then
		native.heed(self, tells, run ~= nil or parts.follows(number, tells))
	end
end

local function following(who, event)
	local runs = followed[native.creature(who, "number") or 0]
	return runs and runs[event]
end

local before_hurt, before_dying, after_death = kinetix.hooks.hurt, kinetix.hooks.dying, kinetix.hooks.death

function kinetix.hooks.hurt(who, by, one, first, two, second, origin)
	one, first, two, second = before_hurt(who, by, one, first, two, second, origin)
	local run = following(who, "hurt")
	if run and first then
		local times = run_safely("when hurt", run, {
			creature = who, by = by, damage = first + (second or 0), melee = origin == ORIGIN_MELEE,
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

---------------------------------------------------------------------- fights

-- For the levers of bosses, which are not rewritten yet.
function Game.startFight(name)
	local number = fights[name] or error(("there is no fight named '%s'"):format(tostring(name)), 2)
	return kinetix.can_run(number) and kinetix.run(number)
end
