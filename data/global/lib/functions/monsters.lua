-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What scripts keep about a monster. It is forgotten once the monster is gone.
local kept, count, MANY = {}, 0, 200

local function forget_gone()
	count = 0
	for id in pairs(kept) do
		if Monster(id) then
			count = count + 1
		else
			kept[id] = nil
		end
	end
	MANY = math.max(200, count * 2)
end

function Monster:getStorageValue(key)
	local values = kept[self:getId()]
	local value = values and values[key]
	return value == nil and -1 or value
end

function Monster:setStorageValue(key, value)
	local id = self:getId()
	if not kept[id] then
		if count >= MANY then
			forget_gone()
		end
		kept[id], count = {}, count + 1
	end
	kept[id][key] = value
	return true
end
