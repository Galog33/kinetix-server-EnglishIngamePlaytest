-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Secret Library.
local quests = include("tools/quests")

local POFF, TELEPORT = 3, 11

-- Crystals of the Museum of Tibian Arts.
local CRYSTAL = 15846
local energy_balls = { 27867, 27868, 27869 }
-- ASSUMED(15.40): two minutes, from Canary. Players tell of "a few".
local READY_AT, REST = "quests.secret_library.crystal_at", 2 * 60

quests.want("pick", {
	type = CRYSTAL,
	run = function(use)
		local player = use.player
		if (player:data(READY_AT) or 0) > time() then
			player:say("Digging crystal is exhausting. You're still weary from your last prospect.")
			return
		end
		local ball = energy_balls[math.random(#energy_balls)]
		player:set_data(READY_AT, time() + REST)
		player:hand(ball)
		player:say(("You have found a %s."):format(kind(ball, "name")))
	end,
})

-- The monument on the Isle of the Kings opens to who has the permission.
quests.want("scythe", {
	position = world.position(32177, 31925, 7),
	run = function(use, _, tile)
		if use.player:quest("U11_80.TheSecretLibrary.LibraryPermission") ~= 7 then
			world.effect(tile.position, POFF)
			return
		end
		local library = world.position(32515, 32535, 12)
		if use.player:teleport(library) then
			world.effect(library, TELEPORT)
		end
	end,
})
