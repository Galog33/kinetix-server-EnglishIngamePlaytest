-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Opens weak ground and ice, and refines stones. Who stands on what opens
-- stays there: only a shovel makes people fall.
local tools = include("tools/common")

local HIT, SPARK = 10, 4

local weak_ground, EARTH, HOLE = tools.set(354, 355), 372, 394
-- What the map marks to be opened.
local WEAK = 101

-- ASSUMED(15.40): that a pick opens loose piles too, as in Canary.
local opens = { [593] = 594, [606] = 615, [608] = 609, [867] = 868, [7200] = 7236, [21341] = 21342 }

local SHINY_STONE = 10310
-- Type and how many came out of 4285 stones refined in the official game.
local treasures, ALL = { { 3028, 2107 }, { 3035, 1942 }, { 3031, 205 }, { 3043, 31 } }, 4285

local function refine(use, stone)
	local at = stone:position()
	if not stone:remove(1) then
		return
	end
	local roll = math.random(ALL)
	for _, treasure in ipairs(treasures) do
		roll = roll - treasure[2]
		if roll <= 0 then
			use.player:hand(treasure[1])
			break
		end
	end
	if at then
		world.effect(at, SPARK)
	end
	use.player:count_toward("Petrologist", 100)
end

return function(use)
	local target, tile = tools.item_of(use), tools.ground_of(use)
	local type = target and target:type()
	if type == SHINY_STONE then
		refine(use, target)
		return true
	elseif not type or not tile then
		return false
	end
	if type == EARTH or weak_ground[type] and target:action_id() == WEAK then
		-- The hole closes as weak ground, which only opens again if marked.
		target:set_attribute("action_id", WEAK)
		target:become(HOLE)
	elseif opens[type] then
		target:become(opens[type])
		world.effect(tile.position, HIT)
	else
		return false
	end
	return true
end
