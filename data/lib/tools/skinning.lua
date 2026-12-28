-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What the obsidian knife and the blessed stake take from fresh corpses.
local tools = include("tools/common")

local skinning = {}

-- Tries once: the corpse goes one stage further whether it worked or not.
-- `rows` has, by corpse, { what it gives, corpse after it, times in a hundred }.
-- False if there is no such corpse there.
function skinning.try(use, rows, achievement, goal)
	local tile, corpse = tools.ground_of(use), nil
	if use.target and use.target:is_item() then
		corpse = rows[use.target:type()] and use.target
	end
	-- Someone may stand on it.
	for _, item in ipairs(not corpse and tile and tile:items() or {}) do
		corpse = rows[item:type()] and item or corpse
	end
	if not corpse then
		return false
	end
	local gives, after, chance = unpack(rows[corpse:type()])
	local at = corpse:position()
	chance = chance * use.player:scavenge_factor(corpse:type())
	if not corpse:become(after) then
		return false
	elseif math.random() * 100 >= chance then
		world.effect(at, "yellow spark")
		return true
	end
	use.player:hand(gives)
	use.player:count_toward(achievement, goal)
	world.effect(at, "green magic")
	return true
end

return skinning
