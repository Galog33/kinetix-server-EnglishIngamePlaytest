-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What the scripts of items share.
local items = {}

-- One row of a list. `chance` is how often it comes, against the others; a row
-- without it counts 1.
function items.draw(rows)
	local total = 0
	for _, row in ipairs(rows) do
		total = total + (row.chance or 1)
	end
	local number = math.random(total)
	for _, row in ipairs(rows) do
		number = number - (row.chance or 1)
		if number <= 0 then
			return row
		end
	end
end

-- The keys of a table, to answer for each of them.
function items.types(list)
	local types = {}
	for type in pairs(list) do
		types[#types + 1] = type
	end
	table.sort(types)
	return types
end

-- Takes and gives as one step, or tells the player that it is not possible.
-- For what is in `given`, see `exchange` in the README of scripts/items.
function items.trade(player, given)
	local where = player:exchange(given)
	if not where then
		player:refuse("Sorry, not possible.")
	end
	return where
end

-- The tile an item lies on: nothing if it is worn or in a container.
function items.tile_below(item)
	local tile = world.tile(item:position())
	for _, other in ipairs(tile and tile:items() or {}) do
		if other == item then
			return tile
		end
	end
end

return items
