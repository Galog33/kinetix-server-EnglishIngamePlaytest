-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Barkless: whoever freezes to death there only seems to die.
local DEATH = "U11_40.CultsOfTibia.Barkless.Death"

on.come_back(function(player)
	if player:quest(DEATH) == 1 then
		player:set_quest(DEATH, 0)
		player:heal(player:max_health())
		player:fill_mana(player:max_mana())
		player:end_disguise()
		player:teleport(world.town(player:town()).temple)
	end
end)
