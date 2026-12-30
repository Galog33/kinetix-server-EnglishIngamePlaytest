-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The treasure of the fairies: the rooms of three children who lost a tooth,
-- the stones that itch, the big fly agaric and the mosaic it is hidden under.
local treasure, quests = include("quests/fairy_treasure"), include("tools/quests")
local at = world.position

local rooms = {
	{ child = "Quero's daughter", drawers = { at(32388, 32221, 6) }, beds = { at(32391, 32220, 6), at(32391, 32221, 6) } },
	{
		child = "Allen's son", drawers = { at(32987, 32063, 5) },
		beds = { at(32987, 32060, 5), at(32987, 32061, 5), at(32988, 32060, 5), at(32988, 32061, 5) },
	},
	{
		child = "Rowenna's daughter", drawers = { at(32322, 31792, 6), at(32322, 31793, 6) },
		beds = { at(32327, 31794, 6), at(32327, 31795, 6), at(32328, 31794, 6), at(32328, 31795, 6) },
	},
}

local function is_on(player)
	return treasure.get(player, "Teeth") == treasure.ASKED
end

for number, room in ipairs(rooms) do
	on.use({
		position = room.drawers,
		run = function(use)
			local player = use.player
			if not is_on(player) or treasure.has(player, "MilkTeeth", number) then
				return false
			end
			local given, reason = player:give(treasure.MILK_TOOTH, 1)
			if not given then
				return player:refuse(reason)
			end
			treasure.add(player, "MilkTeeth", number)
			player:message("You have found a milk tooth.")
		end,
	})
end

on.use({
	type = treasure.PRESENT,
	run = function(use)
		local player = use.player
		for number, room in ipairs(rooms) do
			for _, bed in ipairs(room.beds) do
				if use.at == bed then
					if not is_on(player) or treasure.has(player, "Presents", number) then
						return player:refuse("You have no reason to do that.")
					end
					use.item:remove(1)
					treasure.add(player, "Presents", number)
					world.effect(bed, "blue magic")
					return player:message(("You are placing the present for %s on the pillow."):format(room.child))
				end
			end
		end
		return false
	end,
})

local STONES = { at(32617, 31863, 7), at(32616, 31864, 7), at(32620, 31864, 7), at(32619, 31865, 7), at(32615, 31866, 7) }

for number, stone in ipairs(STONES) do
	quests.want("rake", {
		position = stone,
		run = function(use)
			local player = use.player
			if treasure.get(player, "Stones") ~= treasure.ASKED or treasure.has(player, "Scratched", number) then
				return false
			end
			treasure.add(player, "Scratched", number)
			world.effect(stone, "stones")
			player:message("You scratch the back of the stone. It seems to sigh with relief.") -- ASSUMED(15.40): the words
		end,
	})
end

on.use({
	position = at(32319, 31701, 7), -- the big fly agaric
	run = function(use)
		local player = use.player
		if treasure.get(player, "Map") > 0 then
			return player:message("There is nothing else between its gills.")
		elseif player:exchange({
			carried = { { treasure.UPPER_LEFT, 1 }, { treasure.BOTTOM_LEFT, 1 }, { treasure.UPPER_RIGHT, 1 } },
			gives = { { treasure.MAP, 1 } },
		}) then
			treasure.set(player, "Map", treasure.ASKED)
			player:message("You discover the fourth map part between the big fly agaric's gills.")
		else
			player:message("You see something between its gills, but it means nothing to you without the other parts.") -- ASSUMED(15.40): the words
		end
	end,
})

on.use({
	type = treasure.MAP,
	run = function(use)
		use.player:message("The old map is artfully drawn. It tells you to search for a stone sun mosaic in the very south of Thais.")
	end,
})

include("quests/findings").add({
	position = at(32364, 32416, 7), -- the middle of the mosaic
	quest = "U11_40.ThreatenedDreams.FairyTreasure.Map", from = treasure.ASKED, to = treasure.DONE,
	gives = { { 25698, 1 }, { 25737, 5 }, { 24390, 5 } }, -- butterfly ring, rainbow quartzes, ancient coins
	found = "You discover something shiny that is hidden beneath the stones.",
	empty = "There is nothing beneath the stones.",
})
