-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What a Foolish Quest.
local quests = include("tools/quests")

local SPARK, YELLOW_RINGS = 4, 8
local FOOL = "U8_1.WhatAFoolishQuest."
local QUESTLINE = FOOL .. "Questline"

-- Mission 1: only one flower of the temple is good enough.
local KNIFE, FLOWER = 3469, 102
local thickest = world.position(32349, 32361, 7)

quests.want("kitchen_knife", {
	action_id = 4200,
	run = function(use, _, tile)
		if tile.position ~= thickest then
			use.player:say("This flower is too pathetic.", tile.position)
			return
		end
		-- ASSUMED(15.40): that a tool of agents survives it.
		if use.item:type() == KNIFE and not use.item:remove() then
			return false
		end
		use.player:hand(FLOWER)
		use.player:say("The stubborn flower has ruined your knife but at least you got it.", tile.position)
	end,
})

-- Mission 5: the beard of an emperor who sleeps in another time.
local BEARD, SHAVED = 113, FOOL .. "EmperorBeardShave"

quests.want("kitchen_knife", {
	type = 114,
	run = function(use)
		local player = use.player
		if player:quest(SHAVED) >= 1 then
			player:say("God shave the emperor. Some fool already did it.")
			return
		elseif player:quest(QUESTLINE) ~= 11 then
			return false
		end
		player:set_quest(SHAVED, 1)
		player:hand(BEARD)
		player:say("This is probably the most foolish thing you've ever done!")
		world.monster("Dwarf Guard", world.position(32656, 31853, 13))
	end,
})

-- Mission 8: what exploding cigars are made of. The Ice Islands want sulphur
-- from the same holes, of another kind.
local parts = {
	{ "kitchen_knife", 3744, step = 22, gives = 3129, taken = FOOL .. "SpecialLeaves", effect = SPARK },
	{ "spoon", 390, step = 21, gives = 124, taken = FOOL .. "InflammableSulphur", effect = YELLOW_RINGS },
}
for _, part in ipairs(parts) do
	quests.want(part[1], {
		type = part[2],
		run = function(use, _, tile)
			local player = use.player
			if player:quest(QUESTLINE) ~= part.step or player:quest(part.taken) >= 1 then
				return false
			end
			player:set_quest(part.taken, 1)
			player:hand(part.gives)
			world.effect(tile.position, part.effect)
		end,
	})
end

-- Mission 3: the pies do not stand any other trip than the steamboat of
-- Kazordoon.
local STEAMBOAT = { x = 32660, y = 31957, z = 15 }
local SPOILED = 1

on.trip(function(player, _, to)
	local on_steamboat = to.x == STEAMBOAT.x and to.y == STEAMBOAT.y and to.z == STEAMBOAT.z
	if not on_steamboat and player:quest(FOOL .. "PieBoxTimer") > os.time() then
		player:set_quest(FOOL .. "PieBoxTimer", SPOILED)
	end
end)
