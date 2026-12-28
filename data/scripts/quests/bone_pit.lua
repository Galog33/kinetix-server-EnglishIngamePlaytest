-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Tibia Tales, Into the Bone Pit: a body to take a sample from.
local quests = include("tools/quests")

local HIT = 10
local BODY, SAMPLED, LASTS = 3133, 4206, 60

quests.want("shovel", {
	action_id = 4205,
	run = function(use, _, tile)
		if use.player:quest("U8_1.TibiaTales.IntoTheBonePit") ~= 1 or tile:item(BODY) then
			return false
		end
		local body = world.create(BODY, 1, tile.position)
		if body then
			body:set_attribute("action_id", SAMPLED)
			after(LASTS * 1000, function()
				if body:exists() then
					body:remove()
				end
			end)
		end
		world.effect(tile.position, HIT)
	end,
})

-- The sample goes into the container for ectoplasm.
local EMPTY_CONTAINER, FULL_OF_FLESH = 4852, 131

quests.use_on(EMPTY_CONTAINER, {
	action_id = SAMPLED,
	run = function(use, body)
		if use.player:quest("U8_1.TibiaTales.IntoTheBonePit") ~= 1 then
			return false
		end
		use.player:set_quest("U8_1.TibiaTales.IntoTheBonePit", 2)
		use.item:become(FULL_OF_FLESH)
		world.effect(use.at, "poff")
		body:remove()
	end,
})
