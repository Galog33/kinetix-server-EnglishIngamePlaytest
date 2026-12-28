-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Vials, cups, buckets and all else that holds a liquid.
local NOTHING, WATER, BLOOD, SLIME, MANA, LIFE = 0, 1, 5, 6, 10, 11
local POOL = 2886
local BATHTUB, FULL_BATHTUB = 26076, 26077

local containers = {
	2524, 2873, 2874, 2875, 2876, 2877, 2879, 2880, 2881, 2882, 2885, 2893, 2901, 2902, 2903, 2904,
	3465, 3477, 3478, 3479, 3480,
}

-- What who drinks it says, "Gulp." if it is not here.
local AAH, MMH, URGH = "Aah...", "Mmmh.", "Urgh!"
local tastes = {
	[2] = AAH, [3] = AAH, [13] = AAH, [16] = AAH, -- wine, beer, rum, mead
	[SLIME] = URGH, [8] = URGH, [18] = URGH, -- slime, urine, ink
	[MANA] = "Aaaah...", [LIFE] = "Aaaah...",
	[12] = MMH, [14] = MMH, [15] = MMH, [19] = MMH, [20] = MMH, -- lemonade, juice, coconut milk, candy, chocolate
}
local alcohol = { [2] = true, [3] = true, [13] = true, [16] = true }
local DRUNK_FOR = 60 -- seconds

-- Poison of slime. Newcomers on Dawnport cannot die of it.
local LEAST, MOST, FIRST, EVERY = 50, 120, 5, 4
local DAWNPORT, SPARED = 2, 10

local function poison(player)
	local least, most = LEAST, MOST
	if player:town() == DAWNPORT then
		most = math.min(MOST, player:health() - SPARED)
		least = math.min(LEAST, most)
		if most < FIRST then
			return
		end
	end
	player:sicken({ ill = "poison", total = { least, most }, first = FIRST, every = EVERY })
end

local function drink(player, item, fluid)
	if not item:become(item:type(), NOTHING) then
		return
	end
	if alcohol[fluid] then
		player:afflict("drunkenness", DRUNK_FOR)
	elseif fluid == SLIME then
		poison(player)
	elseif fluid == MANA then
		player:fill_mana(math.random(50, 150))
		world.effect(player:position(), "blue magic")
	elseif fluid == LIFE then
		player:heal(60)
		world.effect(player:position(), "blue magic")
	end
	player:say(tastes[fluid] or "Gulp.")
end

------------------------------------------------------- where pouring matters

-- Water on the altar of Arito, beside the scimitar, opens the way behind.
local ALTAR, SCIMITAR = world.position(33207, 32537, 6), { at = world.position(33205, 32537, 6), type = 5858 }
local WALL = { at = world.position(33206, 32536, 6), closed = 1085, open = 7181 }

local function open_altar(at)
	local beside = at == ALTAR and world.tile(SCIMITAR.at)
	local wall = beside and beside:item(SCIMITAR.type) and world.tile(WALL.at):item(WALL.closed)
	if wall then
		wall:become(WALL.open)
	end
end

-- Blood on a certain gravestone takes who stands before it into the crypt.
local GRAVE, CRYPT = 2023, world.position(32791, 32332, 10)

local function enter_crypt(player)
	local from = player:position()
	if player:teleport(CRYPT) then
		player:say("Muahahahaha..", nil, true)
		world.effect(from, "blood")
		world.effect(CRYPT, "death area")
	end
end

local function pour_on_grave(player, at)
	local before, anyone = world.tile(at:offset(0, 1)), false
	for _, creature in ipairs(before and before:creatures() or {}) do
		if creature:is_player() then
			enter_crypt(creature)
			anyone = true
		end
	end
	if not anyone then
		enter_crypt(player)
	end
end

------------------------------------------------------------------- pouring

local function spill(item, fluid, at)
	if not item:become(item:type(), NOTHING) then
		return
	end
	local pool = world.create(POOL, fluid, at)
	if pool then
		pool:start_fading()
	end
	if fluid == WATER then
		open_altar(at)
	end
end

local function fill_bathtub(player, item, tub)
	if item:count() == NOTHING then
		return player:refuse("It is empty.")
	elseif item:count() ~= WATER then
		return player:refuse("You need water.")
	end
	world.effect(tub:position(), "water splash")
	tub:become(FULL_BATHTUB)
	item:become(item:type(), NOTHING)
end

on.use({
	type = containers,
	run = function(use)
		-- The vats of the Annual Autumn Vintage are still with their event.
		if use.older() then
			return
		end
		local player, item, target, fluid = use.player, use.item, use.target, use.item:count()
		if not target then
			return false
		elseif not target:is_item() then
			if fluid == NOTHING then
				return player:refuse("It is empty.")
			elseif target == player then
				return drink(player, item, fluid)
			end
			return spill(item, fluid, target:position())
		end
		local type = target:type()
		if type == BATHTUB then
			return fill_bathtub(player, item, target)
		elseif kind(type, "fluid") and (target:count() == NOTHING) ~= (fluid == NOTHING) then
			-- From the full one to the empty one.
			local other = target:count()
			if target:become(type, fluid) then
				item:become(item:type(), other)
			end
			return
		end
		local source = kind(type, "source") or NOTHING
		if source ~= NOTHING then
			item:become(item:type(), source)
		elseif fluid == NOTHING then
			player:refuse("It is empty.")
		elseif fluid == BLOOD and target:action_id() == GRAVE then
			if item:become(item:type(), NOTHING) then
				pour_on_grave(player, target:position())
			end
		else
			spill(item, fluid, target:position())
		end
	end,
})
