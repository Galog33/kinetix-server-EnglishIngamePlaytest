-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Small things that somebody remembers: what they do was told by players
-- (TibiaWiki).
local items = include("items")

------------------------------------------------------------------- the crates

-- One crate an hour, wherever it is. The chances are what players counted in
-- 2540 of them.
local CRATE, CRATES, HOUR = 8745, "usable-crate", 3600
local in_a_crate = {
	{ chance = 249 },
	{ 3031, 80, chance = 276 }, { 3031, 50, chance = 241 }, -- gold coins
	{ 268, 1, chance = 268 }, { 266, 1, chance = 230 }, -- mana and health potion
	{ 8894, 1, chance = 265 }, { 8897, 1, chance = 265 }, -- heavily rusted armor and legs
	{ 3582, 5, chance = 259 }, { 3725, 5, chance = 244 }, -- ham, brown mushrooms
	{ 3097, 1, chance = 243 }, -- dwarven ring
}

on.use({
	type = CRATE,
	run = function(use)
		local player = use.player
		-- ASSUMED(15.40): what is said in each case.
		if player:wait_left(CRATES) > 0 then
			return player:message("There is nothing of interest in this crate.")
		end
		local found = items.draw(in_a_crate)
		player:start_wait(CRATES, HOUR)
		if found[1] then
			player:hand(found[1], found[2])
			player:message("You found something in the crate.")
			player:count_toward("Free Items!", 50)
		else
			player:message("The crate is empty.")
		end
	end,
})

----------------------------------------------------------- the forbidden fruit

local FRUIT, TOME, KEY = 24966, 24971, 24972
local TASTED = "forbidden_fruit"

on.use({
	type = FRUIT,
	run = function(use)
		local player = use.player
		if player:data(TASTED) then
			-- ASSUMED(15.40): the words.
			return player:message("You have already tasted the forbidden fruit.")
		elseif use.item:remove(1) then
			player:set_data(TASTED, true)
			player:message("You have now tasted the forbidden fruit. You wonder if this was a good idea.")
			player:achieve("Forbidden Fruit")
		end
	end,
})

on.use({
	type = KEY,
	run = function(use)
		local player, tome = use.player, use.target
		if not tome or not tome:is_item() or tome:type() ~= TOME then
			return false
		elseif not player:data(TASTED) then
			-- ASSUMED(15.40): the words.
			return player:message("The tome does not open for you.")
		elseif items.trade(player, { items = { use.item, tome }, gives = {} }) then
			player:message("You gained a tremendous amount of knowledge.")
			player:achieve("Forbidden Knowledge")
		end
	end,
})

------------------------------------------------------------------- the hippos

local REED_BALLS, HIPPOS = 31685, { [31361] = true, [31362] = true }

on.use({
	type = REED_BALLS,
	run = function(use)
		local hippo = use.target
		if not hippo or not hippo:is_item() or not HIPPOS[hippo:type()] then
			return false
		elseif use.item:remove(1) then
			world.effect(hippo:position(), "hearts")
			use.player:count_toward("Hippofoddermus", 100)
		end
	end,
})

-------------------------------------------------------------- the fallen trees

-- Eyes look out of the hole every other second. Who stands on it then has seen
-- them.
local HOLES = { 3925, 3978 }

local function eyes_are_there()
	return time() % 2 == 0
end

on.step_in({
	type = HOLES,
	run = function(step)
		if step.creature:is_player() and eyes_are_there() then
			step.creature:achieve("Something's in There")
		end
	end,
})
