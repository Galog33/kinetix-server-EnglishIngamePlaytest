-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Flour, dough and what an oven makes of them.
local items = include("items")

local HOLY_WATER, EMPTY_VIAL, TRAY = 133, 2874, 3464
local WATER, MILK = 1, 9 -- fluids
local FLOUR, DOUGH, HOLY_DOUGH, CAKE_DOUGH = 3603, 3604, 8195, 6276
local CHOCOLATE_DOUGH, GARLIC_DOUGH, GARLIC_TRAY, COOKIE_TRAY = 8018, 8196, 8198, 8020
local WHEAT, SUGAR_CANE, SUGAR_OAT, REED, GROUND_REED = 3605, 5466, 12802, 30975, 31686
local REED_DOUGH, REED_TRAY, REED_BALLS = 31914, 31913, 31685

-- One thing used on another: both are used up.
local mixed = {
	[CAKE_DOUGH] = { [6574] = CHOCOLATE_DOUGH, [TRAY] = COOKIE_TRAY }, -- bar of chocolate
	[HOLY_DOUGH] = { [8197] = GARLIC_DOUGH }, -- bulb of garlic
	[GARLIC_DOUGH] = { [TRAY] = GARLIC_TRAY },
	[REED_DOUGH] = { [TRAY] = REED_TRAY },
	[GROUND_REED] = { [TRAY] = REED_TRAY },
	[SUGAR_CANE] = { [WHEAT] = SUGAR_OAT },
	[WHEAT] = { [SUGAR_CANE] = SUGAR_OAT },
}

local ovens = { [2535] = true, [2537] = true, [2539] = true, [2541] = true }
local baked = {
	[DOUGH] = { { 3600, 1 } }, -- bread
	[HOLY_DOUGH] = { { 3600, 1 } },
	[CAKE_DOUGH] = { { 6277, 1 }, counts = { "The Cake's the Truth", 30 } },
	[CHOCOLATE_DOUGH] = {
		{ 8019, 1 }, counts = { "Sweet Tooth", 10 }, collects = { "Piece of Cake", "chocolate cake", 2 },
	},
	[GARLIC_DOUGH] = { { 8194, 1 } }, -- garlic bread
	[GARLIC_TRAY] = { { 8199, 12 }, { TRAY, 1 } }, -- garlic cookies
	[COOKIE_TRAY] = { { 3598, 12 }, { TRAY, 1 }, counts = { "Cookie Monster", 20 } },
	-- ASSUMED(15.40): how many of them come of one.
	[REED_TRAY] = { { REED_BALLS, 12 }, { TRAY, 1 } },
	[REED_DOUGH] = { { REED_BALLS, 12 } },
	[GROUND_REED] = { { REED_BALLS, 12 } },
}

local millstones = { [1943] = true, [1944] = true, [1945] = true, [1946] = true }
local ground = { [WHEAT] = FLOUR, [REED] = GROUND_REED }

-- Cane in the machine: rum pours out of it for a while, and any container is
-- filled there. How long is with the machine, in items.xml.
local stills = { [5468] = 5512, [5469] = 5513 }

local function distill(use, machine)
	if use.item:remove(1) then
		machine:become(stills[machine:type()])
		use.player:count_toward("Homebrewed", 50)
	end
end

local function trade(use, paid, gives)
	return items.trade(use.player, { items = paid, gives = gives })
end

-- Flour with water or milk, of anything that holds it.
local function knead(use, target)
	local type, fluid, dough = target:type(), target:count(), nil
	if type == HOLY_WATER then
		dough = HOLY_DOUGH
	elseif kind(type, "fluid") then
		dough = (fluid == WATER and DOUGH) or (fluid == MILK and CAKE_DOUGH)
	end
	if use.item:type() == GROUND_REED then
		dough = kind(type, "fluid") and fluid == WATER and REED_DOUGH or nil
	elseif use.item:type() ~= FLOUR then
		return false
	end
	if not dough then
		return false
	end
	if trade(use, { use.item }, { { dough, 1 } }) then
		target:become(type == HOLY_WATER and EMPTY_VIAL or type, 0)
	end
	return true
end

on.use({
	type = {
		FLOUR, DOUGH, HOLY_DOUGH, CAKE_DOUGH, CHOCOLATE_DOUGH, GARLIC_DOUGH, GARLIC_TRAY, COOKIE_TRAY,
		WHEAT, SUGAR_CANE, REED, GROUND_REED, REED_DOUGH, REED_TRAY,
	},
	run = function(use)
		local target, type = use.target, use.item:type()
		if not target or not target:is_item() then
			return false
		end
		local with = target:type()
		if mixed[type] and mixed[type][with] then
			trade(use, { use.item, target }, { { mixed[type][with], 1 } })
		elseif type == SUGAR_CANE and stills[with] then
			distill(use, target)
		elseif ovens[with] and baked[type] then
			local result = baked[type]
			if trade(use, { use.item }, result) then
				if result.counts then
					use.player:count_toward(result.counts[1], result.counts[2])
				end
				if result.collects then
					use.player:collect_toward(result.collects[1], result.collects[2], result.collects[3])
				end
			end
		elseif millstones[with] and ground[type] then
			trade(use, { use.item }, { { ground[type], 1 } })
		else
			return knead(use, target)
		end
	end,
})

-- The candle of a cake is blown out, and a wish is made.
local LIT_CAKE, BLOWN_CAKE = 6279, 6278
on.use({
	type = LIT_CAKE,
	run = function(use)
		if use.item:become(BLOWN_CAKE) then
			use.player:count_toward("Make a Wish", 5)
		end
	end,
})
