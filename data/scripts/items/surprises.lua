-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Bags, boxes and bundles: they are opened and something comes out.
--
-- `draws` gives one of its rows, `gives` all of them and `picks` as many
-- different ones as `count` says. A row is a type and an amount, which may be
-- { fewest, most }; `chance` is how often it comes against the others.
-- ASSUMED(15.40): the numbers are what players counted opening them
-- (TibiaWiki), or the same for all where nobody counted.
local items = include("items")

local boxes = {
	-- surprise bag, blue
	[6570] = { effect = "gift", draws = {
		{ 6577 }, { 6575 }, { 3598, 10 }, { 6393 }, { 6572 }, { 6574 }, -- balloons, cookies, cream cake, trumpet, chocolate
		{ 6569, 3 }, { 6578 }, { 6279 }, { 6576 }, { 2995 }, -- candy, hat, party cake, rocket, piggy bank
	} },
	-- surprise bag, red
	[6571] = { effect = "gift", draws = {
		{ 6576, chance = 3228 }, { 6393, chance = 1411 }, { 6574, chance = 769 }, -- rocket, cream cake, chocolate
		{ 6578, chance = 700 }, { 2995, chance = 347 }, { 3036, chance = 117 }, -- hat, piggy bank, violet gem
		{ 5944, chance = 107 }, { 3039, chance = 24 }, { 2993, chance = 15 }, -- soul orb, red gem, teddy bear
		{ 5080, chance = 13 }, { 3420, chance = 12 }, { 3079, chance = 10 }, -- panda teddy, demon shield, boots of haste
		{ 3386, chance = 10 }, { 3392, chance = 8 }, { 3057, chance = 6 }, -- dragon scale mail, royal helmet, amulet of loss
		{ 5791, chance = 4 }, -- stuffed dragon
	} },
	-- suspicious surprise bag
	[8853] = { effect = "gift", draws = {
		{ chance = 249, effect = "cream" }, -- nothing but cream
		{ 651, chance = 136 }, { 2397, chance = 133 }, { 2995, chance = 108 }, -- spellwand, yellow pillow, piggy bank
		{ 6574, chance = 62 }, { 6393, chance = 41 }, { 7377, chance = 15 }, -- chocolate, cream cake, ice cream
		{ 906, chance = 10 }, { 123, chance = 2 }, { 8778, chance = 1 }, -- a present that explodes, toy mouse, jester doll
	} },
	-- surprise bag with things of pirates
	[14751] = { effect = "gift", draws = {
		{ 9642, { 1, 15 } }, { 3581, { 1, 15 } }, { 5917 }, { 3273 }, { 10302 }, { 9019 }, { 5928 }, { 5926 },
		{ 5927 }, { 6095 }, { 5918 }, { 6097 }, { 6098 }, { 5461 }, { 5090 },
	} },
	-- surprise bag with sweets and eggs
	[14759] = { effect = "gift", draws = {
		{ 6569, { 1, 10 } }, { 6541, { 1, 10 } }, { 6542, { 1, 10 } }, { 6543, { 1, 10 } }, { 6544, { 1, 10 } },
		{ 6545, { 1, 10 } }, { 6574 }, { 4839 }, { 6570 }, { 6571 }, { 3215 },
	} },
	-- glooth bag, from 2,263 opened
	[21203] = { effect = "poison hit", draws = {
		{ 21158, 2, chance = 424 }, { 21183, chance = 348 }, { 21178, chance = 340 }, -- spear, amulet, club
		{ 21180, chance = 335 }, { 21179, chance = 334 }, { 21295, chance = 140 }, -- axe, blade, backpack
		{ 21143, 10, chance = 114 }, { 21144, 10, chance = 111 }, { 21146, 10, chance = 104 }, -- sandwich, soup, steak
		{ 21186, chance = 13 }, -- control unit
	} },
	-- music box of TibiaSpace.com
	[12045] = { effect = "poff", draws = {
		{ 3246 }, { 10227, chance = 2 }, { 11588, chance = 3 }, { 3549, chance = 4 }, { 3420, chance = 5 }, -- boots of waterwalking, nightmare doll, elixir, soft boots, demon shield
		{ 3043, 17, chance = 10 }, { 3031, chance = 20 }, { 3043, chance = 30 }, { 3031, 50, chance = 25 }, -- coins
	} },
	-- christmas bundles: red, blue, green
	[6506] = { effect = "gift", count = 7, achievement = { "Santa's Li'l Helper", 25 }, picks = {
		{ 6569, 15 }, { 3585, 5 }, { 3586, 10 }, { 3598, 20 }, { 3599, 10 }, { 6500 }, { 6501 }, { 6489 }, { 6503 }, { 6387 },
	} },
	[6507] = { effect = "gift", count = 7, achievement = { "Santa's Li'l Helper", 25 }, picks = {
		{ 6569, 15 }, { 3585, 5 }, { 3586, 10 }, { 3598, 20 }, { 3599, 10 }, { 6500 }, { 6501 }, { 6489 }, { 6505 }, { 6387 },
	} },
	[6508] = { effect = "gift", count = 7, achievement = { "Santa's Li'l Helper", 25 }, picks = {
		{ 6569, 15 }, { 3585, 5 }, { 3586, 10 }, { 3598, 20 }, { 3599, 10 }, { 6500 }, { 6501 }, { 6489 }, { 6502 }, { 6387 },
	} },
	-- 25 years: small reward box
	[39704] = { effect = "prismatic spark", gives = {
		{ 37530, 2 }, { 37531, 2 }, { 37532, 2 }, { 37533, 2 }, { 37461, 2 }, { 37463 }, { 37467 }, { 37468, 3 },
	} },
	-- reward box
	[39705] = { effect = "prismatic spark", gives = {
		{ 37530, 2 }, { 37531, 2 }, { 37532, 2 }, { 37533, 2 }, { 37461, 2 }, { 37463 }, { 37467, 2 }, { 37468, 3 },
		{ 37462, 2 }, { 37465, 2 }, { 37457 }, { 37469, 2 }, { 37466 },
	} },
	-- box full of balloons, no. 0 to 9
	[39706] = { effect = "prismatic spark", gives = {
		{ 39671 }, { 39672 }, { 39673 }, { 39674 }, { 39675 }, { 39676 }, { 39677 }, { 39678 }, { 39679 }, { 39680 },
	} },
	-- big reward box
	[39710] = { effect = "prismatic spark", gives = {
		{ 39693 }, { 37530, 2 }, { 37531, 2 }, { 37532, 2 }, { 37533, 2 }, { 37461, 2 }, { 37463 }, { 37467, 2 },
		{ 37468, 3 }, { 37462, 2 }, { 37465, 2 }, { 37457 }, { 37469, 2 }, { 37466 },
	} },
}

-- Some different rows of a list.
local function pick(rows, count)
	local left, picked = {}, {}
	for index, row in ipairs(rows) do
		left[index] = row
	end
	for index = 1, count do
		picked[index] = table.remove(left, math.random(#left))
	end
	return picked
end

on.use({
	type = items.types(boxes),
	run = function(use)
		local player, box = use.player, boxes[use.item:type()]
		local rows = box.gives or box.picks and pick(box.picks, box.count) or { items.draw(box.draws) }
		local gives = {}
		for _, row in ipairs(rows) do
			if row[1] then
				local count = row[2] or 1
				gives[#gives + 1] = { row[1], type(count) == "table" and math.random(count[1], count[2]) or count }
			end
		end
		local at = use.item:position()
		if not items.trade(player, { item = use.item, gives = gives }) then
			return
		end
		world.effect(at, rows[1].effect or box.effect)
		if box.achievement then
			player:count_toward(box.achievement[1], box.achievement[2])
		end
	end,
})
