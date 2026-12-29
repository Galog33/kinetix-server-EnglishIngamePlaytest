-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The cities that raids of the year go to, their streets and the hour of each.
local days = include("events/days")
local at = world.position

local cities = {}

-- Around where the streets of each are looked for.
local list = {
	{ name = "Ab'Dendriel", center = at(32732, 31634, 7) },
	{ name = "Ankrahmun", center = at(33148, 32832, 7) },
	{ name = "Carlin", center = at(32360, 31782, 7) },
	{ name = "Darashia", center = at(33235, 32482, 7) },
	{ name = "Edron", center = at(33192, 31814, 7) },
	{ name = "Kazordoon", center = at(32637, 31894, 9) },
	{ name = "Liberty Bay", center = at(32319, 32838, 7) },
	{ name = "Port Hope", center = at(32622, 32756, 7) },
	{ name = "Rathleton", center = at(33594, 31899, 6) },
	{ name = "Svargrond", center = at(32245, 31143, 7) },
	{ name = "Thais", center = at(32369, 32241, 7) },
	{ name = "Venore", center = at(32958, 32072, 6) },
	{ name = "Yalahar", center = at(32824, 31218, 7) },
}
local by_name = {}
for _, city in ipairs(list) do
	by_name[city.name] = city
end

function cities.named(name)
	return by_name[name] or error("there is no city " .. tostring(name), 2)
end

function cities.all()
	return list
end

local REACH = 40 -- squares from the center
local STEPS = { { 0, -1 }, { 1, 0 }, { 0, 1 }, { -1, 0 } }

-- Where one gets to on foot from the center, on the same floor, without houses
-- and what is protected. It is only looked for once.
function cities.streets(city)
	if city.streets then
		return city.streets
	end
	local center = city.center
	local streets, seen, line, first = {}, { [center.x * 65536 + center.y] = true }, { center }, 1
	while line[first] do
		local place = line[first]
		first = first + 1
		local tile = world.tile(place)
		if not tile:is_protected() and not tile:is_house() then
			streets[#streets + 1] = place
		end
		for _, step in ipairs(STEPS) do
			local x, y = place.x + step[1], place.y + step[2]
			local key = x * 65536 + y
			if not seen[key] and math.abs(x - center.x) <= REACH and math.abs(y - center.y) <= REACH then
				seen[key] = true
				local beside = at(x, y, center.z)
				local other = world.tile(beside)
				if other and other:is("ground") and not other:is("walled") and not other:changes_floor() then
					line[#line + 1] = beside
				end
			end
		end
	end
	city.streets = streets
	return streets
end

-- Every city once in the day of a moment, equally far from each other, as
-- { city, starts }. The order is another one each day, but not after the server
-- was started again. Cities in `without`, by name, are left out.
function cities.order(now, without)
	local FIRST = 10 * 60
	local order = {}
	for _, city in ipairs(list) do
		if not (without and without[city.name]) then
			order[#order + 1] = city
		end
	end
	local save, day = days.save_before(now), days.of(now)
	local seed = day.year * 366 + day.yday
	for index = #order, 2, -1 do
		seed = (seed * 1103 + 12345) % 1048576
		local other = math.floor(seed / 64) % index + 1
		order[index], order[other] = order[other], order[index]
	end
	local gap = math.floor(days.LONG / #order / 60) * 60
	for index, city in ipairs(order) do
		order[index] = { city = city, starts = save + FIRST + (index - 1) * gap }
	end
	return order
end

return cities
