-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- One thing used on another makes a third.
local items = include("items")

local function is_one_of(target, types)
	return target and target:is_item() and types[target:type()] or false
end

local RAW_MEAT, ROASTED_MEAT = 22186, 22187

on.use({
	type = RAW_MEAT,
	run = function(use)
		if not is_one_of(use.target, { [1998] = true }) then -- campfire
			return false
		elseif use.item:become(ROASTED_MEAT) then
			world.effect(use.target:position(), "burning")
		end
	end,
})

-- ASSUMED(15.40): it often fails, players say, but not how often.
local MOLTEN_GOLD, FIR_TREE, FIR_CONE, GOLDEN_CONE = 12804, 3614, 19111, 12550
local gilded = {
	[FIR_TREE] = {
		"Carefully you drizzle some of the gold on top of the finest fir cone you could find on this tree.",
		"Drizzling all over a fir cone you picked from the tree, the molten gold only covers about half of it - not enough.",
	},
	[FIR_CONE] = {
		"Carefully you drizzle some of the gold on top of the fir cone.",
		"Drizzling all over the fir cone, the molten gold only covers about half of it - not enough.",
	},
}

on.use({
	type = MOLTEN_GOLD,
	run = function(use)
		local texts = is_one_of(use.target, gilded)
		if not texts then
			return false
		end
		local works = math.random(100) <= 50
		local paid = { use.item, use.target:type() == FIR_CONE and use.target or nil }
		if items.trade(use.player, { items = paid, gives = works and { { GOLDEN_CONE, 1 } } or nil }) then
			use.player:message(texts[works and 1 or 2])
		end
	end,
})

-- Poison of dead cobras, for the caldrons of the ritual in Ankrahmun. The
-- monsters there ask until when they are weak.
local EMPTY_FLASK, FLASK = 31297, 31296
local WEAK_UNTIL, HALF_AN_HOUR = "storage.30056", 1800

on.use({
	type = EMPTY_FLASK,
	run = function(use)
		if not is_one_of(use.target, { [4188] = true, [4189] = true, [4190] = true }) then
			return false
		end
		use.item:become(FLASK)
	end,
})

on.use({
	type = FLASK,
	run = function(use)
		if not is_one_of(use.target, { [31284] = true, [31285] = true, [31286] = true, [31287] = true }) then
			return false
		elseif use.item:become(EMPTY_FLASK) then
			world.set_data(WEAK_UNTIL, time() + HALF_AN_HOUR)
			world.effect(use.target:position(), "green smoke")
			use.player:message("You carefully pour just a tiny, little, finely dosed... and there goes the whole content of the bottle. Stand back!")
		end
	end,
})

local BUSH, PICKED, BLUEBERRY = 3699, 3700, 3588

on.use({
	type = BUSH,
	run = function(use)
		if use.item:become(PICKED) then
			world.create(BLUEBERRY, 3, use.item:position())
			use.player:count_toward("Bluebarian", 500)
		end
	end,
})
