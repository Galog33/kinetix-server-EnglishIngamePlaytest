-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Primal Menace calls weaker ones of some beasts, which give nothing.
local primal = {}

local function copy(value)
	if type(value) ~= "table" then
		return value
	end
	local new = {}
	for key, inner in pairs(value) do
		new[key] = copy(inner)
	end
	return new
end

-- The one of a beast of `data/monsters`.
function primal.beast(kind)
	local beast = copy(kind)
	beast.name, beast.description = "Primal Pack Beast", "a primal pack beast"
	beast.health = math.floor(beast.health * 0.7 + 0.5)
	beast.experience, beast.loot, beast.bestiary, beast.corpse = nil, nil, nil, nil
	return beast
end

return primal
