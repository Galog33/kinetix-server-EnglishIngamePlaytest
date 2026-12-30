-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Leather and other parts of fresh corpses, statues of marble and ice, melons
-- of tourmaline and rockets that were lit.
local tools, skinning = include("tools/common"), include("tools/skinning")
local fireworks, items = include("items/fireworks"), include("items")

------------------------------------------------------------------- corpses

local MINOTAUR, LIZARD = 5878, 5876 -- leather
local GREEN, RED, FUR, HORN, MEAT, STEAK = 5877, 5948, 5893, 5925, 22186, 10219

-- What it gives, the corpse after it and how often in a hundred, from what
-- players wrote down. Each kind has two: as it falls and some seconds later.
local corpses = {
	[4011] = { MINOTAUR, 4012, 6 }, [5969] = { MINOTAUR, 4012, 6 }, -- minotaur
	[4052] = { MINOTAUR, 4053, 6 }, [5982] = { MINOTAUR, 4053, 6 }, -- minotaur archer
	[4047] = { MINOTAUR, 4048, 6 }, [5981] = { MINOTAUR, 4048, 6 }, -- minotaur mage
	[4057] = { MINOTAUR, 4058, 6 }, [5983] = { MINOTAUR, 4058, 6 }, -- minotaur guard and invader
	-- ASSUMED(15.40): those of Oramond as often as the others.
	[21092] = { MINOTAUR, 21093, 6 }, [21091] = { MINOTAUR, 21093, 6 }, -- mooh'tah warrior
	[21096] = { MINOTAUR, 21097, 6 }, [21095] = { MINOTAUR, 21097, 6 }, -- minotaur hunter
	[21100] = { MINOTAUR, 21101, 6 }, [21099] = { MINOTAUR, 21101, 6 }, -- worm priestess
	[21000] = { MINOTAUR, 21002, 6 }, [21001] = { MINOTAUR, 21002, 6 }, -- minotaur amazon
	[21004] = { MINOTAUR, 21006, 6 }, [21005] = { MINOTAUR, 21006, 6 }, -- execowtioner
	[20996] = { MINOTAUR, 20998, 6 }, [20997] = { MINOTAUR, 20998, 6 }, -- moohtant
	[4324] = { LIZARD, 4325, 3.6 }, [6040] = { LIZARD, 4325, 3.6 }, -- lizard sentinel
	[4321] = { LIZARD, 4322, 4.2 }, [4239] = { LIZARD, 4322, 4.2 }, -- lizard templar
	[4327] = { LIZARD, 4328, 7 }, [6041] = { LIZARD, 4328, 7 }, -- lizard snakecharmer
	[10352] = { LIZARD, 10353, 10 }, [10355] = { LIZARD, 10353, 10 }, -- lizard high guard
	[10356] = { LIZARD, 10357, 10 }, [10359] = { LIZARD, 10357, 10 }, -- lizard legionnaire
	[10360] = { LIZARD, 10361, 7.6 }, [10363] = { LIZARD, 10361, 7.6 }, -- lizard dragon priest
	-- ASSUMED(15.40): nobody counted enough of these two.
	[10364] = { LIZARD, 10365, 10 }, [10367] = { LIZARD, 10365, 10 }, -- lizard zaogun
	[10368] = { LIZARD, 10369, 10 }, [10371] = { LIZARD, 10369, 10 }, -- lizard chosen
	[4025] = { GREEN, 4026, 4.3 }, [5973] = { GREEN, 4026, 4.3 }, -- dragon
	[4062] = { RED, 4063, 7.9 }, [5984] = { RED, 4063, 7.9 }, -- dragon lord
	[4112] = { FUR, 4113, 9.4 }, [5999] = { FUR, 4113, 9.4 }, -- behemoth
	[4212] = { HORN, 4213, 5.6 }, [6030] = { HORN, 4213, 5.6 }, -- bonebeast
	-- ASSUMED(15.40): players only tell that a few caimans may be needed.
	[10221] = { STEAK, 10222, 40 }, -- killer caiman
	[22743] = { MEAT, 22744, 48.5 }, [22742] = { MEAT, 22744, 48.5 }, -- clomp
}

------------------------------------------------------------------ sculptures

-- The world has luck with statues while Furb of Fun, one of the wizards of The
-- Colours of Magic, rewards it.
local function has_furbs_luck()
	return world.data("colours-of-magic.winner") == "orange"
		and time() < (tonumber(world.data("colours-of-magic.reward-until")) or 0)
end

-- From 375 blocks, and 81 with Furb.
local MARBLE = 10426
local figurines = {
	{ chance = 244, lucky = 39 },
	{ type = 10427, chance = 93, lucky = 26, text = "This shoddy work was made by %s." },
	{ type = 10428, chance = 36, lucky = 8, text = "This little figurine made by %s has some room for improvement." },
	{ type = 10429, chance = 2, lucky = 8, text = "This little figurine of Tibiasula was masterfully sculpted by %s.", masterpiece = true },
}

local function sculpt_marble(use, block)
	local rows, lucky = {}, has_furbs_luck()
	for index, row in ipairs(figurines) do
		rows[index] = { chance = lucky and row.lucky or row.chance, made = row }
	end
	local made, player, at = items.draw(rows).made, use.player, block:position()
	if not made.type then
		block:remove(1)
		player:say("Your attempt at shaping that marble rock failed miserably.")
		return world.effect(at, "hit area")
	end
	local given, reason = player:give(made.type)
	if not given then
		return player:refuse(reason)
	end
	block:remove(1)
	given[1]:set_fact("description", made.text:format(player:name()))
	world.effect(at, "hit area")
	if made.masterpiece then
		player:achieve("Marblelous")
		player:count_toward("Marble Madness", 5)
	end
end

-- Each step of the ice: what it becomes and how often in a hundred, from 5,270
-- cubes, and 14,056 with Furb.
local ice = {
	[7441] = { into = 7442, chance = 28.3, lucky = 40.2 },
	[7442] = { into = 7444, chance = 21.2, lucky = 26.2 },
	[7444] = { into = 7445, chance = 17.1, lucky = 18.6 },
	[7445] = { into = 7446, chance = 5.6, lucky = 14.5, masterpiece = true },
}

local function sculpt_ice(use, cube, step)
	local at = cube:position()
	if math.random() * 100 >= (has_furbs_luck() and step.lucky or step.chance) then
		cube:remove(1)
		use.player:say("The attempt of sculpting failed miserably.")
	else
		cube:become(step.into)
		if step.masterpiece then
			use.player:achieve("Ice Sculptor")
			use.player:count_toward("Cold as Ice", 10)
		end
	end
	world.effect(at, "hit area")
end

------------------------------------------------------------------ the others

local MELON = 33778
local cuts = { { 33779, chance = 3485 }, { 33780, chance = 195 } } -- a slice or a pear, from 3,680

local function cut_melon(use, melon)
	local at = melon:position()
	if items.trade(use.player, { item = melon, gives = { { items.draw(cuts)[1], 1 } } }) then
		world.effect(at, "hit area")
	end
end

-- Neutral matter, from the lords of the elements, once each.
local MATTER, FRESH_LORD, LORD = 954, 8181, 8182

local function take_rocket(use, rocket)
	local type = rocket:attribute(fireworks.WAS)
	if type then
		items.trade(use.player, { item = rocket, gives = { { type, 1 } } })
	end
end

return function(use)
	local target = tools.item_of(use)
	local type = target and target:type()
	if type == MARBLE then
		sculpt_marble(use, target)
	elseif ice[type] then
		sculpt_ice(use, target, ice[type])
	elseif type == MELON then
		cut_melon(use, target)
	elseif type == fireworks.LIT then
		take_rocket(use, target)
	elseif type == FRESH_LORD or type == LORD then
		if use.player:data("neutral-matter") then
			return false
		elseif use.player:give(MATTER) then
			use.player:set_data("neutral-matter", true)
			use.player:say("You got Neutral matter.")
		end
	else
		return skinning.try(use, corpses, "Skin-Deep", 500)
	end
	return true
end
