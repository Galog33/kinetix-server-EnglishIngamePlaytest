-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Bags, boxes and bundles: they are opened and something comes out.
--
-- `draws` gives one of its rows, `gives` all of them and `picks` as many
-- different ones as `count` says. A row is a type and an amount, which may be
-- { fewest, most }; `chance` is how often it comes against the others.
-- ASSUMED(15.40): the numbers are what players counted opening them
-- (TibiaWiki), or the same for all where nobody counted.
--
-- `tells` says what came out, `says` in a row are its own words, and `beside`
-- is the region the player has to be in.
local items = include("items")

local DREAM = "You try to concentrate and your dream comes true. "
-- ASSUMED(15.40): how far from the device it still works.
local DREAMCATCHER = world.region({ areas = { { 33624, 32365, 33633, 32375, 4, 5 } } })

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
	-- supernatural box: a vessel
	[37457] = { effect = "prismatic spark", draws = { { 37572 }, { 37573 }, { 37574 }, { 37575 }, { 37576 } } },
	-- balloon box
	[37461] = { effect = "prismatic spark", draws = {
		{ 37471 }, { 37472 }, { 37496 }, { 37497 }, { 37498 }, { 37499 }, { 37500 }, { 37501 }, { 37513 }, { 37514 },
		{ 37515 }, { 37516 }, { 37517 }, { 37518 },
	} },
	-- special carpet box
	[37462] = { effect = "prismatic spark", draws = {
		{ 37354 }, { 37357 }, { 37358 }, { 37360 }, { 37362 }, { 37364 },
	} },
	-- luminous box
	[37463] = { effect = "prismatic spark", draws = { { 37543 }, { 37544 }, { 37545 } } },
	-- box full of presents
	[37465] = { effect = "prismatic spark", draws = {
		{ 37562 }, { 37563 }, { 37564 }, { 37565 }, { 37566 }, { 37567 }, { 37568 }, { 37569 }, { 37570 }, { 37571 },
	} },
	-- embroidered box
	[37466] = { effect = "prismatic spark", draws = { { 37540 }, { 37541 }, { 37542 } } },
	-- carpet box
	[37467] = { effect = "prismatic spark", draws = {
		{ 37366 }, { 37374 }, { 37375 }, { 37376 }, { 37377 }, { 37378 }, { 37379 }, { 37380 }, { 37382 }, { 37390 },
		{ 37391 }, { 37392 }, { 37393 }, { 37394 }, { 37395 }, { 37396 },
	} },
	-- special fx box: rockets
	[37468] = { effect = "prismatic spark", draws = {
		{ 37448, chance = 103 }, { 37450, chance = 81 }, { 37451, chance = 92 }, { 37452, chance = 104 },
		{ 37453, chance = 131 }, { 37454, chance = 124 }, { 37455, chance = 116 }, { 37456, chance = 100 },
		{ 37458, chance = 52 }, { 37459, chance = 47 }, { 37460, chance = 113 },
	} },
	-- special balloon box
	[37469] = { effect = "prismatic spark", draws = {
		{ 37502 }, { 37503 }, { 37504 }, { 37505 }, { 37506 }, { 37507 }, { 37508 }, { 37509 }, { 37510 }, { 37511 }, { 37512 },
	} },
	-- box full of decoration: presents, pinata, embroidered box, luminous box
	[37614] = { effect = "prismatic spark", draws = { { 37465 }, { 37717 }, { 37466 }, { 37463 } } },
	-- belongings of a deceased, from 5,949 opened
	[12413] = { effect = "poff", tells = true, draws = {
		{ chance = 124, says = "You found nothing useful." },
		{ 2996, chance = 864 }, { 3123, chance = 826 }, { 3122, chance = 806 }, -- broken piggy bank, worn boots, dirty cape
		{ 3031, 6, chance = 349 }, { 3723, chance = 307 }, { 3492, 4, chance = 305 }, -- gold, white mushroom, worms
		{ 3606, chance = 298 }, { 5890, chance = 276 }, { 3291, chance = 261 }, -- egg, chicken feather, knife
		{ 5899, chance = 232 }, { 5894, chance = 229 }, { 9689, chance = 218 }, -- turtle shell, bat wing, troll hair
		{ 8031, chance = 205 }, { 5902, chance = 191 }, { 3572, chance = 73 }, -- spider fangs, honeycomb, scarf
		{ 12787, chance = 50 }, { 3083, chance = 49 }, { 12786, chance = 47 }, -- plague bell, garlic necklace, plague mask
		{ 2995, chance = 44 }, { 3026, chance = 41 }, { 5879, chance = 36 }, -- piggy bank, white pearl, spider silk
		{ 5880, chance = 30 }, { 9646, chance = 25 }, { 2991, chance = 23 }, -- iron ore, book of prayers, doll
		{ 5895, chance = 21 }, { 12519, chance = 15 }, { 3079 }, -- fish fin, slug drug, boots of haste
	} },
	-- gooey mass, from 1,998
	[14172] = { effect = "poison hit", draws = {
		{ 3035, 2, chance = 409 }, { 14084, 10, chance = 409 }, { 239, 2, chance = 400 }, -- platinum, larvae, health potion
		{ 238, 2, chance = 383 }, { 3027, 2, chance = 363 }, { 9058, chance = 17 }, -- mana potion, black pearl, gold ingot
		{ 14143, chance = 7 }, { 14089, chance = 4 }, -- four-leaf clover, hive scythe
	} },
	-- gnomish supply package, from 3,356
	[15698] = { effect = "dung", draws = {
		{ 3723, 20, chance = 494 }, { 16103, chance = 347 }, { 15793, 15, chance = 270 }, -- mushrooms, pie, crystalline arrows
		{ 16167, chance = 267 }, { 16143, 15, chance = 262 }, { 236, 2, chance = 195 }, -- crystal, envenomed arrows, potion
		{ 237, 2, chance = 194 }, { 268, 4, chance = 176 }, { 266, 4, chance = 173 }, -- potions
		{ 238, chance = 149 }, { 239, chance = 140 }, { 7443, chance = 112 }, { 5911, chance = 110 }, -- potions, red cloth
		{ 7439, chance = 104 }, { 7440, chance = 104 }, { 3035, 5, chance = 97 }, -- berserk, mastermind, platinum
		{ 16165, chance = 41 }, { 16257, chance = 34 }, { 16254, chance = 32 }, -- pet pig, vouchers
		{ 3043, chance = 18 }, { 3039, chance = 13 }, { 3037, chance = 10 }, { 16242, chance = 10 }, -- crystal coin, gems, crystal
		{ 3041, chance = 2 }, { 3038, chance = 2 },
	} },
	-- belongings of The Ravager and of Death Priest Shargon
	[21333] = { effect = "green magic", draws = { { 3043 }, { 3041 }, { 3038 }, { 3331 } } },
	[21334] = { effect = "green magic", draws = { { 3043 }, { 5741 }, { 3324 }, { 9056 } } },
	-- shaggy ogre bag, from 969
	[22763] = { effect = "dung", draws = {
		{ 22187, 5, chance = 278 }, { 22189, chance = 131 }, { 22188, chance = 97 }, -- meat, nose ring, ear stud
		{ 22184, chance = 91 }, { 22194, 2, chance = 62 }, { 3403, chance = 56 }, -- talisman, opals, tribal mask
		{ 22191, chance = 52 }, { 22193, 3, chance = 42 }, { 3443, chance = 30 }, -- skull fetish, onyx chips, tusk shield
		{ 3560, chance = 29 }, { 7432, chance = 26 }, { 3406, chance = 25 }, -- bast skirt, furry club, feather headdress
		{ 22192, chance = 15 }, { 22172, chance = 12 }, { 7413, chance = 8 }, -- shamanic mask, ogre choppa, titan axe
		{ 22171, chance = 6 }, { 7452, chance = 5 }, { 5668, chance = 3 }, { 22183 }, -- klubba, squelcher, skull, scepta
	} },
	-- mysterious remains, from 1,813
	[23509] = { effect = "dung", draws = {
		{ 2958, chance = 191 }, { 15698, chance = 151 }, { 3037, chance = 144 }, -- war horn, supply package, yellow gem
		{ 5880, chance = 111 }, { 5882, chance = 104 }, { 2995, chance = 90 }, -- iron ore, red dragon scale, piggy bank
		{ 3083, chance = 88 }, { 3049, chance = 88 }, { 3044, chance = 84 }, -- garlic necklace, stealth ring, tusk
		{ 22763, chance = 81 }, { 12548, chance = 72 }, { 3572, chance = 71 }, -- ogre bag, apple slices, scarf
		{ 3046, chance = 69 }, { 3036, chance = 69 }, { 22737, chance = 69 }, -- light wand, violet gem, rift carpet
		{ 6570, chance = 68 }, { 5879, chance = 64 }, { 22731, chance = 63 }, -- surprise bag, spider silk, rift tapestry
		{ 23536, chance = 61 }, { 9058, chance = 58 }, { 8899, chance = 15 }, { 5892, chance = 2 }, -- carpet, ingot, legs, iron
	} },
	-- mystery box: blood or heart of the mountain
	[26186] = { effect = "dung", draws = { { 25361 }, { 25360 } } },
	-- surprise jar, from 2,390: gems, tokens, suspicious device
	[27654] = { effect = "dung", draws = {
		{ 3041, chance = 1007 }, { 22516, chance = 630 }, { 3036, chance = 331 }, { 27653, chance = 229 }, { 22721, chance = 193 },
	} },
	-- unrealized dream, from 8,480. It needs the Dreamcatcher Device
	[20264] = { effect = "bubbles", beside = DREAMCATCHER, draws = {
		{ 3108, chance = 909, says = DREAM .. "You knew it would be some rubbish!" },
		{ 2992, chance = 877, says = DREAM .. "You wished for something cool." },
		{ 5792, chance = 826, says = DREAM .. "You just wondered if you'd be lucky this time." },
		{ 906, chance = 811, says = DREAM .. "You were that curious for the surprise." }, -- it explodes
		{ 3568, chance = 811, says = "You try to concentrate and ... Oops, where did that dream come from?" },
		{ 3659, chance = 809, says = DREAM .. "You just thought about spring." },
		{ 3463, chance = 806, says = DREAM .. "You shouldn't really think about yourself that often." },
		{ 2995, chance = 411, says = DREAM .. "You just thought about your wealth." },
		{ 2950, chance = 409, says = DREAM .. "Well, part of. You thought about getting rich and a pile of loot..." },
		{ 651, chance = 354, says = DREAM .. "Somehow you seemed to get distracted when you thought of Ferumbras." },
		{ 5929, chance = 328, says = DREAM .. "You just thought about a loyal companion." },
		{ 3577, chance = 272, says = DREAM .. "Unfortunately you were subconsciously thinking about something to eat." },
		{ 20271, chance = 175, says = DREAM .. "You just thought about a true challenge." },
		{ 20272, chance = 170, says = DREAM .. "You just thought about a true challenge." },
		{ 20270, chance = 160, says = DREAM .. "You just thought about a true challenge." },
		{ 20062, chance = 109, says = DREAM .. "You couldn't focus on anything specific." },
		{ 7459, chance = 51, says = DREAM .. "Sadly you had cold ears just in that moment." },
		{ 3004, chance = 50, says = DREAM .. "You wonder what were you thinking about." },
		{ 20275, chance = 43, says = DREAM .. "You wonder what were you thinking about." },
		{ 20273, chance = 43, says = DREAM .. "You just thought about a true challenge." },
		{ 3242, chance = 36, says = DREAM .. "You just thought about having a true friend." },
		{ 12548, chance = 20, says = DREAM .. "You thought about your sore feet." },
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
		if box.beside and not box.beside:contains(player:position()) then
			return player:refuse("Sorry, not possible.")
		end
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
		if rows[1].says then
			player:say(rows[1].says)
		elseif box.tells then
			local type, count = rows[1][1], rows[1][2] or 1
			player:say(("You found %s in the bag."):format(count > 1 and ("%d %s"):format(count, kind(type, "plural"))
				or ("%s %s"):format(kind(type, "article"), kind(type, "name"))))
		end
		if box.achievement then
			player:count_toward(box.achievement[1], box.achievement[2])
		end
	end,
})
