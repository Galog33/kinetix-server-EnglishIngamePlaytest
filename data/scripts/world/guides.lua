-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What the guides tell of the world changes that have no script of their own to
-- tell it.
-- ASSUMED(15.40): the words, but for those of the deeplings and of the mines,
-- which players wrote down.
-- Not done: the fire of Shadowthorn, the flood of the mines, the coal of the
-- steamship and the horses on the loose. The guides tell how the world is without
-- them.
local changes = include("world_changes")
local deeplings = include("quests/deeplings")

local SEAS = {
	"The creatures of the deep are currently hiding in the black waters beneath. If their god-king can be pleased with the treasures of the deep, a pathway may open to further venture into their area.",
	"God-king Qjell seems to be pleased, the floodgates to the Drowned Library have opened. However, a passage to reach the outer rim of the caves still has to be created.",
	"The inner arcanum of the deep has been breached. Now nothing can stop the assault on Qjell's dark guardians.",
}

changes.tell("Deepling", function()
	return SEAS[deeplings.stage()]
end)

changes.tell("Mage Tower", function()
	if #world.creatures_named("Energized Raging Mage") + #world.creatures_named("Raging Mage") > 0 then
		return "A raging mage has opened a portal to another dimension on top of his tower in the Zao Steppe."
	end
	return "The mage tower in the Zao Steppe is deserted for now. The raging mage may return at any time."
end)

changes.tell("Master's Voice", "The servants in the ruined tower south of Stonehome need help. Slime fungus has spread all over their dungeon.")
changes.tell("Thornfire", "Shadowthorn is at peace. The firestarters are held in their prisons.")
changes.tell("Awash", "The water in the mine tunnels under Kazordoon is drained and enough deeplings have been killed today to ensure it remains that way.")
changes.tell("Steamship", "The steamship from Thais to Kazordoon is currently running.")
changes.tell("Horses", "The horses of the horse station are in their stable. You can rent one there.")
