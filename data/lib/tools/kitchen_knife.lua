-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Decorates a cake the player carries with the fruit that is cut.
local tools = include("tools/common")

local GREEN = 15
local CAKE, DECORATED_CAKE = 6277, 6278
local fruits = tools.set(
	3584, 3585, 3586, 3587, 3588, 3589, 3590, 3591, 3592, 3593, 3595, 3596, 5096, 8011, 8012, 8013
)

return function(use)
	local fruit, player = tools.item_of(use), use.player
	if not fruit or not fruits[fruit:type()] or player:carries(CAKE) == 0 then
		return false
	end
	if fruit:remove(1) and player:take(CAKE) then
		player:hand(DECORATED_CAKE)
		player:count_toward("With a Cherry on Top", 20)
		player:collect_toward("Piece of Cake", "decorated cake", 2)
		world.effect(player:position(), GREEN)
	end
	return true
end
