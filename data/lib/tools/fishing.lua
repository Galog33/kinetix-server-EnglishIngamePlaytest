-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Fishing, with a rod or a mechanical one.
--
-- Every place of water has one fish, which comes back some time after it was
-- caught. Which places are empty is kept here and not on the map: most kinds
-- of water have no type of their own for that.
local tools, items = include("tools/common"), include("items")

local COMES_BACK, OPENS_AGAIN = 2200, 15 * 60 -- seconds, of the fish and of a hole in the ice
local ICE_HOLE, FISHED_HOLE = 7236, 7237
local SMALL_POND, EMPTY_POND, RARE_FISH = 13988, 13989, 13992 -- the pond fills up by itself
local RARE_IN_POND = 4 -- times in a hundred

-- Water with fish, and water that only ripples.
local fishy = tools.set(
	4597, 4598, 4599, 4600, 4601, 4602, 4609, 4610, 4611, 4612, 4613, 4614,
	629, 630, 631, 632, 633, 634, SMALL_POND,
	21414 -- Dawnport
)
local empty_water = tools.set(622, EMPTY_POND)

local caught, first, last = {}, 1, 0 -- { key, when }, from the first caught to the last
local gone = {}

local function key_of(at)
	return (at.x * 0x10000 + at.y) * 16 + at.z
end

local function has_fish(at)
	while first <= last and caught[first][2] <= time() do
		gone[caught[first][1]] = nil
		caught[first] = nil
		first = first + 1
	end
	return not gone[key_of(at)]
end

local function empty(at)
	last = last + 1
	caught[last] = { key_of(at), time() + COMES_BACK }
	gone[key_of(at)] = true
end

-- Times in a hundred, up to 50 at a skill of 77.
local function chance_of(player)
	return math.min(math.max(10 + (player:skill("fishing") - 10) * 0.597, 10), 50)
end

local fishing = {}

-- From 3,138 fish caught in the ice. `rod.common` is what it catches the most.
local under_ice = {
	{ chance = 2868 }, { 7159, chance = 164 }, { 3580, chance = 68 }, { 7158, chance = 38 }, -- green perch, northern pike, rainbow trout
}

-- One try. `rod` tells the `bait` and what is `common` for it.
function fishing.try(use, rod)
	local player, water, tile = use.player, tools.item_of(use), tools.ground_of(use)
	local type = water and tile and water:type()
	local on_ice = type == ICE_HOLE
	if empty_water[type] then
		return world.effect(tile.position, "energy loss")
	elseif not on_ice and not fishy[type] then
		return false
	elseif world.tile(player:position()):is_protected() then
		return player:refuse("Sorry, not possible.")
	end
	if not on_ice then
		world.effect(tile.position, "energy loss")
	end
	if not has_fish(tile.position) or not player:carries(rod.bait) then
		return
	end
	player:train("fishing", 1)
	if math.random() * 100 >= chance_of(player) then
		return
	end
	local fish = rod.common
	if on_ice then
		fish = items.draw(under_ice)[1] or fish
	elseif type == SMALL_POND and math.random(100) <= RARE_IN_POND then
		fish = RARE_FISH
	end
	if not player:exchange({ carried = { { rod.bait, 1 } }, gives = { { fish, 1 } } }) then
		return
	end
	if on_ice then
		tools.change_for(OPENS_AGAIN, water, FISHED_HOLE)
		player:count_toward("Exquisite Taste", 250)
	elseif type == SMALL_POND then
		water:become(EMPTY_POND)
		if fish == RARE_FISH then
			player:achieve("Desert Fisher")
		end
	else
		empty(tile.position)
	end
	if fish == rod.common and rod.counts and not on_ice then
		player:count_toward("Here, Fishy Fishy!", 1000)
	end
end

----------------------------------------------------- what else is in the water

-- Remains of water elementals, with what they swallowed.
local REMAINS, SEARCHED, LEVIATHANS_AMULET = 9582, 9583, 9303
local swallowed = {
	{ chance = 8885 }, -- rubbish
	{ 3026, chance = 500 }, { 3029, chance = 301 }, { 3032, chance = 201 }, -- white pearl, sapphire, emerald
	{ 281, chance = 51 }, { 282, chance = 51 }, { 9303, chance = 11 }, -- giant pearls, leviathan's amulet
}

-- Murky water, with more trash than fish. ASSUMED(15.40): how often each comes.
local murky = tools.set(12558, 12559, 12560, 12561, 12562, 12563)
local SWIMMER, SWIMMER_WAIT = 12557, 20 * 3600
local in_murky = {
	{ 3119, chance = 180 }, { 3123, chance = 180 }, { 3264, chance = 180 }, { 3409, chance = 180 }, { 3578, chance = 180 },
	{ 237, chance = 23 }, { 3035, chance = 23 }, { 3026, chance = 10 }, { 281, chance = 5 },
	{ SWIMMER, chance = 39 },
}

-- Who counts what comes out of murky water: `has_left(position)` and
-- `took(position)`.
local keeper

function fishing.murky_waters(given)
	keeper = given
end

-- Whether the rod found something that is no common fish.
function fishing.find(use)
	local water, tile, player = tools.item_of(use), tools.ground_of(use), use.player
	local type = water and tile and water:type()
	if type == REMAINS then
		if water:is_reserved_from(player) then
			player:refuse("You are not the owner.")
		elseif water:become(SEARCHED) then
			world.effect(tile.position, "water splash")
			local found = items.draw(swallowed)[1]
			if found then
				player:hand(found)
				if found == LEVIATHANS_AMULET then
					player:collect_toward("Lucky Devil", "leviathan's amulet", 2)
				end
			else
				player:say("There was just rubbish in it.")
			end
		end
		return true
	elseif not murky[type] then
		return false
	end
	world.effect(tile.position, "water splash")
	if keeper and not keeper.has_left(tile.position) then
		return true
	end
	local found = items.draw(in_murky)[1]
	if found == SWIMMER then
		if player:wait_left("shimmer-swimmer") > 0 then
			player:message("The shimmer swimmer shows itself only once a day, where the water is murkiest.")
			return true
		end
		player:start_wait("shimmer-swimmer", SWIMMER_WAIT)
		player:count_toward("Biodegradable", 50)
	end
	if player:hand(found) and keeper and found then
		keeper.took(tile.position)
	end
	return true
end

return fishing
