-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- A Father's Burden: what the corpses of two bosses have for the father.
local CORPSES = "U8_6.AFathersBurden.Corpse."

local corpses = {
	[11589] = { gives = 11550, quest = CORPSES .. "Scale", says = "You acquired Glitterscale's scale." },
	[11590] = { gives = 11548, quest = CORPSES .. "Sinew", says = "You acquired Heoni's sinew" },
}

on.use({
	type = { 11589, 11590 },
	run = function(use)
		local player, corpse = use.player, corpses[use.item:type()]
		if player:quest(corpse.quest) == 1 then
			return false
		end
		player:set_quest(corpse.quest, 1)
		player:hand(corpse.gives)
		player:say(corpse.says)
	end,
})
