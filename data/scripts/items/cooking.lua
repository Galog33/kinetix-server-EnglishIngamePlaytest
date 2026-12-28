-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Flour, dough and what an oven makes of them.
local items = include("items")

local HOLY_WATER, EMPTY_VIAL, TRAY = 133, 2874, 3464
local WATER, MILK = 1, 9 -- fluids
local FLOUR, DOUGH, HOLY_DOUGH, CAKE_DOUGH = 3603, 3604, 8195, 6276
local CHOCOLATE_DOUGH, GARLIC_DOUGH, GARLIC_TRAY, COOKIE_TRAY = 8018, 8196, 8198, 8020
local WHEAT, SUGAR_CANE, SUGAR_OAT, REED, GROUND_REED = 3605, 5466, 12802, 30975, 31686

-- One thing used on another: both are used up.
local mixed = {
	[CAKE_DOUGH] = { [6574] = CHOCOLATE_DOUGH, [TRAY] = COOKIE_TRAY }, -- bar of chocolate
	[HOLY_DOUGH] = { [8197] = GARLIC_DOUGH }, -- bulb of garlic
	[GARLIC_DOUGH] = { [TRAY] = GARLIC_TRAY },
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
}

local millstones = { [1943] = true, [1944] = true, [1945] = true, [1946] = true }
local ground = { [WHEAT] = FLOUR, [REED] = GROUND_REED }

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
	if use.item:type() ~= FLOUR or not dough then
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
		WHEAT, SUGAR_CANE, REED,
	},
	run = function(use)
		local target, type = use.target, use.item:type()
		if not target or not target:is_item() then
			return false
		end
		local with = target:type()
		if mixed[type] and mixed[type][with] then
			trade(use, { use.item, target }, { { mixed[type][with], 1 } })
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
