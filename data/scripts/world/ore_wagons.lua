-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The ore wagons of Kazordoon, for who has the weekly ticket, and those of the
-- Lost Cavern, which ask for nothing.
local at = world.position

local TICKET = 30009 -- until when it is valid; the dwarves who sell it write it
local ASKS = "Purchase a weekly ticket from Gewen, Lokur in the post office, The Lukosch brothers or from Brodrosch on the steamboat."
local HIT_AREA = "hit area"

-- { where the wagon is, where it leads }
local city = {
	-- outside
	{ at(32618, 31944, 7), at(32618, 31899, 9) }, -- the south
	{ at(32553, 31931, 7), at(32620, 31899, 9) }, -- the west
	{ at(32601, 31875, 7), at(32614, 31899, 9) }, -- the north
	{ at(32577, 31928, 0), at(32616, 31899, 9) }, -- on top of the Colossus
	{ at(32615, 31899, 9), at(32600, 31875, 7) },
	{ at(32617, 31899, 9), at(32577, 31929, 0) },
	{ at(32619, 31899, 9), at(32619, 31944, 7) },
	{ at(32621, 31899, 9), at(32553, 31930, 7) },
	-- the main gate: to the steamboat, the temple, the shops and the depot
	{ at(32574, 31978, 9), at(32673, 31975, 15) },
	{ at(32574, 31975, 9), at(32625, 31921, 11) },
	{ at(32574, 31972, 9), at(32605, 31902, 9) },
	{ at(32574, 31969, 9), at(32654, 31902, 8) },
	-- the temple: to the main gate, the steamboat, the shops and the depot
	{ at(32624, 31920, 11), at(32575, 31974, 9) },
	{ at(32627, 31920, 11), at(32674, 31975, 15) },
	{ at(32629, 31920, 11), at(32605, 31907, 9) },
	{ at(32632, 31920, 11), at(32655, 31902, 8) },
	-- the steamboat: to the main gate, the temple, the shops and the depot
	{ at(32672, 31974, 15), at(32575, 31977, 9) },
	{ at(32675, 31974, 15), at(32626, 31921, 11) },
	{ at(32677, 31974, 15), at(32605, 31908, 9) },
	{ at(32680, 31974, 15), at(32660, 31902, 8) },
	-- the depot: to the main gate, the temple, the shops and the steamboat
	{ at(32653, 31901, 8), at(32575, 31968, 9) },
	{ at(32656, 31901, 8), at(32631, 31921, 11) },
	{ at(32658, 31901, 8), at(32605, 31903, 9) },
	{ at(32661, 31901, 8), at(32679, 31975, 15) },
	-- the shops: to the steamboat, the temple, the depot and the main gate
	{ at(32604, 31909, 9), at(32678, 31975, 15) },
	{ at(32604, 31906, 9), at(32630, 31921, 11) },
	{ at(32604, 31904, 9), at(32659, 31902, 8) },
	{ at(32604, 31901, 9), at(32575, 31971, 9) },
}

local lost_cavern = {
	{ at(32559, 31851, 7), at(32527, 31842, 9) },
	{ at(32527, 31840, 9), at(32559, 31852, 7) },
	{ at(32515, 31828, 9), at(32498, 31828, 9) },
	{ at(32519, 31825, 9), at(32517, 31806, 9) },
	{ at(32501, 31827, 9), at(32517, 31830, 9) },
	{ at(32494, 31834, 9), at(32490, 31810, 9) },
	{ at(32488, 31812, 9), at(32494, 31831, 9) },
	{ at(32499, 31806, 9), at(32514, 31805, 9) },
	{ at(32511, 31805, 9), at(32497, 31805, 9) },
	{ at(32516, 31808, 9), at(32518, 31827, 9) },
}

local function wagon(row, ride)
	on.use({
		position = row[1],
		run = function(use)
			if use.item:is_movable() then
				return false
			end
			ride(use.player, row[2])
		end,
	})
end

for _, row in ipairs(city) do
	wagon(row, function(player, to)
		if player:storage(TICKET) < time() then
			return player:say(ASKS)
		end
		world.effect(player:position(), "teleport")
		if player:teleport(to) then
			world.effect(to, "teleport")
			player:count_toward("Rollercoaster", 100)
		end
	end)
end

for _, row in ipairs(lost_cavern) do
	wagon(row, function(player, to)
		if player:teleport(to) then
			world.effect(to, HIT_AREA)
		end
	end)
end
