-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Wrath of the Emperor: where a player is in it and what the scripts of the
-- map share with those who talk about it.
--
-- `Questline` goes from 1, as Zalamon asks for wood and nails, to 34, as Izsh
-- counts what is left of the reward. The missions are for the quest log and
-- for doors, and `TeleportAccess` has one value for each portal a player may use.
local emperor = include("quests/storyline").new("U8_6.WrathOfTheEmperor.")
local at = world.position

emperor.CRATE, emperor.PLANT_POISON, emperor.TAIL = 11328, 11364, 11367
emperor.SCEPTRE, emperor.REPLICA = 11371, 11362
emperor.PARTS = { 11368, 11369, 11370 }

-- What `TeleportAccess` tells: the portal takes the player, and of the one to
-- Zizzle, that it asks for a scale of corruption each time.
emperor.FREE, emperor.FOR_A_SCALE = 1, 3

local HERE = 19

function emperor.mark_the_tunnel(player)
	player:mark_map(at(33356, 31180, 7), HERE, "tunnel to hideout")
	player:mark_map(at(33173, 31076, 7), HERE, "the rebel hideout")
end

-- Seen by the guards of the Lion's Den.
function emperor.caught(player)
	player:end_disguise()
	player:take(emperor.CRATE, 1)
	emperor.set(player, { GuardcaughtYou = 1 })
	player:teleport(at(33361, 31206, 8))
	player:say(
		"The guards have spotted you. You were forcibly dragged into a small cell. It looks like you need to build another disguise."
	)
end

-- What Zumtah does for who found the way out of his head.
local LANCER_BEETLE = 348

function emperor.sets_free(player)
	emperor.set(player, { ZumtahStatus = 1, PrisonReleaseStatus = 1 })
	player:disguise_as(LANCER_BEETLE)
end

return emperor
