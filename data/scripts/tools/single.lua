-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Tools that do one kind of work. What quests want of them comes first.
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
			return use.older() or work(use)
		end,
	})
end
