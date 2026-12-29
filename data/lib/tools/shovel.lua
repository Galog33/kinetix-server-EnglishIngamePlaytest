-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Opens loose stone piles and looks for treasures in the sand. The server does
-- it; what there is to dig is said in items/digging.toml.
local tools = include("tools/common")

return function(use)
	local target = tools.item_of(use)
	return target ~= nil and use.player:dig(target)
end
