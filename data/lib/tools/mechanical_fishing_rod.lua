-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- It takes nails for worms and catches mechanical fish.
local fishing = include("tools/fishing")

local NAIL, MECHANICAL_FISH = 953, 9307

return function(use)
	return fishing.find(use) or fishing.try(use, { bait = NAIL, common = MECHANICAL_FISH }) ~= false
end
