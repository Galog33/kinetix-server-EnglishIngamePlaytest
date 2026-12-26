-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What the tools share.
local tools = {}

function tools.set(...)
	local found = {}
	for _, value in ipairs({ ... }) do
		found[value] = true
	end
	return found
end

-- The item a tool was used on; nothing for creatures.
function tools.item_of(use)
	local target = use.target
	return target and target:is_item() and target:exists() and target or nil
end

-- The tile a tool was used on; nothing for what is in a container or worn.
function tools.ground_of(use)
	return use.at and use.at.x < 65535 and world.tile(use.at) or nil
end

-- Cuts what grows on the ground: it becomes another type and leaves
-- something there to be taken.
function tools.harvest(use, crops)
	local plant, tile = tools.item_of(use), tools.ground_of(use)
	local crop = plant and tile and crops[plant:type()]
	if not crop then
		return false
	end
	plant:become(crop.into)
	if crop.gives then
		world.create(crop.gives, 1, tile.position)
	end
	if crop.achievement then
		use.player:count_toward(crop.achievement, crop.goal)
	end
	return true
end

tools.reed = { into = 30624, gives = 30975 }

return tools
