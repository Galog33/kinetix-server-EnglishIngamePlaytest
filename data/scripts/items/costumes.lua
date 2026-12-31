-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What makes a player look like a monster for a while.
local items = include("items")

local MINUTE, HOUR = 60, 3600

-- Costume bags. ASSUMED(15.40): creatures and time are from players (TibiaWiki).
local costumes = {
	[653] = { "orc warrior", "pirate cutthroat", "dworc voodoomaster", "dwarf guard", "minotaur mage" },
	[654] = { "quara hydromancer", "diabolic imp", "banshee", "frost giant", "lich" },
	[655] = { "serpent spawn", "demon", "juggernaut", "behemoth", "ashmunrah" },
	[24949] = { "old beholder", "old bug", "old wolf", "old giant spider" },
}

on.use({
	type = items.types(costumes),
	run = function(use)
		local player, creatures = use.player, costumes[use.item:type()]
		if not player:disguise(creatures[math.random(#creatures)], 5 * HOUR) then
			return player:refuse("Sorry, not possible.")
		end
		use.item:remove(1)
		player:count_toward("Masquerader", 100)
		world.effect(player:position(), "red magic")
	end,
})

-- Scroll of ascension; items.xml says when the read one can be used again. The
-- player waits as long, whatever scroll it takes. ASSUMED(15.40): how rare
-- Ferumbras is; a player got it once in 340 (TibiaQA).
local SCROLL, READ = 22771, 22772

on.use({
	type = SCROLL,
	run = function(use)
		local player = use.player
		if player:wait_left("scroll-of-ascension") > 0 then
			return player:refuse("You need to wait before using it again.")
		elseif player:swims() then
			return player:say("The scroll could get wet, step out of the water first.")
		elseif not player:disguise(math.random(100) > 1 and "Demon" or "Ferumbras", 5 * MINUTE) then
			return player:refuse("Sorry, not possible.")
		end
		use.item:become(READ)
		player:start_wait("scroll-of-ascension", HOUR)
		player:say("Magical sparks whirl around the scroll as you read it and then your appearance is changing.")
		world.effect(player:position(), "burning")
	end,
})
