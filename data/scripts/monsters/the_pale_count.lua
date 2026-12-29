-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Pale Count, as players tell on TibiaWiki: once his health is yellow he
-- goes down to his sanctuary, before the mirror, as good as new.
local bosses = include("bosses")
local at = world.position

local YELLOW = 60 -- percent: what the client draws in yellow
local UPSTAIRS, SANCTUARY = 14, at(32972, 32419, 15)

on.born({
	monster = "The Pale Count",
	run = function(count)
		if count:position().z ~= UPSTAIRS then
			return
		end
		count:when("hurt", bosses.marks({ YELLOW }, function()
			count:say("Dare to follow me to my Sanctuary below and you shall DIE!")
			world.effect(count:position(), "teleport")
			count:teleport(SANCTUARY)
			count:set_health(count:max_health())
			world.effect(count:position(), "teleport")
		end))
	end,
})

on.born({
	monster = "Nightfiend",
	run = function(fiend)
		-- Whom it serves is known only once it is there.
		after(0, function()
			local master = fiend:exists() and fiend:master()
			if master and master:name() == "The Pale Count" then
				master:say("Out of the dark I call you, fiend in the night!")
			end
		end)
	end,
})
