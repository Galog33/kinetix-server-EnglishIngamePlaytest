-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What Jack thinks of the furniture that others put into his house: the
-- soul-searching part of Jack to the Future.
local jack = {}

local STEP, QUESTLINE = 3, "U8_7.JackFutureQuest.QuestLine"
local home = world.region({ areas = { { 33273, 31754, 33278, 31759, 7 } } })

-- By the kit: what it turns into, what the player reads and what Jack says.
local furniture = {
	[2775] = {
		into = 2374, quest = "Furniture01", found = "The red cushioned chair looks quite comfy in that corner.",
		says = "Jack: Yeah uhm... impressive chair. Now would you please remove it? Thanks.",
	},
	[2797] = {
		into = 2979, quest = "Furniture02", found = "A globe like this should be in every household.",
		says = "Jack: What the... what do I need a 'globe' for? Take this away.",
	},
	[2799] = {
		into = 3485, quest = "Furniture03",
		found = "The telescope just looks like it was the one thing missing from this room.",
		says = "Jack: Nice, a... what is this actually?",
	},
	[2800] = {
		into = 2998, quest = "Furniture04",
		found = "What a cute horse - and just the right thing to place into this cute room.",
		says = "Jack: A rocking horse? What's wrong with you.",
	},
	[2805] = {
		into = 2904, quest = "Furniture05", found = "There seems to be no better place for this amphora than right here.",
		says = "Jack: Trying to get rid of your junk in my house? Do I look like I need such a... 'vase'?",
	},
}

-- Puts up what a kit holds, once each. False if the quest does not want it.
function jack.furnish(player, kit)
	local given, at = furniture[kit:type()], player:position()
	if not given or not home:contains(at) or player:quest(QUESTLINE) ~= STEP then
		return false
	end
	local quest = "U8_7.JackFutureQuest." .. given.quest
	if player:quest(quest) >= 1 or not kit:remove(1) then
		return false
	end
	player:set_quest(quest, 1)
	world.create(given.into, 1, at)
	player:say(given.says)
	player:message(given.found)
	return true
end

return jack
