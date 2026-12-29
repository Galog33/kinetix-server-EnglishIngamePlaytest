-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Gaz'Haragoth, as players tell on TibiaWiki: with an eighth of his health he
-- draws on the nightmares, and is healed eight seconds later if he still lives.
-- His minions leave the way to his nightmare where they fall.
local bosses = include("bosses")

local LITTLE, DRAWS_FOR, HEALS = 0.125, 8, 300000

on.born({
	monster = "Gaz'Haragoth",
	run = function(boss)
		local draws = false
		boss:when("hurt", function(event)
			if draws or event.damage <= 0 or boss:health() - event.damage > boss:max_health() * LITTLE then
				return
			end
			draws = true
			after(0, function()
				if bosses.lives(boss) then
					boss:say("Gaz'haragoth begins to draw on the nightmares to HEAL himself!")
				end
			end)
			after(DRAWS_FOR * 1000, function()
				draws = false
				if bosses.lives(boss) then
					boss:heal(HEALS)
					world.effect(boss:position(), "blue magic")
					boss:say("Gaz'haragoth HEALS himself!")
				end
			end)
		end)
	end,
})

-- Where it leads is told in quests/roshamuul.lua.
-- ASSUMED(15.40): that it stays for a minute.
local VORTEX, LEADS, STAYS = 20121, 33542, 60

on.death({
	monster = "Minion of Gaz'haragoth",
	run = function(event)
		local vortex = world.create(VORTEX, 1, event.position)
		if vortex then
			vortex:set_attribute("action_id", LEADS)
			after(STAYS * 1000, function()
				if vortex:exists() then
					vortex:remove()
				end
			end)
		end
	end,
})
