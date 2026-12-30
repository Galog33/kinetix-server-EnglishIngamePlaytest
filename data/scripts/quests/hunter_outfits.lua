-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Hunter Outfits: who learned the four verses of a hymn plays it on a
-- piano of the elves.
local HYMN = "U7_8.HunterOutfits.HunterMusicSheet0"
local verses = { [6087] = 1, [6088] = 2, [6089] = 3, [6090] = 4 }
local ordinals = { "first", "second", "third", "fourth" }

on.use({
	type = { 6087, 6088, 6089, 6090 },
	run = function(use)
		local player, verse = use.player, verses[use.item:type()]
		if player:quest(HYMN .. verse) == 1 then
			player:message(("You already know the %s verse of the hymn."):format(ordinals[verse]), "look")
		elseif use.item:remove(1) then
			player:set_quest(HYMN .. verse, 1)
			player:message(("You have learned the %s part of a hymn."):format(ordinals[verse]), "look")
			world.effect(player:position(), "red magic")
			player:collect_toward("Chorister", ordinals[verse], #ordinals)
		end
	end,
})

local piano = world.position(32406, 32794, 9)

on.use({
	position = piano,
	run = function(use)
		for verse in ipairs(ordinals) do
			if use.player:quest(HYMN .. verse) ~= 1 then
				use.player:message("You have not learned all the verses of the hymn")
				world.effect(piano, "poff")
				return
			end
		end
		use.player:teleport(world.position(32402, 32794, 9))
		world.effect(use.player:position(), "teleport")
		world.effect(piano, "yellow sound")
	end,
})
