-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What a Foolish Quest: how far the pranks of the fool went.
local fool = {}

fool.VICTIMS = 10
local VICTIMS = {
	"SimonTheBeggar", "Markwin", "Ariella", "Hairycles", "Djinn", "AvarTar", "OrcKing", "Lorbas", "Wyda", "Hjaern",
}

-- To how many of them the player gave a cookie.
function fool.cookies(player)
	local count = 0
	for _, name in ipairs(VICTIMS) do
		if player:quest("U8_1.WhatAFoolishQuest.CookieDelivery." .. name) == 1 then
			count = count + 1
		end
	end
	return count
end

return fool
