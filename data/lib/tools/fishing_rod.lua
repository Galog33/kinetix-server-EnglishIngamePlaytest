-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

local fishing = include("tools/fishing")

local WORM, FISH = 3492, 3578

return function(use)
	return fishing.find(use) or fishing.try(use, { bait = WORM, common = FISH, counts = true }) ~= false
end
