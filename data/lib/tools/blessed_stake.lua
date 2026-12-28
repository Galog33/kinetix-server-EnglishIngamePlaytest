-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Dust of vampires and demons.
local skinning = include("tools/skinning")

local DEMON_DUST, VAMPIRE_DUST = 5906, 5905

-- What it gives, the corpse after it and how often in a hundred, from what
-- players wrote down.
local corpses = {
	[4097] = { DEMON_DUST, 4098, 9.6 }, [5995] = { DEMON_DUST, 4098, 9.6 }, -- demon
	[4137] = { VAMPIRE_DUST, 4138, 5 }, [6006] = { VAMPIRE_DUST, 4138, 5 }, -- vampire
	[8738] = { VAMPIRE_DUST, 8742, 5 }, [8744] = { VAMPIRE_DUST, 8742, 5 }, -- vampire bride
	[18958] = { VAMPIRE_DUST, 18959, 5 }, [18961] = { VAMPIRE_DUST, 18959, 5 }, -- vampire viscount
	-- ASSUMED(15.40): lords such as The Count, as often as the others.
	[8109] = { VAMPIRE_DUST, 8111, 5 }, [8110] = { VAMPIRE_DUST, 8111, 5 },
}

return function(use)
	return skinning.try(use, corpses, "Ashes to Dust", 500)
end
