-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Killing a white deer is not the end of it.
-- ASSUMED(15.40): the chances are those of Canary.
local function appear(monster, at)
	local other = world.monster(monster, at)
	if other then
		world.effect(other:position(), "teleport")
	end
	return other ~= nil
end

on.death({
	monster = "White Deer",
	run = function(event)
		if event.creature:master() then
			return
		elseif math.random(100) <= 30 then
			if appear("Enraged White Deer", event.position) then
				event.creature:say("The white deer summons all his strength and turns to fight!")
			end
		elseif appear("Desperate White Deer", event.position) then
			event.creature:say("The white deer desperately tries to escape!")
		end
	end,
})

on.death({
	monster = "Enraged White Deer",
	run = function(event)
		if event.creature:master() or math.random(100) > 10 then
			return
		end
		for _ = 1, 2 do
			appear("Elf Scout", event.position)
		end
		event.creature:say("The elves came too late to save the deer, however they might avenge it.")
	end,
})
