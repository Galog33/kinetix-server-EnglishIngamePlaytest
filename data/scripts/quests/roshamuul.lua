-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Roshamuul: stones that may give gravel for mortar, and the box with the
-- mouthpieces. The gravel itself is taken by the older scripts.
local quests = include("tools/quests")

local STONE, GRAVEL, CRUSHED, BACK_AFTER = 20135, 20133, 20134, 60

quests.want("pick", {
	type = STONE,
	run = function(use, stone, tile)
		local at = tile.position
		if math.random(100) > 50 then
			stone:become(GRAVEL)
			use.player:message("Crushing the stone produces some fine gravel.")
		else
			stone:become(CRUSHED)
			world.monster("Frazzlemaw", at)
			use.player:message("Crushing the stone yields nothing but slightly finer, yet still unusable rubber.")
		end
		after(BACK_AFTER * 1000, function()
			local here = world.tile(at)
			-- Gravel becomes a crushed stone once it is taken.
			local left = here:item(GRAVEL) or here:item(CRUSHED)
			if left then
				left:become(STONE)
			end
		end)
	end,
})

local MOUTHPIECE, BOX, REFILLED_AFTER = 20057, 9307, 24 * 3600

on.use({
	unique_id = BOX,
	run = function(use)
		if use.player:wait_left("mouthpiece") > 0 then
			return use.player:message("It is empty.")
		end
		local given, reason = use.player:give(MOUTHPIECE, 1)
		if not given then
			return use.player:refuse(reason)
		end
		use.player:start_wait("mouthpiece", REFILLED_AFTER)
		use.player:message("You have found a mouthpiece.")
	end,
})
