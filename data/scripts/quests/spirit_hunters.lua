-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Spirit Hunters: three graves are measured with one device, and the ghosts,
-- nightstalkers and souleaters go into the cage of the other.
local HUNT = "U8_7.SpiritHunters."
local MISSION, GRAVES, FIRST_GHOST = HUNT .. "Mission01", HUNT .. "TombUse", HUNT .. "CharmUse"

local MEASURER, CAGE, GRAVESTONE = 4049, 4050, 1979
local MEASURING, ENOUGH_GRAVES = 1, 3

on.use({
	type = MEASURER,
	run = function(use)
		local player, grave = use.player, use.target
		if not grave or not grave:is_item() or grave:type() ~= GRAVESTONE or player:quest(MISSION) ~= MEASURING then
			return false
		end
		local measured = player:quest(GRAVES)
		if measured >= ENOUGH_GRAVES then
			player:say("You have used items in gravestone.")
			return
		end
		player:set_quest(GRAVES, measured + 1)
		player:say("An incredibly slimy substance oozes out of every crack in the old gravestone. It seems to attack you.")
		world.monster("Squidgy Slime", player:position():offset(1, 0))
	end,
})

-- By the corpse, fresh and as it lies. ASSUMED(15.40): what remains of them.
local spirits = {
	[5993] = { name = "ghost", caught = HUNT .. "GhostUse" },
	[11675] = { name = "souleater", caught = HUNT .. "SouleaterUse" },
	[11676] = { name = "souleater", caught = HUNT .. "SouleaterUse" },
	[9001] = { name = "nightstalker", caught = HUNT .. "NightstalkerUse" },
	[9002] = { name = "nightstalker", caught = HUNT .. "NightstalkerUse" },
}

on.use({
	type = CAGE,
	run = function(use)
		local player, corpse = use.player, use.target
		local spirit = corpse and corpse:is_item() and spirits[corpse:type()]
		if not spirit then
			return false
		end
		local rotten = kind(corpse:type(), "decays_into")
		-- One corpse holds one spirit.
		if not rotten or not corpse:become(rotten) then
			return false
		end
		if spirit.name == "ghost" and player:quest(FIRST_GHOST) < 1 then
			player:set_quest(FIRST_GHOST, 1)
		else
			player:set_quest(spirit.caught, player:quest(spirit.caught) + 1)
		end
		world.effect(use.at, "green magic")
		player:say(("As you open the device a bright light pours out of its interior and drags all remaining energy of the %s into it."):format(spirit.name))
	end,
})
