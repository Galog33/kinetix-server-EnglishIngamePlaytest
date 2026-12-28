-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Koshei the Deathless: the coffin the statues open, and the amulet that ends
-- him.
local places = include("quests/places")
local tools = include("tools/common")
local at = world.position

-- Which way each statue looks.
local statues = {
	{ 2062, at(33276, 32444, 8) },
	{ 2062, at(33278, 32450, 8) },
	{ 2062, at(33284, 32450, 8) },
	{ 2063, at(33281, 32442, 8) },
	{ 2063, at(33286, 32444, 8) },
}
local CLOSED, OPEN, OPEN_FOR, coffin = 162, 167, 2 * 60, at(33273, 32458, 8)

on.use({
	position = at(33281, 32447, 8),
	run = function(use)
		local box = places.find(CLOSED, coffin)
		for _, statue in ipairs(statues) do
			box = box and places.find(statue[1], statue[2]) and box
		end
		if box and tools.change_for(OPEN_FOR, box, OPEN) then
			use.player:say("CLICK", coffin)
		else
			use.player:say("Nothing happens", use.item:position())
		end
	end,
})

local AMULET, REMAINS, DOOR = 7532, 7538, "U8_1.KosheiTheDeathless.RewardDoor"

on.use({
	type = AMULET,
	run = function(use)
		local player, target = use.player, use.target
		if not target or not target:is_item() or target:type() ~= REMAINS or player:quest(DOOR) == 1 then
			return false
		end
		if use.item:remove(1) then
			player:set_quest(DOOR, 1)
			world.effect(use.at, "red magic")
			player:say(
				"At last.. I have it back, my precious amulet. I am glad you didn't use it! "
					.. "I allow you to ...ahh... enter door ...ahh",
				use.at
			)
		end
	end,
})
