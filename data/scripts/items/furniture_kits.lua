-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Kits that turn into furniture inside a house.
local items = include("items")
local jack = include("quests/jack")

local SNOWMAN = 10207

-- These become a decoration kit, which the owner of a house unwraps there.
local furniture = {
	[2775] = 2374, [2776] = 2378, [2777] = 2360, [2778] = 2382, [2779] = 2366, -- chairs
	[2780] = 2418, [2781] = 2422, [2782] = 2319, [2783] = 2316, [2784] = 2315,
	[2785] = 2314, [2786] = 2347, [2787] = 2348, [2788] = 2350, [2789] = 2433, -- tables
	[2790] = 2441, [2791] = 2449, [2792] = 2524, [2793] = 2523, [2794] = 2483,
	[2795] = 2465, [2796] = 2976, [2797] = 2979, [2798] = 2934, [2799] = 3485,
	[2800] = 2998, [2801] = 2445, [2802] = 2025, [2803] = 2029, [2804] = 2030,
	[2805] = 2904, [2806] = 3513, [2807] = 2959, [2808] = 2963, [2809] = 2426,
	[2810] = 2352, [2811] = 2982, [2812] = 2986,
	[5086] = 5046, [5087] = 5055, [5088] = 5056, [6114] = 6111, [6115] = 6109,
	[6371] = 6355, [6372] = 6370, [7864] = 7860, [9061] = 9062, [10207] = 10208,
	[10209] = 10210, [10216] = 10212, [10288] = 10286, [14741] = 14687, [14756] = 14755,
	[17974] = 18015, [17975] = 18017, [17977] = 18019,
}
-- These are put up at once.
local decorations = {
	[37562] = 37547, [37563] = 37548, [37564] = 37549, [37565] = 37550, [37566] = 37551, -- presents
	[37567] = 37552, [37568] = 37553, [37569] = 37554, [37570] = 37555, [37571] = 37556,
	[37717] = 37557, -- dragon pinata
	[39695] = 39694, -- lucky dragon
}

local function house_below(player, item)
	local tile = items.tile_below(item)
	if not tile then
		player:refuse("Put the construction kit on the floor first.")
	elseif not tile:is_house() then
		player:refuse("You may construct this only inside a house.")
	else
		return tile
	end
end

on.use({
	type = items.types(furniture),
	run = function(use)
		if jack.furnish(use.player, use.item) then
			return
		end
		local tile, kind = house_below(use.player, use.item), use.item:type()
		if tile and use.item:pack(furniture[kind]) then
			world.effect(tile.position, "poff")
			-- ASSUMED(15.40): players tell that buying them counts, not this.
			use.player:count_toward("Interior Decorator", 1000)
			if kind == SNOWMAN then
				use.player:count_toward("The Snowman", 100)
			end
		end
	end,
})

on.use({
	type = items.types(decorations),
	run = function(use)
		local tile, into = house_below(use.player, use.item), decorations[use.item:type()]
		if tile and use.item:remove(1) then
			world.create(into, 1, tile.position)
			world.effect(tile.position, "poff")
		end
	end,
})
