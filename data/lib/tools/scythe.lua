-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Cuts wheat and reed.
local tools = include("tools/common")

local crops = {
	[3653] = { into = 3651, gives = 3605, achievement = "Happy Farmer", goal = 200 },
	[30623] = tools.reed,
}

return function(use)
	return tools.harvest(use, crops)
end
