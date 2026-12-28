-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Items that quests put on the map, take away and change.
local places = {}

-- A lever, as it is and pulled.
places.LEVER, places.PULLED = 2772, 2773

function places.find(kind, at)
	local tile = world.tile(at)
	return tile and tile:item(kind) or nil
end

-- Puts one there, unless there is one already.
function places.put(kind, at)
	return places.find(kind, at) or world.create(kind, 1, at)
end

-- Takes one away. False if there is none.
function places.take(kind, at)
	local item = places.find(kind, at)
	return item ~= nil and item:remove(1)
end

-- Turns one into another type. False if there is none.
function places.change(from, into, at)
	local item = places.find(from, at)
	return item ~= nil and item:become(into)
end

-- Turns an item of the map into another type and, after a while, back.
function places.turn_for(item, into, seconds)
	local from, at = item:type(), item:position()
	if not at or not item:become(into) then
		return false
	end
	after(seconds * 1000, function() places.change(into, from, at) end)
	return true
end

-- Moves whoever and whatever lies loose on a tile to another one, for
-- something that comes back there.
function places.clear(at, to)
	local tile = world.tile(at)
	for _, creature in ipairs(tile and tile:creatures() or {}) do
		creature:teleport(to)
	end
	for _, item in ipairs(tile and tile:items() or {}) do
		if kind(item:type(), "movable") then
			item:move_to(to)
		end
	end
end

-- A lever that takes something away and puts it back: `lever`, one position or
-- more, what is there, `kind`, and where, `at`. Who stands there as it comes
-- back goes to `aside`.
function places.gate(given)
	on.use({
		position = given.lever,
		run = function(use)
			if use.item:type() == places.LEVER then
				places.take(given.kind, given.at)
				use.item:become(places.PULLED)
			elseif use.item:type() == places.PULLED then
				places.clear(given.at, given.aside)
				places.put(given.kind, given.at)
				use.item:become(places.LEVER)
			else
				return false
			end
		end,
	})
end

return places
