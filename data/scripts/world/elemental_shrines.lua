-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The portals below the depots of thirteen cities, one for each of the four
-- shrines of the elements. The flames there lead back to the city one came from.
-- ASSUMED(15.40): the level and the premium, which are of the wiki, and the words.
local passages = include("quests/passages")
local at = world.position

local LEVEL = 30
local CAME_FROM = "elemental_shrines.city"

local shrines = {
	ice = at(32192, 31419, 2),
	earth = at(32972, 32227, 7),
	fire = at(32911, 32336, 15),
	energy = at(33059, 32716, 5),
}

local cities = {
	["Carlin"] = { back = at(32360, 31781, 9),
		ice = at(32356, 31780, 9), earth = at(32364, 31780, 9), fire = at(32356, 31783, 9), energy = at(32364, 31783, 9) },
	["Thais"] = { back = at(32369, 32242, 6),
		ice = at(32358, 32242, 6), earth = at(32360, 32239, 6), fire = at(32379, 32242, 6), energy = at(32377, 32239, 6) },
	["Venore"] = { back = at(32958, 32077, 5),
		ice = at(32954, 32076, 5), earth = at(32958, 32079, 5), fire = at(32961, 32076, 5), energy = at(32958, 32072, 5) },
	["Ab'Dendriel"] = { back = at(32681, 31686, 2),
		ice = at(32678, 31688, 2), earth = at(32678, 31686, 2), fire = at(32678, 31684, 2), energy = at(32681, 31683, 2) },
	["Kazordoon"] = { back = at(32646, 31925, 11),
		ice = at(32643, 31928, 11), earth = at(32649, 31928, 11), fire = at(32649, 31921, 11), energy = at(32643, 31921, 11) },
	["Darashia"] = { back = at(33230, 32392, 5),
		ice = at(33229, 32389, 5), earth = at(33232, 32389, 5), fire = at(33235, 32389, 5), energy = at(33226, 32389, 5) },
	["Ankrahmun"] = { back = at(33130, 32815, 4),
		ice = at(33126, 32812, 4), earth = at(33131, 32806, 4), fire = at(33126, 32820, 4), energy = at(33131, 32823, 4) },
	["Edron"] = { back = at(33266, 31835, 9),
		ice = at(33264, 31837, 9), earth = at(33266, 31831, 9), fire = at(33271, 31831, 9), energy = at(33271, 31837, 9) },
	["Liberty Bay"] = { back = at(32337, 32837, 8),
		ice = at(32333, 32838, 8), earth = at(32339, 32842, 8), fire = at(32343, 32838, 8), energy = at(32339, 32832, 8) },
	["Port Hope"] = { back = at(32628, 32743, 4),
		ice = at(32624, 32744, 4), earth = at(32625, 32740, 4), fire = at(32632, 32740, 4), energy = at(32632, 32744, 4) },
	["Svargrond"] = { back = at(32213, 31132, 8),
		ice = at(32212, 31130, 8), earth = at(32215, 31130, 8), fire = at(32208, 31133, 8), energy = at(32209, 31130, 8) },
	["Yalahar"] = { back = at(32786, 31245, 5),
		ice = at(32784, 31243, 5), earth = at(32787, 31243, 5), fire = at(32790, 31243, 5), energy = at(32781, 31243, 5) },
	["Rathleton"] = { back = at(33594, 31899, 4),
		ice = at(33592, 31896, 4), earth = at(33596, 31901, 4), fire = at(33592, 31901, 4), energy = at(33596, 31896, 4) },
}

for name, city in pairs(cities) do
	for element, shrine in pairs(shrines) do
		passages.open({
			position = city[element],
			to = shrine,
			may = function(player)
				return player:is_premium() and player:level() >= LEVEL, ("Only Premium players of level %d or higher may enter this portal."):format(LEVEL)
			end,
			passed = function(player)
				player:set_data(CAME_FROM, name)
			end,
		})
	end
end

passages.open({
	position = {
		at(32191, 31419, 2), at(32197, 31419, 2), -- ice
		at(32971, 32224, 7), at(32977, 32224, 7), at(32971, 32228, 7), at(32977, 32228, 7), -- earth
		at(32914, 32337, 15), at(32914, 32342, 15), at(32907, 32337, 15), at(32907, 32342, 15), -- fire
		at(33063, 32711, 5), at(33063, 32716, 5), at(33059, 32717, 5), -- energy
	},
	to = function(player)
		local city = cities[player:data(CAME_FROM)]
		return city and city.back or player:temple()
	end,
})
