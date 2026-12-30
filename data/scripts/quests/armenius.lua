-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The tavern of Armenius: who said the words to him may be taken to his cellar
-- on the way in or out, and is thrown out once he is dead.
local cellar = include("quests/armenius")
local at = world.position

on.step_in({
	position = { at(32863, 31324, 7), at(32864, 31324, 7) },
	run = function(step)
		local creature = step.creature
		-- Who was just thrown out of the cellar is left in peace.
		if creature:is_player() and not cellar.CELLAR:contains(step.from) and (creature:quest("U8_4.BloodBrothers.Mission03") or 0) >= 2 then
			cellar.fetch(creature)
		end
	end,
})

on.death({
	monster = cellar.KIND,
	run = function(event)
		if cellar.CELLAR:contains(event.position) then
			for _, player in ipairs(cellar.CELLAR:players()) do
				player:teleport(cellar.OUT)
			end
		end
	end,
})
