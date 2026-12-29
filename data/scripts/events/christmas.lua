-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Christmas, as players tell on TibiaWiki: Santa Claus and a messenger of his
-- stay in every main city, and from the server save of December 20 to that of
-- December 28 the Grynch Clan falls upon every city once a day.
-- ASSUMED(15.40): the hours, how many goblins come and how long they stay.
local gathering, raids = include("events/gathering"), include("events/raids")
local days = include("events/days")
local rules = system("events/parties").christmas
local at = world.position
local MINUTE = 60

local FIRST_DAY, LAST_DAY = 20, 27 -- of the raids, from server save to server save
local PLACES = {
	at(32656, 31661, 8), -- Ab'Dendriel
	at(33068, 32882, 6), -- Ankrahmun
	at(32315, 31839, 8), -- Carlin
	at(33235, 32482, 7), -- Darashia
	at(33192, 31814, 7), -- Edron
	at(32997, 31539, 10), -- Farmine
	at(33448, 31317, 8), -- Gray Beach
	at(32637, 31894, 9), -- Kazordoon
	at(32319, 32838, 7), -- Liberty Bay
	at(32622, 32756, 7), -- Port Hope
	at(33612, 31898, 6), -- Rathleton
	at(32245, 31143, 7), -- Svargrond
	at(32362, 32209, 7), -- Thais
	at(32914, 32078, 9), -- Venore
	at(32809, 31249, 7), -- Yalahar
}

on.startup(function()
	if world.has_event("Christmas") then
		for _, place in ipairs(PLACES) do
			gathering.visitor("Santa Claus", place)
			gathering.visitor("Messenger of Santa", place)
		end
	end
end)

raids.daily({
	event = "Christmas",
	days = function(now)
		local today = days.of(now)
		return today.month == 12 and today.day >= FIRST_DAY and today.day <= LAST_DAY
	end,
	monster = "Grynch Clan Goblin",
	stay = rules.stay_minutes * MINUTE,
	waves = {
		{ after = 0, amount = rules.goblins, text = "Goblins of the infamous Grynch Clan are invading %s to steal all presents, beware!" },
		{ after = 2 * MINUTE, amount = rules.goblins, text = "The Goblins sometimes have stolen presents with them! Confiscate them!" },
		{ after = 3 * MINUTE, amount = rules.goblins, text = "Return the stolen presents to Ruprecht on Vega at Santa's home for a reward." },
	},
})
