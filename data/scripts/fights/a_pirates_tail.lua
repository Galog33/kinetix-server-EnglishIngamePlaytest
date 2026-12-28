-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The bosses of A Pirate's Tail.
local at = world.position

world.boss_room({
	boss = "Ratmiral Blackwhiskers", at = at(33904, 31351, 14),
	lever = at(33892, 31388, 15),
	places = world.between(at(33893, 31388, 15), at(33897, 31388, 15)),
	arrives = at(33904, 31356, 14),
	area = { 33888, 31344, 33920, 31376, 14, 15 }, exit = at(33891, 31197, 7),
	level = 250,
	fell = function(_, players)
		for _, player in ipairs(players) do
			if not player:has_outfit("Rascoohan") then
				player:give_outfit("Rascoohan")
				player:message("Congratulations you received the Rascoohan Outfit.")
			end
		end
	end,
})

world.boss_room({
	boss = "Tentugly's Head", at = at(33722, 31182, 7),
	lever = at(33791, 31391, 6),
	places = world.between(at(33792, 31391, 6), at(33796, 31391, 6)),
	arrives = at(33722, 31186, 7),
	area = { 33705, 31176, 33736, 31190, 6, 7 }, exit = at(33799, 31356, 7),
	level = 250,
	fell = function(_, players)
		for _, player in ipairs(players) do
			player:set_quest("U12_60.APiratesTail.TentuglyKilled", 1) -- Captain Jack Rat sails with them
			player:achieve("Release the Kraken")
			player:give_mount("Krakoloss")
		end
	end,
})
