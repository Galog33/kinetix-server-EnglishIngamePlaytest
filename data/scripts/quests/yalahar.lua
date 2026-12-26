-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- In Service of Yalahar, mission 1: four spots of the sewers. Each has its own
-- surprise.
local quests = include("tools/quests")

local TELEPORT, ENERGY, SHOCK = 11, 12, 49
local YALAHAR = "U8_4.InServiceOfYalahar."
local MISSION = YALAHAR .. "Mission01"

local function around(player, run)
	local center = player:position()
	for x = -1, 1 do
		for y = -1, 1 do
			run(center:offset(x, y))
		end
	end
end

local spots = {
	function(player)
		world.effect(player:position(), ENERGY)
		around(player, function(at)
			world.effect(at, SHOCK)
		end)
		player:disguise("Skeleton", 3)
	end,
	function(player)
		around(player, function(at)
			if math.random(2) == 2 and world.monster("Rat", at) then
				world.effect(at, TELEPORT)
			end
		end)
	end,
	function(player)
		player:say("You have used the crowbar on a grate.")
	end,
	function(player)
		player:disguise("Bog Raider", 5)
		player:say("You have used the crowbar on a knot.")
	end,
}

for number, surprise in ipairs(spots) do
	local done = YALAHAR .. "SewerPipe0" .. number
	quests.want("crowbar", {
		unique_id = 3070 + number,
		run = function(use)
			local player = use.player
			-- From 1, when Palimuth asks for it, to 5.
			local mission = player:quest(MISSION)
			if mission < 1 or mission > 4 or player:quest(done) >= 1 then
				return false
			end
			player:set_quest(done, 1)
			player:set_quest(MISSION, mission + 1)
			surprise(player)
		end,
	})
end
