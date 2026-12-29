-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Spring into Life: hidden nests in and around fourteen cities, coloured eggs
-- that rabbits leave, nests in the lairs where dragons hatch, and more
-- experience of dragon hatchlings. The hidden nests are where TibiaWiki shows
-- them.
-- ASSUMED(15.40): one nest in each city at a time, for an hour; where dragons
-- hatch and how fast; and how often rabbits leave eggs.
local gathering, places = include("events/gathering"), include("quests/places")
local rules = system("events/parties").spring_into_life
local at = world.position
local MINUTE = 60

local HATCHLING, HATCHLINGS, HATCH_EVERY = "Dragon Hatchling", 3, 5 * MINUTE
local SURPRISE_NEST, DRAGON_NEST, HIDE_EVERY = 14759, 14757, 60 * MINUTE
local EGGS = { 6541, 6542, 6543, 6544, 6545 }
local CITIES = {
	{ at(32732, 31639, 7), at(32703, 31700, 7), at(32622, 31630, 7), at(32603, 31670, 7), at(32694, 31584, 7) }, -- Ab'Dendriel
	{ at(33059, 32837, 5), at(33147, 32866, 4), at(33065, 32889, 7), at(33103, 32840, 3), at(33170, 32814, 3) }, -- Ankrahmun
	{ at(33210, 32453, 1), at(33226, 32423, 7), at(33229, 32395, 7), at(33229, 32478, 7), at(33202, 32395, 7) }, -- Darashia
	{ at(33188, 31857, 7), at(33240, 31876, 7), at(33219, 31925, 7), at(33271, 31806, 6), at(33298, 31750, 7) }, -- Edron
	{ at(32317, 32844, 5), at(32298, 32878, 3), at(32384, 32802, 7), at(32260, 32893, 7), at(32330, 32755, 6) }, -- Liberty Bay
	{ at(32364, 32180, 4), at(32375, 32205, 7), at(32293, 32247, 7), at(32428, 32268, 5), at(32310, 32265, 7) }, -- Thais
	{ at(32893, 32013, 7), at(32975, 32039, 7), at(32943, 32080, 7), at(32916, 32066, 11), at(32902, 32119, 5) }, -- Venore
	{ at(32296, 31776, 7), at(32303, 31814, 6), at(32320, 31751, 0), at(32392, 31806, 7), at(32333, 31844, 7) }, -- Carlin
	{ at(32809, 31185, 8), at(32749, 31192, 7), at(32739, 31187, 7), at(32825, 31269, 6), at(32786, 31225, 6) }, -- Yalahar
	{ at(32578, 31984, 9), at(32648, 31911, 3), at(32636, 31926, 4), at(32630, 31914, 2), at(32629, 31889, 8) }, -- Kazordoon
	{ at(32256, 31081, 6), at(32199, 31159, 7), at(32244, 31191, 7), at(32324, 31103, 7), at(32221, 31097, 7) }, -- Svargrond
	{ at(32194, 32469, 7), at(32135, 32430, 7), at(32199, 32359, 7), at(32211, 32411, 7), at(32161, 32383, 7) }, -- Fibula
	{ at(32552, 32777, 7), at(32582, 32741, 4), at(32678, 32763, 7), at(32611, 32772, 7), at(32537, 32813, 7) }, -- Port Hope
	{ at(33314, 31950, 7), at(33266, 32040, 7), at(33328, 32026, 7), at(33359, 32026, 7), at(33359, 31974, 7) }, -- Cormaya
}
local LAIRS = {
	at(32280, 32470, 10), at(32047, 32592, 9), at(33075, 32643, 7), at(32583, 31802, 11),
	at(32743, 31268, 11), at(33242, 31271, 7), at(33008, 32650, 7), at(32790, 31262, 11),
}

-- The nest of a city moves, whether somebody found it or not.
local hidden = {}
local function hide()
	for index, city in ipairs(CITIES) do
		if hidden[index] then
			places.take(SURPRISE_NEST, hidden[index])
		end
		local place = city[math.random(#city)]
		hidden[index] = world.create(SURPRISE_NEST, 1, place) and place
	end
	after(HIDE_EVERY * 1000, hide)
end

local young = {}
local function hatch()
	for index, lair in ipairs(LAIRS) do
		young[index] = gathering.left(young[index] or {})
		if #young[index] < HATCHLINGS then
			table.insert(young[index], gathering.monsters(HATCHLING, lair, 1, 1)[1])
		end
	end
	after(HATCH_EVERY * 1000, hatch)
end

on.startup(function()
	if not world.has_event("Spring into Life") then
		return
	end
	gathering.more_loot({ "Rabbit" }, EGGS, rules.egg_chance)
	world.give_experience("spring into life", { percent = rules.experience, monsters = { HATCHLING } })
	for _, lair in ipairs(LAIRS) do
		places.put(DRAGON_NEST, lair)
	end
	hide()
	hatch()
end)
