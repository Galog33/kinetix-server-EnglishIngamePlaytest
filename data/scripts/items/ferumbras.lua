-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What Ferumbras leaves behind. Each comes back by itself after the time in
-- items.xml, and the player waits as long, whatever other one it takes.
local items = include("items")

local HOUR, DAY = 3600, 86400

local AMULET, TIRED = 22767, 22768
local AMOUNT, NECK = 1000, 2

on.use({
	type = { AMULET, TIRED },
	run = function(use)
		local player = use.player
		if player:worn(NECK) ~= use.item then
			return player:message("You need to equip the amulet to try use it.")
		elseif use.item:type() == TIRED or player:wait_left("ferumbras-amulet") > 0 then
			return player:message("You are tired of the last use of the amulet, you must wait for the recharge.")
		elseif not use.item:become(TIRED) then
			return
		end
		player:start_wait("ferumbras-amulet", HOUR)
		if math.random(2) == 1 then
			player:heal(AMOUNT)
			player:message("Magical sparks whirl around the amulet as you use it and you was healed.")
		else
			player:fill_mana(AMOUNT)
			player:message("Magical sparks whirl around the amulet as you use it and you was restored.")
		end
		world.effect(player:position(), "blue magic")
	end,
})

local KEG, EMPTY = 22769, 22770
local GREAT_MANA_POTION = 238 -- ASSUMED(15.40): told by players (TibiaWiki)

on.use({
	type = { KEG, EMPTY },
	run = function(use)
		local player = use.player
		if use.item:type() == EMPTY or player:wait_left("ferumbras-mana-keg") > 0 then
			return player:message("You are tired of the last use of the mana keg, rest your arms for a moment.")
		elseif not use.item:become(EMPTY) then
			return
		end
		player:start_wait("ferumbras-mana-keg", DAY)
		player:hand(GREAT_MANA_POTION, 10)
		player:message("Magical sparks whirl around the keg as you open the spigot and you fill ten empty vials with mana fluid.")
		world.effect(player:position(), "red magic")
	end,
})
