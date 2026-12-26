-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Cuts sugar cane that was burnt and is no longer on fire.
local tools = include("tools/common")

local crops = {
	[5463] = { into = 5462, gives = 5466, achievement = "Natural Sweetener", goal = 50 },
}

return function(use)
	return tools.harvest(use, crops)
end
