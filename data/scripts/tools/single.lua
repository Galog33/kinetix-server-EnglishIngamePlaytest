-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Tools that do one kind of work. What quests want of them comes first.
local quests = include("tools/quests")

local tools = {
	rope = { 3003, 646 },
	shovel = { 3457, 5710 },
	pick = 3456,
	machete = { 3308, 3330 },
	scythe = 3453,
	sickle = 3293,
	kitchen_knife = 3469,
}

for name, types in pairs(tools) do
	local work = include("tools/" .. name)
	on.use({
		type = types,
		run = function(use)
			-- Breaking things with a machete is still in the older scripts.
			return quests.serve(name, use) or use.older() or work(use)
		end,
	})
end

-- These have no work of their own.
for name, type in pairs({ crowbar = 3304, spoon = 3468 }) do
	on.use({
		type = type,
		run = function(use)
			return quests.serve(name, use)
		end,
	})
end
