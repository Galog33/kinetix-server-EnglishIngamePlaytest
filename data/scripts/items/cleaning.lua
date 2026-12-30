-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Cleaning what was found old and dirty.
-- ASSUMED(15.40): the chances are what players counted (TibiaWiki).
local items = include("items")

local MUCK_REMOVER, MUCUS_PLUG = 16101, 16102
local under_the_muck = {
	{ 16120, 5, chance = 236 }, { 16100, chance = 236 }, { 16124, 10, chance = 235 }, -- violet shards, backpack, splinters
	{ 3041, chance = 235 }, { 16097, chance = 224 }, { 16119, 10, chance = 224 }, -- blue gem, mushroom, blue shards
	{ 3333, chance = 81 }, { 8050, chance = 46 }, { 16160, chance = 21 }, -- crystal mace, armor, sword
}

on.use({
	type = MUCK_REMOVER,
	run = function(use)
		local player, plug = use.player, use.target
		if not plug or not plug:is_item() or plug:type() ~= MUCUS_PLUG then
			return false
		end
		local at, found = plug:position(), items.draw(under_the_muck)
		if items.trade(player, { items = { use.item, plug }, gives = { { found[1], found[2] or 1 } } }) then
			world.effect(at, "green rings")
			player:count_toward("Goo Goo Dancer", 100)
		end
	end,
})

local RUST_REMOVER, GOLDEN_ARMOR = 9016, 3360
local broken = {
	armor = "The armor was already damaged so badly that it broke when you tried to clean it.",
	legs = "The legs were already damaged so badly that they broke when you tried to clean them.",
	shield = "The shield was already damaged so badly that it broke when you tried to clean it.",
	helmet = "The helmet was already damaged so badly that it broke when you tried to clean it.",
}
-- The first row of each is how often it breaks.
local rusty = {
	-- heavily rusted armor
	[8894] = { part = "armor", { chance = 3373 },
		{ 3358, chance = 3400 }, { 3377, chance = 2780 }, { 3359, chance = 1445 }, { 3357, chance = 219 } }, -- chain, scale, brass, plate
	-- rusted armor
	[8895] = { part = "armor", { chance = 411 },
		{ 3377, chance = 219 }, { 3358, chance = 177 }, { 3359, chance = 164 }, { 3357, chance = 106 }, -- scale, chain, brass, plate
		{ 3370, chance = 34 }, { 8063, chance = 27 }, { 3381, chance = 5 } }, -- knight, paladin, crown
	-- slightly rusted armor
	[8896] = { part = "armor", { chance = 2093 },
		{ 3359, chance = 2062 }, { 3357, chance = 1243 }, { 3370, chance = 1183 }, -- brass, plate, knight
		{ 3381, chance = 123 }, { 3360, chance = 8 } }, -- crown, golden
	-- heavily rusted legs
	[8897] = { part = "legs", { chance = 252 },
		{ 3558, chance = 269 }, { 3362, chance = 197 }, { 3372, chance = 97 }, { 3557, chance = 11 } }, -- chain, studded, brass, plate
	-- rusted legs
	[8898] = { part = "legs", { chance = 65 },
		{ 3362, chance = 31 }, { 3558, chance = 30 }, { 3557, chance = 17 }, { 3372, chance = 15 }, { 3371, chance = 3 } }, -- studded, chain, plate, brass, knight
	-- slightly rusted legs
	[8899] = { part = "legs", { chance = 512 },
		{ 3372, chance = 486 }, { 3557, chance = 467 }, { 3371, chance = 157 }, { 3382, chance = 30 }, { 3364, chance = 1 } }, -- brass, plate, knight, crown, golden
	-- slightly rusted shield
	[8902] = { part = "shield", { chance = 281 },
		{ 3410, chance = 314 }, { 3432, chance = 289 }, { 7460, chance = 93 }, { 3419, chance = 23 }, { 3434, chance = 1 } }, -- plate, ancient, norse, crown, vampire
	-- rusted helmet
	[8907] = { part = "helmet", { chance = 323 },
		{ 3354, chance = 220 }, { 3376, chance = 187 }, { 3353, chance = 149 }, { 3351, chance = 101 }, -- brass, studded, iron, steel
		{ 3385, chance = 19 }, { 3391, chance = 1 } }, -- crown, crusader
	-- slightly rusted helmet
	[8908] = { part = "helmet", { chance = 823 },
		{ 3353, chance = 960 }, { 3351, chance = 908 }, { 3385, chance = 297 }, { 3391, chance = 64 }, { 3392, chance = 2 } }, -- iron, steel, crown, crusader, royal
}

on.use({
	type = RUST_REMOVER,
	run = function(use)
		local player, target = use.player, use.target
		local rows = target and target:is_item() and rusty[target:type()]
		if not rows then
			return false
		end
		local at, clean = target:position(), items.draw(rows)
		if not clean[1] then
			target:remove()
			player:say(broken[rows.part])
			world.effect(at, "blocked hit")
		elseif target:become(clean[1]) then
			world.effect(at, "green magic")
			player:count_toward("Polisher", 1000)
			if clean[1] == GOLDEN_ARMOR then
				player:collect_toward("Lucky Devil", "golden armor", 2)
			end
		else
			return player:refuse("Sorry, not possible.")
		end
		use.item:remove(1)
	end,
})
