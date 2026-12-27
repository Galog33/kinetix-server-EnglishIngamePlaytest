-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Dice, by the side they show: 5792 is one and 5797 is six.
local BEFORE_ONE = 5791
local HEARD = 3 -- tiles away

-- Dice do not roll in depots.
-- ASSUMED(15.40): a depot is a protection zone with a depot locker in view.
local function is_in_depot(at)
	if not world.tile(at):is_protected() then
		return false
	end
	for x = -8, 8 do
		for y = -6, 6 do
			local tile = world.tile(at:offset(x, y))
			for _, type in ipairs(tile and tile:types() or {}) do
				if kind(type, "role") == "depot" then
					return true
				end
			end
		end
	end
	return false
end

on.use({
	type = { 5792, 5793, 5794, 5795, 5796, 5797 },
	run = function(use)
		local player, at = use.player, use.item:position()
		if is_in_depot(player:position()) then
			return player:refuse("Sorry, not possible.")
		end
		local value = math.random(6)
		if not use.item:become(BEFORE_ONE + value) then
			return
		end
		if not player:is_hidden() then
			world.effect(at, "dung") -- what the client shows for dice too
			for _, other in ipairs(world.around(at, HEARD)) do
				if other:is_player() then
					player:say(("%s rolled a %d."):format(player:name(), value), at, other)
				end
			end
		end
		-- Three sixes in a row.
		local sixes = value == 6 and (player:data("die-rolled-six") or 0) + 1 or nil
		player:set_data("die-rolled-six", sixes)
		if sixes == 3 then
			player:achieve("Number of the Beast")
		end
	end,
})
