-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What quests want of tools. Each quest says here what happens when one is used
-- on something of its own; the tools ask this before doing their common work.
local tools = include("tools/common")

local quests = {}

local marks = { "position", "unique_id", "action_id", "type" }
local wanted = {} -- by tool, mark and key

local function key_of(mark, value)
	if mark == "position" then
		return (value.x * 0x10000 + value.y) * 16 + value.z
	end
	return value
end

-- `given` has one or more of the marks, each a value or a list of them, and
-- `run`, which receives the use, the item aimed at and the tile. Returning
-- false leaves it to another quest that wants the same, and then to the common
-- work of the tool. The item may be nothing when a position is asked for. With
-- `carried` it also goes for what is in a backpack, and then there is no tile.
function quests.want(names, given)
	assert(type(given.run) == "function", "a quest needs a function in 'run'")
	local asked = false
	for _, name in ipairs(type(names) == "table" and names or { names }) do
		wanted[name] = wanted[name] or { position = {}, unique_id = {}, action_id = {}, type = {} }
		for _, mark in ipairs(marks) do
			local values = given[mark]
			if values and (type(values) ~= "table" or values.x) then
				values = { values }
			end
			for _, value in ipairs(values or {}) do
				local key = key_of(mark, value)
				local list = wanted[name][mark][key] or {}
				wanted[name][mark][key] = list
				list[#list + 1] = given
				asked = true
			end
		end
	end
	assert(asked, "a quest needs a position, unique_id, action_id or type")
end

-- Whether a quest took care of what a tool was used on.
function quests.serve(name, use)
	local here, tile = wanted[name], tools.ground_of(use)
	if not here then
		return false
	end
	local target = tools.item_of(use)
	for _, mark in ipairs(marks) do
		local value
		if mark == "position" then
			value = tile and tile.position
		else
			-- One quest may have taken it away and left the rest to others.
			value = target and target:exists() and target[mark](target)
		end
		for _, wish in ipairs(value and here[mark][key_of(mark, value)] or {}) do
			if (tile or wish.carried) and wish.run(use, target, tile) ~= false then
				return true
			end
		end
	end
	return false
end

-- The same for an item that only quests have a use for, by its type: what it
-- does when used on something.
function quests.use_on(item, given)
	assert(type(item) == "number", "it needs the type of the item")
	if not wanted[item] then
		on.use({ type = item, run = function(use) return quests.serve(item, use) end })
	end
	quests.want(item, given)
end

return quests
