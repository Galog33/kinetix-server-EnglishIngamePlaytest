-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Monsters that turn into something else, or that another one comes after.
-- ASSUMED(15.40): the seconds are those of Canary.
local bosses = include("bosses")

-- An egg of The Welter hatches if nobody breaks it.
local HATCHES_IN = 10

on.born({
	monster = "Egg",
	run = function(egg)
		after(HATCHES_IN * 1000, function()
			if bosses.lives(egg) then
				local place = egg:position()
				world.effect(place, "green rings")
				egg:vanish()
				world.monster("Spawn of the Welter", place)
			end
		end)
	end,
})

-- The minions Death Priest Shargon calls get stronger the longer they live.
-- Players tell of a last form, the Necromantic Energy, that is not known here.
local GROWS_IN, GROWTH = 7, { "Greater Death Minion", "Superior Death Minion" }

local function grow(minion, step)
	after(GROWS_IN * 1000, function()
		if not bosses.lives(minion) then
			return
		end
		world.effect(minion:position(), "death area")
		minion:say("The minion gains greater power!")
		minion:become(GROWTH[step])
		if GROWTH[step + 1] then
			grow(minion, step + 1)
		end
	end)
end

on.born({ monster = "Lesser Death Minion", run = function(minion) grow(minion, 1) end })

-- Northern pikes: now and then a slippery one gets away, and that one may be
-- caught. ASSUMED(15.40): how often; players only tell that it is rare.
local SLIPS_AWAY, CAUGHT = 10, 10 -- chances in 100
local PIKE = 3580

on.death({
	monster = "Northern Pike",
	run = function(event)
		if math.random(100) <= SLIPS_AWAY then
			world.monster("Slippery Northern Pike", event.position)
		end
	end,
})

on.death({
	monster = "Slippery Northern Pike",
	run = function(event)
		if math.random(100) <= CAUGHT then
			world.create(PIKE, 1, event.position)
		end
	end,
})
