-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Overhunting around Ab'Dendriel: with too many white deer slain, starving
-- wolves come the next day. They leave once enough of them are captured, or ten
-- times as many killed. The traps are in floors/traps.lua.
-- ASSUMED(15.40): how many it takes. Players only tell of more than twenty
-- captured wolves.
local changes = include("world_changes")

local MOST_DEER, DWINDLING = 100, 60
local KILLED, WOLVES = 1, 250 -- points; Benevola gives ten for a captured one

local deer = changes.counter("overhunting.deer")
local wolves = changes.counter("overhunting.wolves")
local starving = changes.counter("overhunting.starving")

local forests = world.region({ areas = { { 32200, 31550, 32850, 31960, 7 } } })

changes.daily("overhunting", {
	judge = function()
		if starving.get() == 0 and deer.get() >= MOST_DEER then
			starving.set(1)
		elseif starving.get() == 1 and wolves.get() >= WOLVES then
			starving.set(0)
		end
		deer.set(0)
		wolves.set(0)
	end,
	apply = function()
		local hungry = starving.get() == 1
		forests:change_births(function(name)
			if name == "white deer" and hungry then
				return "Starving Wolf"
			elseif name == "starving wolf" and not hungry then
				return false
			end
		end)
	end,
})

on.death({
	monster = { "White Deer", "Enraged White Deer", "Desperate White Deer" },
	run = function()
		deer.add()
	end,
})

on.death({
	monster = { "Wolf", "Starving Wolf" },
	run = function()
		if starving.get() == 1 then
			wolves.add(KILLED)
		end
	end,
})

changes.tell("Overhunting", function()
	if starving.get() == 1 then
		return "Starving wolves are roaming the region near Ab'Dendriel. As long as they are there, no white deer will return."
	elseif deer.get() >= MOST_DEER then
		return "Too many white deer have already been slain near Ab'Dendriel. Their population will leave the region soon."
	elseif deer.get() >= DWINDLING then
		return "The number of white deer near Ab'Dendriel seems to be dwindling. If that continues, we will have to watch out for some starving wolves."
	end
	return "There are white deer roaming the region near Ab'Dendriel. Don't slay too many of them, or they will leave the region."
end)
