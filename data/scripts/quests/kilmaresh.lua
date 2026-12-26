-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Kilmaresh: a small emerald completes the ankh mosaic in the library of
-- Issavi, where the ivory mask is. The other three masks are still in the
-- older scripts.
local quests = include("tools/quests")

local FAVOR = "U12_20.KilmareshQuest.Sixth."
local STAGE, FOUND, IVORY = FAVOR .. "Favor", FAVOR .. "FourMasks", FAVOR .. "IvoryMask"
-- The favor counts the masks found: from this on, none is missing.
local ALL_FOUND = 5
local THIS_ONE = 4 -- its bit among those found

local SMALL_EMERALD, MOSAIC, IVORY_MASK = 3032, 31269, 31371

quests.want("gem", {
	position = world.position(33879, 31490, 6),
	run = function(use, mosaic)
		local player = use.player
		local stage, found = player:quest(STAGE), player:quest(FOUND)
		if use.item:type() ~= SMALL_EMERALD or not mosaic or mosaic:type() ~= MOSAIC then
			return false
		elseif stage < 1 or stage >= ALL_FOUND or bit.band(found, THIS_ONE) ~= 0 then
			return false
		elseif not use.item:remove(1) then
			return
		end
		player:set_quest(FOUND, found + THIS_ONE)
		player:set_quest(STAGE, stage + 1)
		player:set_quest(IVORY, 1)
		player:hand(IVORY_MASK)
		player:message("You hear a *click*. You can now lift the floor tile and discover a secret compartment. A mask made of ivory lies in it.")
	end,
})
