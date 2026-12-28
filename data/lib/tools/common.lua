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

-- The item a tool was used on. Clicking where someone stands aims at who is
-- there: then it is what the place is made of, not what lies there loose.
function tools.item_of(use)
	local target = use.target
	if target and target:is_item() then
		return target:exists() and target or nil
	end
	local tile, found = target and tools.ground_of(use), nil
	for _, item in ipairs(tile and tile:items() or {}) do
		if not kind(item:type(), "movable") then
			found = item
		end
	end
	return found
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

-- Turns an item into another type for some seconds. What someone changed in
-- the meantime stays as it is.
function tools.change_for(seconds, item, into)
	local before, at = item:type(), item:position()
	if not item:become(into) then
		return false
	end
	after(seconds * 1000, function()
		local tile = world.tile(at)
		local changed = tile and tile:item(into)
		if changed then
			changed:become(before)
		end
	end)
	return true
end

tools.reed = { into = 30624, gives = 30975 }

-- Whether a fire bug catches fire: 7 times in 10. Else it only smokes, is lost
-- or burns the hand that holds it.
function tools.strikes_fire(use)
	local luck = math.random(10)
	if luck >= 4 then
		return true
	end
	if luck == 1 then
		use.player:wound({ element = "fire", from = 5, to = 5, effect = "burning" })
		use.player:say("OUCH!")
	else
		world.effect(use.at, "poff")
	end
	if luck <= 2 then
		use.item:remove(1)
	end
	return false
end

return tools
