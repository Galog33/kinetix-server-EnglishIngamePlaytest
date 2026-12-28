-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Rookie Guard: the tiles that show the way. The marks are on the map, the
-- options of a row in `lib/quests/rookie_guard.lua`, and what is done along
-- the way in `scripts/quests/rookie_guard.lua`.
local guard = include("quests/rookie_guard")

local function guide(mark, rows)
	guard.guide({ action_id = mark }, rows)
end

local function without(name)
	return function(player) return guard.get(player, name) < 1 end
end

local function with(name)
	return function(player) return guard.get(player, name) >= 1 end
end

local ACADEMY = { 32097, 32197, 7 }
local NORTH_PATH, NORTH_ROAD = { 32090, 32147, 7 }, { 32091, 32166, 7 }

------------------------------------------------------- shared by the missions

guide(50312, { -- north exit of the village
	{ mission = 2, from = 1, to = 4, text = "This road is the main access of the village. You might want to finish your business here first." },
	{ mission = 3, from = 1, text = "This road is the main access of the village. You might want to finish your business here first." },
})
guide(50319, { -- north bridge
	{ mission = 4, from = 2, text = "Follow the path to the east to find Hyacinth's little house.", arrow = { 32096, 32169, 7 } },
	{ mission = 6, from = 2, text = "Follow the path east, and when it splits, head north-east to find the wolf forest.", arrow = { 32094, 32169, 7 } },
	{ mission = 9, from = 1, text = "Follow the path to the north past the hill to reach the troll caves.", arrow = NORTH_ROAD },
	{
		mission = 10, from = 1, when = without("Sarcophagus"),
		text = "Follow the way to the east and go south to reach the graveyard.", arrow = { 32095, 32169, 7 },
	},
	{
		mission = 11, from = 1, arrow = { 32090, 32165, 7 },
		text = "To reach the wasps' nests follow the path to the north and cross the bridge to the west as if you wanted to reach the spiders.",
	},
	{
		mission = 12, from = 2, when = with("AcademyChest"), arrow = NORTH_ROAD,
		text = "Follow the path to the north, cross the bridge to the south and walk west to reach the orc fortress.",
	},
})
guide(50321, {
	{ mission = 4, from = 2, text = "This is not the way to Hyacinth. Stay on the path a little more to the south to find Hyacinth's little house." },
	{ mission = 10, from = 1, when = without("Sarcophagus"), text = "This is not the way to the crypt. Go south to reach the graveyard." },
})
guide(50323, { -- far in the east
	{ mission = 5, from = 1, text = "This is not the way to the tarantula's lair. Head northwest and go up the little ramp." },
	{ mission = 9, from = 1, text = "This is not the way to the troll caves. Follow the path to the north past the hill to reach them.", arrow = NORTH_ROAD },
})
guide(50325, { -- drawbridge in the north-west
	{ mission = 5, from = 1, text = "Walk to the north and down the stairs to reach the tarantula's lair.", arrow = { 32069, 32145, 6 } },
	{ mission = 11, from = 1, text = "Take the southern stairs down the bridge to go to the wasps' lair.", arrow = { 32068, 32149, 6 } },
})
guide(50335, { -- entrance of the academy
	{
		mission = 7, from = 1, when = without("LibraryChest"), arrow = ACADEMY,
		text = "The library vault is below the academy. Go north and head down several stairs until you find a quest door.",
	},
	{ mission = 8, from = 1, text = "The bank is below the academy. Go north and head down the stairs and to the right.", arrow = ACADEMY },
	{
		mission = 12, from = 1, when = without("AcademyChest"), arrow = ACADEMY,
		text = "You don't have the bag with the items yet. Open the door in the basement of the academy to the left of Paulie to get them!",
	},
})
guide(50336, { -- below the academy
	{
		mission = 7, from = 1, when = without("LibraryChest"), arrow = { 32095, 32188, 8 },
		text = "Head through the northern door and follow the hallways to find the library vault.",
	},
	{ mission = 8, from = 1, text = "Go to the right to find the bank and talk to Paulie.", arrow = { 32100, 32191, 8 } },
})
guide(50351, { -- south of the drawbridge
	{ mission = 11, from = 1, text = "Follow the path to the west to find the wasps' lair.", arrow = { 32063, 32159, 7 } },
	{ mission = 12, from = 2, when = with("AcademyChest"), text = "Follow the path to the west to reach the orc fortress.", arrow = { 32063, 32159, 7 } },
})
guide(50352, { -- where the land of the orcs begins
	{ mission = 11, from = 1, text = "This is not the way to the wasps' lair. Choose the northern path to reach it.", arrow = { 32003, 32148, 7 } },
	{ mission = 12, from = 2, when = with("AcademyChest"), text = "You're entering orcland." },
})

----------------------------------------------------------- mission 2: defence

-- Silent once one of the catapults up there has its stone.
local function empty_catapult(flags)
	return function(player) return not guard.has(player, "Catapults", flags) end
end

guide(50313, { { mission = 2, from = 1, text = "This is the house Vascalir mentioned. You should find a stone pile in the cellar. Use it to get a stone!", arrow = { 32082, 32189, 7 } } })
guide(50314, { {
	mission = 2, from = 2, to = 3, when = empty_catapult(1), arrow = { 32097, 32184, 7 },
	text = "This is Norma's bar. If you go to the roof, you should find one of the catapults that need to be filled with stones.",
} })
guide(50315, { {
	mission = 2, from = 2, to = 3, when = empty_catapult(2 + 4), arrow = { 32098, 32190, 7 },
	text = "These stairs lead up to the roof of the academy. Up there you should find TWO of the catapults.",
} })
guide(50316, { {
	mission = 2, from = 2, to = 3, when = empty_catapult(8), arrow = { 32104, 32205, 7 },
	text = "This is Obi's shop. Up on his roof you should find one of the catapults Vascalir mentioned.",
} })

------------------------------------------------------- mission 4: home-brewed

guide(50317, { { mission = 4, from = 1, text = "This is not the way to Lily. Follow the road leading to the south-west to find her shop.", arrow = { 32090, 32201, 7 } } })
guide(50318, { { mission = 4, from = 2, text = "This is not the way to Hyacinth. Follow the path to the north exit of the village.", arrow = { 32090, 32190, 7 } } })
guide(50320, { { mission = 4, from = 2, text = "This is not the way to Hyacinth. Follow the path to the east to find Hyacinth's little house.", arrow = { 32092, 32164, 7 } } })
guide(50322, { { mission = 4, from = 2, text = "This is not the way to Hyacinth. Stay on the path a little more to the north to find Hyacinth's little house." } })

----------------------------------------------------- mission 5: web of terror

guide(50324, { { mission = 5, from = 1, text = "This is not the way to the tarantula's lair. Head up the little ramp to the southwest.", arrow = NORTH_PATH } })
guide(50326, { { mission = 5, from = 1, text = "Follow the small path to the north to reach the spider lair.", arrow = { 32067, 32132, 7 } } })
guide(50327, { { mission = 5, from = 1, text = "Walk to the west from here to reach the hole leading to the tarantula lair.", arrow = { 32051, 32110, 7 } } })
local function is_leaving(from, at)
	return from.y > at.y or from.y == at.y and from.x ~= at.x
end
local SAMPLE = "Remember that you have to aquire a web sample for Vascalir. You should not leave this cave without it."
guide(50328, {
	{ mission = 5, from = 1, to = 2, text = SAMPLE, arrow = { 32003, 32109, 11 }, back = is_leaving },
	{ mission = 5, from = 4, text = SAMPLE, arrow = { 32003, 32109, 11 }, back = is_leaving },
})

--------------------------------------------------- mission 6: run like a wolf

guide(50329, { { mission = 6, from = 2, text = "Follow the north-eastern path into the forest. Beware of wolves!", arrow = { 32109, 32166, 7 } } })
for _, mark in ipairs({ 50330, 50331 }) do
	guide(mark, { { mission = 6, from = 2, text = "This is not the way into the wolf forest. Stay on the southern path leading to the north-east!" } })
end
guide(50332, { { mission = 6, from = 2, text = "This hole leads into the wolves' den. Only enter if you have full health and food - this might be dangerous.", arrow = { 32138, 32132, 7 } } })
guide(50333, { { mission = 6, from = 3, text = "It seems plans changed. It's up to you now to find a dead war wolf and use the skinning knife on it to get some leather." } })
-- Below the hole, where the wolf lies, and the way out.
guard.guide({ unique_id = 25025 }, { {
	mission = 6, from = 2, arrow = { 32135, 32133, 8 },
	text = "Well.. that seems to be the poacher. Dead. Check his body - maybe he still has something that you can use.",
} })
guard.guide({ unique_id = 25026 }, { {
	mission = 6, from = 3, arrow = { 32108, 32132, 11 },
	text = "There is a dead war wolf! Use the knife, and then use it on its body to get some leather - but quickly!",
} })
guard.guide({ unique_id = 25027 }, { { mission = 6, from = 5, advances = 6, text = "You reached the exit in time! Phew.. back to Tom." } })

------------------------------------------------------------ mission 7: attack

for mark, tile in pairs({
	[50337] = { "Go down the stairs to reach the vault. It smells like fire down there. Make sure you are healthy!", { 32089, 32154, 9 } },
	[50338] = { "The vault is on fire! There is almost no air in here. You don't have much time to find the book. Hurry!" },
	[50340] = { "This must be the chest with the book - but it's covered in flames!", { 32083, 32141, 10 } },
	[50341] = { "Right-click on the grey rune on the table and then left-click on the fire! You can't take the rune, but it works.", { 32082, 32143, 10 } },
}) do
	guide(mark, { { mission = 7, from = 1, when = without("LibraryChest"), text = tile[1], arrow = tile[2] } })
end

----------------------------------------------------- mission 9: rock 'n troll

local NOT_THE_CAVES = "This is not the way to the troll caves. Go back down the stairs and walk north to find them."
guide(50342, { { mission = 9, from = 1, text = NOT_THE_CAVES, arrow = { 32089, 32147, 6 } } })
guide(50343, { { mission = 9, from = 1, text = NOT_THE_CAVES, arrow = { 32094, 32137, 7 } } })
guide(50344, { {
	mission = 9, from = 1, advances = 2, arrow = { 32059, 32132, 10 },
	text = "You've reached the newly dug troll tunnel. Take what you find in this chest and use it to bring down all support beams!",
} })
guide(50345, { { mission = 9, from = 7, advances = 8, text = "You hear a crumbling below you. The tunnel collapsed. Vascalir will be pleased to hear about that." } })

----------------------------------------------------- mission 10: tomb raiding

for mark, tile in pairs({
	[50346] = { "This is not the way to the crypt. Go south-west to reach the graveyard.", { 32124, 32177, 7 } },
	[50347] = {
		"This is the crypt Vascalir was talking about. Explore it and search the coffins - one of them must hold a nice fleshy bone.",
		{ 32131, 32201, 7 },
	},
	[50348] = {
		"This door seems to lead deeper into the crypt. Go downstairs and look for a special coffin. Beware of the walking dead!",
		{ 32147, 32185, 9 },
	},
}) do
	guide(mark, { { mission = 10, from = 1, when = without("Sarcophagus"), text = tile[1], arrow = tile[2] } })
end
guide(50349, {
	{
		mission = 10, from = 1, when = without("Sarcophagus"), arrow = { 32145, 32204, 10 },
		text = "This sarcophagus seems special. Sarcophagi are said to conserve meat longer than normal coffins - maybe you get lucky.",
	},
	{
		mission = 10, from = 1, when = with("Sarcophagus"), arrow = { 32136, 32202, 10 },
		text = "Now that you have a fleshy bone, it's time to find out what Vascalir wanted with it.",
	},
})

----------------------------------------------------- mission 11: sweet poison

guide(50350, { { mission = 11, from = 1, text = "Cross the bridge to the west and go south to reach the wasps' nest.", arrow = NORTH_PATH } })
guide(50353, { {
	mission = 11, from = 1, advances = 2,
	text = "You've found the wasp tower. Kill a wasp and use the flask you got from Vascalir on its corpse to retrieve some of its poison.",
} })

------------------------------------------------ mission 12: into the fortress

local ORC = 5
local function looks_like_orc(player) return player:look() == ORC end
local GUARDED = "You cannot hope to sneak past this guard. Maybe some distraction would help? You could try using the fleshy bone on him..."
local GUARD, POST = 12792, world.position(31977, 32150, 7)

guide(50354, {
	{
		mission = 12, from = 1, when = without("AcademyChest"), arrow = { 32109, 32187, 8 },
		text = "This chest should contain everything you need to infiltrate the fortress.",
	},
	{
		mission = 12, from = 1, when = with("AcademyChest"), advances = 2,
		text = "Those items should be what you need to infiltrate the fortress. Go back near the wasps' nest and walk south from there.",
	},
})
guide(50355, { { mission = 12, from = 2, text = "This orc has turned his back to you and is obviously taking a break. Use the rolling pin on him to knock him out!" } })
guide(50356, {
	{
		mission = 12, from = 1, to = 15, when = function(player) return not looks_like_orc(player) end, moves = { 1, 0 },
		text = "This guard will definitely not let you pass. Sneak around the fortress to find a way to disguise yourself.",
	},
	{
		mission = 12, from = 4, when = looks_like_orc, advances = 5, moves = { -1, 0 },
		text = "You sneaked into the orc fortress. Careful now, don't go outside again.",
	},
})
guide(50357, { { mission = 12, from = 5, text = GUARDED } })
guide(50358, { {
	mission = 12, from = 5, to = 14, text = GUARDED, sends = { 31977, 32155, 7 },
	when = function() return world.tile(POST):item(GUARD) ~= nil end,
} })
guide(50359, { {
	mission = 12, from = 6, advances = 7,
	text = "You've managed to reach the interior of the orc fortress. Be prepared for a fight - and look for the soup cauldron.",
} })
guide(50360, { { mission = 12, from = 7, text = "You're apperently in the kitchen. If you find a big cauldron, use the flask of wasp poison on it." } })
guide(50361, { {
	mission = 12, from = 7, moves = { 0, -1 },
	text = "You haven't used the poison on Kraknaknork's soup yet. Don't try to fight him before that - or he will definitely kill you.",
} })
guide(50362, { { mission = 12, from = 8, text = "Got your tarantula trap ready? You might need to use it soon..." } })
guide(50363, { {
	mission = 12, from = 11,
	text = "Beware... you're approaching Kraknaknork's room. Once you enter, you have only 5 minutes to kill him before he throws you out.",
} })
