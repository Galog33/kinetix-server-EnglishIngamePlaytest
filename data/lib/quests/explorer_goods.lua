-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What the Explorer Society sells and buys at its bases. There is no window
-- for it: players say the name of the thing.
local errands = include("quests/errands")

local SOCIETY = "U7_6.ExplorerSociety."
-- Where the quest stands once a member is a relic hunter, and once the portals
-- between the bases work.
local RELIC_HUNTER, PORTALS = 35, 56

local function has_come_to(quest, least)
	return function(player)
		return player:own():quest(SOCIETY .. quest) >= least
	end
end

-- What they say, the item, its price, and who may buy it.
local sold = {
	{ "atlas", 6108, 150, "Do you want to buy an atlas for 150 gold?", has_come_to("QuestLine", RELIC_HUNTER) },
	{ "botanist", 4867, 500, "Do you want to buy a botanist container for 500 gold?" },
	{ "preparation kit", 4863, 250, "Do you want to buy a preparation kit for 250 gold?" },
	{
		"crown backpack", 9605, 800, "Do you want to buy a crown backpack for 800 gold?",
		has_come_to("TheAstralPortals", PORTALS),
	},
	{ "ectoplasm container", 4852, 750, "Do you want to buy an ectoplasm container for 750 gold?" },
	{ "orichalcum", 5021, 80, "Do you want to buy an orichalcum pearl for 80 gold?" },
}

local SCROLLS = "The examination of scrolls with lizard writings is a valuable source of information. \z
	We buy such scrolls for 500 gold. Are you interested to sell one?"
local bought = {
	{
		"brooch", 4871, 50,
		{
			"Our members travel to far away places and cross dangerous areas, many fall prey to enemies or the land ...",
			"Sometimes the personal explorer brooches can be recovered. That way we learn about the fate of our members ...",
			"We offer a reward for each brooch returned to us. Have you found an explorer brooch?",
		},
		"It's always a sad day when we learn about the death of a member. But at least we learnt about his fate. \z
		Thank you, here is your reward.",
	},
	{ "parchment", 4831, 500, SCROLLS },
	{ "scroll lizard", 4831, 500, SCROLLS },
	-- ASSUMED(15.40): the words.
	{ "hydra egg", 4839, 500, "We buy hydra eggs for 500 gold. Are you interested to sell one?" },
}

local rows = {}
for _, good in ipairs(sold) do
	rows[#rows + 1] = {
		good[1],
		when = good[5],
		text = good[4],
		answers = errands.deal({ price = good[3], gives = { { good[2], 1 } }, thanks = "Here you are." }),
	}
	if good[5] then
		-- ASSUMED(15.40): the words.
		rows[#rows + 1] = { good[1], text = "Sorry, I sell this only to members of a higher rank." }
	end
end
for _, good in ipairs(bought) do
	rows[#rows + 1] = {
		good[1],
		text = good[4],
		answers = errands.deal({
			takes = { { good[2], 1 } }, gives = { { 3031, good[3] } },
			thanks = good[5] or "Here is your money.",
		}),
	}
end

return rows
