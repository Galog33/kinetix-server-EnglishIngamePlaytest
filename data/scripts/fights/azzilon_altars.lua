-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The sacrificial altars of Azzilon: ten of what its creatures leave behind call
-- one of the greater inferniarchs.
-- ASSUMED(15.40): the texts, that all ten must be in one pile, and that an altar
-- answers nobody while the one it called is around.
local at = world.position
local ALTAR, OFFERS = 49407, 10

local altars = {
	{ item = 50101, altar = at(33770, 32392, 8), boss = "Malvaroth", place = at(33772, 32394, 8) }, -- bloodstained scythe
	{ item = 50054, altar = at(33824, 32295, 9), boss = "Twisterror", place = at(33825, 32297, 9) }, -- spellreaper staff totem
	{ item = 50055, altar = at(33809, 32295, 10), boss = "Gralvalon", place = at(33811, 32297, 10) }, -- hellhunter eye
}

for _, row in ipairs(altars) do
	local called
	on.use({
		type = row.item,
		run = function(use)
			local target, player = use.target, use.player
			if not target or not target:is_item() or target:type() ~= ALTAR or use.at ~= row.altar then
				return false
			elseif called and called:exists() and called:health() > 0 then
				player:message(row.boss .. " has already been called.")
			elseif use.item:count() < OFFERS or not use.item:remove(OFFERS) then
				player:message(("The altar demands %d offerings of this kind."):format(OFFERS))
			else
				world.effect(row.altar, "fire area")
				called = world.monster(row.boss, row.place)
			end
		end,
	})
end
