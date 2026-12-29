-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Bosses that heal themselves once, when little of their health is left.
-- What they do is what players tell on TibiaWiki.
-- ASSUMED(15.40): how little it has to be.
local bosses = include("bosses")
local LOW = 0.2

-- Something to call as the monster is hurt.
local function heals_once(amount)
	local healed = false
	return function(event)
		local monster = event.creature
		local left = monster:health() - event.damage
		if healed or event.damage <= 0 or left <= 0 or left > monster:max_health() * LOW then
			return
		end
		healed = true
		after(0, function()
			if bosses.lives(monster) then
				monster:heal(amount)
				world.effect(monster:position(), "blue magic")
			end
		end)
	end
end

on.born({
	monster = "White Pale",
	run = function(monster)
		monster:when("hurt", heals_once(400))
	end,
})

-- Energy makes Hirintror spark, and that takes the mana of those around him.
-- ASSUMED(15.40): how far it reaches, and that it is not more than once a second.
local SPARKS_REACH = 3

on.born({
	monster = "Hirintror",
	run = function(monster)
		local heal, rests = heals_once(1000), false
		monster:when("hurt", function(event)
			heal(event)
			if event.element ~= "energy" or event.damage <= 0 or rests then
				return
			end
			rests = true
			after(1000, function() rests = false end)
			after(0, function()
				if bosses.lives(monster) then
					monster:say("snirr!")
					bosses.strike(bosses.circle(monster:position(), SPARKS_REACH), "purple energy", {
						element = "mana drain", from = 35, to = 65, by = monster,
					})
				end
			end)
		end)
	end,
})
