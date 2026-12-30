-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Ammunition and thrown weapons that do more than a common attack. The attack,
-- the range and who may use them are in items.xml; the server does what is
-- told here, so no script runs as they are shot.
--
--   area         who is around the target is hit too, and nobody is missed
--   effect       shown where it hits
--   over_time    harm that comes little by little
--   black_skull  false if it is not for who has a black skull
local areas = include("areas")

-- How many times each harm comes: { { 4, 3 }, { 9, 2 } } is 3 four times and
-- then 2 nine times.
local function poison(...)
	local hits = {}
	for _, part in ipairs({ ... }) do
		for _ = 1, part[1] do
			hits[#hits + 1] = part[2]
		end
	end
	return { condition = "poison", every = 4, hits = hits }
end

local POISON_ARROW, VIPER_STAR = 3448, 7366
local BURST_ARROWS = { 3449, 22119 }
local DIAMOND_ARROWS = { 25757, 35901 }

weapon(BURST_ARROWS, { area = areas.square1, effect = "fire area", black_skull = false })
weapon(DIAMOND_ARROWS, { area = areas.circle2, effect = "energy hit", black_skull = false })

-- 15.25 release-state: 13 tiles (https://www.tibia.com/news/?id=8833&subtopic=newsarchive).
-- Impact effect mappings follow the community Crystal Server weapon scripts.
local storm_area = areas.diamond(2)
weapon(53168, { area = storm_area, effect = "groundshaker", black_skull = false })
weapon(53169, { area = storm_area, effect = "fire attack", black_skull = false })
weapon(53170, { area = storm_area, effect = "plant attack", black_skull = false })
weapon(53171, { area = storm_area, effect = "ice attack", black_skull = false })
weapon(53172, { area = storm_area, effect = "energy area", black_skull = false })
weapon(POISON_ARROW, { over_time = poison({ 4, 3 }, { 9, 2 }, { 20, 1 }) })
weapon(VIPER_STAR, { over_time = poison({ 10, 2 }, { 20, 1 }) })
