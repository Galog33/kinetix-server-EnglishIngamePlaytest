-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The familiar comes back with its player, for the time it still had.
local familiars = include("familiars")

on.login(function(player)
	local left = familiars.left(player)
	if familiars.check(player) and left > 0 then
		familiars.call(player, left)
	end
end)

on.logout(function(player)
	familiars.forget(player)
end)

on.advance(function(event)
	if event.skill == "level" and event.to >= familiars.LEVEL then
		familiars.check(event.player)
	end
end)

on.death({
	monster = familiars.monsters,
	run = function(event)
		local player = event.creature:master()
		if player and player:is_player() then
			familiars.gone(player)
		end
	end,
})
