-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The holy shrines: a small gem of the element leads to Feyrist, and any
-- shrine there leads back. The way opens with the Threatened Dreams Quest.
local quests = include("tools/quests")

local TRUSTED = 16 -- by the fae
local MISSION = "U11_40.ThreatenedDreams.Mission01.1"

-- The marks are on the shrines of the map.
local shrines = {
	{ gem = 3029, there = 15001, back = 25000, effect = 44, -- ice
		feyrist = world.position(33430, 32278, 7), home = world.position(32192, 31419, 2) },
	{ gem = 3030, there = 15002, back = 25002, effect = 14, -- fire
		feyrist = world.position(33586, 32263, 7), home = world.position(32911, 32336, 15) },
	{ gem = 3032, there = 15003, back = 24999, effect = 46, -- earth
		feyrist = world.position(33539, 32209, 7), home = world.position(32972, 32227, 7) },
	{ gem = 3033, there = 15004, back = 25001, effect = 12, -- energy
		feyrist = world.position(33527, 32301, 4), home = world.position(33059, 32716, 5) },
}

local function travel(player, to, effect)
	if not player:teleport(to) then
		return false
	end
	world.effect(player:position(), effect)
	return true
end

for _, shrine in ipairs(shrines) do
	quests.want("gem", {
		action_id = shrine.there,
		run = function(use)
			local player, gem = use.player, use.item
			if gem:type() ~= shrine.gem then
				player:refuse("Sorry, not possible.")
			elseif player:quest(MISSION) < TRUSTED then
				-- ASSUMED(15.40): these words, from Canary.
				player:say(("When the time comes, '%s' will be accepted at this shrine."):format(gem:name()))
			elseif travel(player, shrine.feyrist, shrine.effect) then
				gem:remove(1)
			end
		end,
	})

	on.use({
		action_id = shrine.back,
		run = function(use)
			return travel(use.player, shrine.home, shrine.effect)
		end,
	})
end
