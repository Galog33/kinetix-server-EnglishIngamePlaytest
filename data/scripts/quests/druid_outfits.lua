-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Druid Outfits: the water of the hydra cave, and the griffinclaw that
-- blooms only now and then.
local places, quests = include("quests/places"), include("tools/quests")
local at = world.position

local SAMPLED = "U7_8.DruidOutfits.CeironsWaterskin"
local WATERSKIN, FILLED, pool = 5938, 5939, at(33024, 32672, 6)

on.use({
	type = WATERSKIN,
	run = function(use)
		local player = use.player
		if use.at ~= pool or player:quest(SAMPLED) == 1 or not use.item:become(FILLED) then
			return false
		end
		player:set_quest(SAMPLED, 1)
		world.effect(pool, "energy loss")
		player:say("You have successfully collected a special water sample from the hydra cave.")
	end,
})

local BLOOMING, CLOSED, flower = 5658, 5687, at(32024, 32830, 4)
local HOUR = 60 * 60 * 1000
-- ASSUMED(15.40): how often it blooms and for how long.
local ONE_IN, LEAST, MOST = 7, 2, 6

local function grow()
	if math.random(ONE_IN) ~= 1 then
		after(HOUR, grow)
		return
	end
	if places.change(CLOSED, BLOOMING, flower) then
		world.effect(flower, "red magic")
	end
	after(math.random(LEAST, MOST) * HOUR, function()
		places.change(BLOOMING, CLOSED, flower)
		after(HOUR, grow)
	end)
end

on.startup(function()
	-- The map has it in bloom.
	places.change(BLOOMING, CLOSED, flower)
	grow()
end)

local TAKEN, SAMPLE = "U7_8.DruidOutfits.GriffinclawFlower", 5937

quests.want("botanist's container", {
	position = flower,
	run = function(use, plant)
		local player = use.player
		if not plant or plant:type() ~= BLOOMING or player:quest(TAKEN) == 1 or not use.item:become(SAMPLE) then
			return false
		end
		player:set_quest(TAKEN, 1)
		plant:become(CLOSED)
		world.effect(flower, "red magic")
		player:say("You successfully took a sample of the rare griffinclaw flower.")
	end,
})
