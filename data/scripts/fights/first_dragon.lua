-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The First Dragon: the lever scatters the team over the five rooms of the
-- fallen challengers, on the way to the Spirit of Fertility.
local at = world.position

local function with_dragons()
	local monsters = {
		{ "Fallen Challenger", at = {
			at(33592, 31013, 14), at(33583, 31022, 14), at(33574, 31013, 14), at(33574, 31031, 14),
			at(33592, 31031, 14),
		} },
	}
	for _ = 1, 5 do
		table.insert(monsters, { "Unbeatable Dragon", at = at(math.random(33610, 33622), math.random(31016, 31030), 14) })
	end
	return monsters
end

world.boss_room({
	boss = "Spirit of Fertility", at = at(33625, 31021, 14),
	lever = at(33583, 30992, 14),
	places = world.between(at(33582, 30993, 14), at(33584, 30997, 14)),
	scatters = true,
	arrives = {
		at(33592, 31017, 14), at(33574, 31017, 14), at(33592, 31035, 14), at(33574, 31035, 14), at(33583, 31026, 14),
	},
	area = { 33566, 31006, 33626, 31036, 14 }, exit = at(33597, 30994, 14),
	monsters = with_dragons,
	began = function(_, _, team)
		for _, player in ipairs(team) do
			player:set_quest("U11_02.TheFirstDragon.SomewhatBeatable", 0)
		end
	end,
})
