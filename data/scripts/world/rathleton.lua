-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Around Rathleton: the slime slide of the magistrate, to the dungeon as the
-- citizens voted for it, and the dive to the seacrest grounds.
local passages, rathleton = include("quests/passages"), include("quests/rathleton")
local at = world.position

-- The dungeon is on the map once for each result, with its own creatures.
local dungeons = {
	["minotaurs"] = at(31254, 32604, 9), ["golems"] = at(31061, 32605, 9), ["wrath of evil"] = at(33459, 31715, 9),
}
-- From TibiaWiki. ASSUMED(15.40): the words for who has too few.
local VOTES = 50

passages.open({
	position = at(33669, 31887, 5), effect = "green rings",
	to = function()
		return dungeons[rathleton.won("dungeon")]
	end,
	may = function(player)
		return rathleton.cast(player) >= VOTES, ("Only those who cast at least %d votes in the magistrate may enter."):format(VOTES)
	end,
	passed = function(player)
		player:say("Slrrp!")
	end,
})

local HEAD, HELMETS = 1, { [5460] = true, [11585] = true, [13995] = true }

on.step_in({
	position = at(33545, 31859, 7),
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		end
		local helmet = player:worn(HEAD)
		if helmet and HELMETS[helmet:type()] then
			player:teleport(at(33552, 31775, 13))
			player:message("You enter the seacrest ground.")
		else
			player:teleport(at(33544, 31861, 7))
			player:message("You must wear an underwater exploration helmet in order to dive.")
		end
	end,
})
