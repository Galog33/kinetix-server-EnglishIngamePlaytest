-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Ice Islands.
local tools, quests = include("tools/common"), include("tools/quests")

local ICE_ISLANDS = "U8_0.TheIceIslands."
local QUESTLINE = ICE_ISLANDS .. "Questline"

------------------------------------------------------------- breaking the ice

local POFF, TELEPORT = 3, 11
local CRACK, BROKEN, BROKEN_FOR = 7185, 7186, 5 * 60
local PICKED, MISSION = ICE_ISLANDS .. "PickAmount", ICE_ISLANDS .. "Mission02"
-- Which of the three the player broke, one bit for each.
local WHICH = "quests.ice_islands.cracks"
local chakoyas = { "Chakoya Toolshaper", "Chakoya Tribewarden", "Chakoya Windcaller" }

local cracks = {
	{
		at = world.position(32399, 31051, 7),
		guards = { { 32397, 31048 }, { 32399, 31048 } },
	},
	{
		at = world.position(32394, 31062, 7),
		guards = { { 32388, 31059 }, { 32390, 31062 }, { 32389, 31062 }, { 32387, 31064 } },
	},
	{
		at = world.position(32393, 31072, 7),
		guards = {
			{ 32391, 31071 }, { 32390, 31069 }, { 32389, 31069 },
			{ 32388, 31074 }, { 32386, 31073 }, { 32387, 31072 },
		},
	},
}

for number, crack in ipairs(cracks) do
	local bit_of_it = 2 ^ (number - 1)
	quests.want("pick", {
		position = crack.at,
		run = function(use, _, tile)
			local player, ice = use.player, tile:item(CRACK)
			local which, picked = player:data(WHICH) or 0, player:quest(PICKED)
			if not ice or player:quest(QUESTLINE) ~= 3 or player:quest(MISSION) < 1 then
				return false
			elseif picked >= 3 or bit.band(which, bit_of_it) ~= 0 then
				return false
			end
			if not tools.change_for(BROKEN_FOR, ice, BROKEN) then
				return false
			end
			world.effect(crack.at, POFF)
			picked = picked + 1
			player:set_data(WHICH, bit.bor(which, bit_of_it))
			player:set_quest(PICKED, picked)
			player:set_quest(MISSION, picked + 1)
			if picked == 3 then
				player:set_quest(QUESTLINE, 4)
			end
			for _, guard in ipairs(crack.guards) do
				local at = world.position(guard[1], guard[2], crack.at.z)
				world.monster(chakoyas[math.random(#chakoyas)], at)
				world.effect(at, TELEPORT)
			end
		end,
	})
end

------------------------------------------------------------- curing the dogs

local RED, GREEN, BLUE = 14, 15, 13
-- ASSUMED(15.40): the rest between two ingredients and the time of the day
-- some want, both told by players of the official game.
local READY_AT, REST = "quests.ice_islands.gather_at", 5 * 60
local DAY, NIGHT = 6, 18

local ingredients = {
	{
		tool = "spoon", type = 3920, gives = 7251, taken = "SporesMushroom", effect = RED,
		text = "You retrieve spores from a mushroom.",
	},
	{
		tool = "spoon", type = 390, gives = 7247, taken = "SulphurLava", effect = RED,
		text = "You retrieve a fine sulphur from a lava hole.",
	},
	{
		tool = "kitchen_knife", type = 7261, gives = 7248, taken = "FrostbiteHerb", effect = BLUE,
		text = "You cut a leaf from a frostbite herb.", at_night = true,
	},
	{
		tool = "kitchen_knife", type = 3647, gives = 7245, taken = "FlowerCactus", effect = GREEN,
		text = "You cut a flower from a cactus.", leaves = 3646,
	},
	{
		tool = "kitchen_knife", type = 3753, gives = 7249, taken = "FlowerBush", effect = GREEN,
		text = "You cut a flower from a bush.", leaves = 3750, at_night = false,
	},
}

for _, it in ipairs(ingredients) do
	local taken = ICE_ISLANDS .. it.taken
	quests.want(it.tool, {
		type = it.type,
		run = function(use, target, tile)
			local player = use.player
			if player:quest(QUESTLINE) < 21 or player:quest(taken) >= 1 then
				return false
			end
			local hour = world.clock()
			local is_night = hour < DAY or hour >= NIGHT
			if (it.at_night ~= nil and it.at_night ~= is_night) or (player:data(READY_AT) or 0) > time() then
				player:message("You might try again later.")
				return
			end
			player:hand(it.gives)
			player:set_quest(taken, 1)
			player:set_data(READY_AT, time() + REST)
			if it.leaves then
				tools.change_for(60, target, it.leaves)
			end
			world.effect(tile.position, it.effect)
			player:say(it.text)
		end,
	})
end
