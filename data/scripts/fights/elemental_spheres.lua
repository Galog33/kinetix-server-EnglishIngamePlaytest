-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Lord of the Elements, of the Elemental Spheres. One of each vocation goes
-- down with the rare item of its element; it comes once each of them pulled the
-- lever of its corner, which closes a side of the room.
local places = include("quests/places")
local at = world.position
local MINUTE = 60

-- By vocation: where it stands above, and its item.
local ELEMENTS = {
	{ stands = at(33268, 31833, 10), item = 946, arrives = at(33268, 31833, 12) }, -- sorcerer
	{ stands = at(33268, 31838, 10), item = 947, arrives = at(33267, 31838, 12) }, -- druid
	{ stands = at(33270, 31835, 10), item = 942, arrives = at(33270, 31835, 12) }, -- paladin
	{ stands = at(33266, 31835, 10), item = 948, arrives = at(33265, 31835, 12) }, -- knight
}
local REFUSAL = "You need one player of each vocation having completed the Elemental Spheres quest "
	.. "and also carrying the elemental rare item."

-- The corners of the room: the lever, and the wall it raises.
local CORNERS = {
	{ lever = at(33273, 31840, 12), wall = 5072, side = world.between(at(33275, 31834, 12), at(33275, 31838, 12)) },
	{ lever = at(33262, 31840, 12), wall = 5071, side = world.between(at(33266, 31843, 12), at(33270, 31843, 12)) },
	{ lever = at(33262, 31831, 12), wall = 5072, side = world.between(at(33260, 31834, 12), at(33260, 31838, 12)) },
	{ lever = at(33273, 31831, 12), wall = 5071, side = world.between(at(33266, 31828, 12), at(33270, 31828, 12)) },
}
local MIDDLE = at(33267, 31836, 12)

local function open_sides()
	for _, corner in ipairs(CORNERS) do
		for _, place in ipairs(corner.side) do
			places.take(corner.wall, place)
		end
		places.change(places.PULLED, places.LEVER, corner.lever)
	end
end

local stands, arrives = {}, {}
for index, element in ipairs(ELEMENTS) do
	stands[index], arrives[index] = element.stands, element.arrives
end

local room = world.boss_room({
	boss = "Lord of the Elements",
	unique_id = 1010,
	places = stands, arrives = arrives,
	area = { 33238, 31806, 33297, 31865, 12 }, exit = at(33265, 31838, 10),
	least = 4, wait = 0,
	may = function(player)
		local element = ELEMENTS[(player:vocation() - 1) % 4 + 1]
		return player:vocation() > 0 and player:vocation() <= 8 and player:position() == element.stands
			and player:carries(element.item) > 0 and player:quest("U8_2.ElementalSpheres.QuestLine") >= 1, REFUSAL
	end,
	began = open_sides,
	ended = open_sides,
})

-- Energy from corner to corner.
local function shine()
	for step = 0, 13 do
		world.effect(at(33261 + step, 31829 + step, 12), "energy hit")
		world.effect(at(33274 - step, 31829 + step, 12), "energy hit")
	end
end

local levers = {}
for index, corner in ipairs(CORNERS) do
	levers[index] = corner.lever
end

on.use({
	position = levers,
	run = function(use)
		local corner
		for _, one in ipairs(CORNERS) do
			corner = one.lever == use.item:position() and one or corner
		end
		if not room.fight or use.item:type() ~= places.LEVER then
			return false
		end
		use.item:become(places.PULLED)
		for _, place in ipairs(corner.side) do
			places.put(corner.wall, place)
		end
		use.player:say("ZOOOOOOOOM", corner.side[3])
		for _, one in ipairs(CORNERS) do
			if not places.find(places.PULLED, one.lever) then
				return
			end
		end
		room:bring("Lord of the Elements", MIDDLE)
		room:leaves_in(10 * MINUTE)
		room.region:message("You have 10 minutes from now on until you get teleported out.")
		room:later(5 * MINUTE, function()
			room.region:message("You have 5 minutes from now on until you get teleported out.")
		end)
		shine()
	end,
})
