-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The White Pearl: an old pot tells which of the two ways one of the
-- teleports takes.
local places, passages = include("quests/places"), include("quests/passages")
local at = world.position

local POT, pot_place = 3465, at(33145, 32862, 7)

passages.open({
	position = at(33148, 32864, 7),
	effect = "green magic",
	to = function()
		return places.find(POT, pot_place) and at(33151, 32864, 7) or at(33145, 32863, 7)
	end,
})

passages.open({ position = at(33150, 32864, 7), effect = "green magic", to = at(33147, 32864, 7) })
