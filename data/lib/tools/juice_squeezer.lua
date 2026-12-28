-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Fruits give juice, which fills an empty vial.
local tools = include("tools/common")

local VIAL, FRUIT_JUICE, COCONUT_MILK, COCONUT = 2874, 14, 15, 3589
local fruits = tools.set(3584, 3585, 3586, 3587, 3588, COCONUT, 3590, 3591, 3592, 3593, 3595, 3596, 5096, 8011, 8012, 8013)

return function(use)
	local fruit = tools.item_of(use)
	if not fruit or not fruits[fruit:type()] then
		return false
	end
	local player, juice = use.player, fruit:type() == COCONUT and COCONUT_MILK or FRUIT_JUICE
	if player:carries(VIAL, 0) < 1 then
		player:refuse("You need an empty vial.")
	elseif fruit:remove(1) and player:take(VIAL, 1, 0) then
		player:hand(VIAL, 1, juice)
	end
	return true
end
