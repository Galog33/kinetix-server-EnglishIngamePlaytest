-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Windows. Those of a house obey only who is inside it, and the staff.
local GAMEMASTER = 4

-- Closed and open. ASSUMED(15.40): where one sees through both, the order is
-- that of the list of Canary.
local windows = {
	{ 5302, 6447 }, { 5303, 6448 }, -- white stone wall window
	{ 6435, 6437 }, { 6436, 6438 }, { 9347, 9349 }, { 9348, 9350 }, -- framework window
	{ 6439, 6441 }, { 6440, 6442 }, -- brick window
	{ 6443, 6445 }, { 6444, 6446 }, { 6465, 6467 }, { 6466, 6468 }, -- stone window
	{ 6449, 6451 }, { 6450, 6452 }, -- tree window
	{ 6453, 6455 }, { 6454, 6456 }, { 6461, 6463 }, { 6462, 6464 }, -- sandstone window
	{ 6457, 6459 }, { 6458, 6460 }, -- bamboo window
	{ 6469, 6471 }, { 6470, 6472 }, -- wooden window
	{ 6788, 6790 }, { 6789, 6791 }, -- fur wall window
	{ 7027, 7025 }, { 7028, 7026 }, -- nordic wall window
	{ 7051, 7029 }, { 7052, 7030 }, -- ice wall window
	{ 9571, 9573 }, { 9572, 9574 }, -- limestone window
	{ 17147, 17167 }, { 17148, 17168 }, { 17161, 17170 }, { 17160, 17169 }, -- window
	{ 17163, 17900 }, { 17164, 17901 }, { 17165, 17903 }, { 17166, 17904 }, -- window
	{ 17694, 17902 }, { 17695, 17905 }, -- window
	{ 20467, 20441 }, { 20468, 20442 }, -- closed window
	{ 30817, 30873 }, { 30818, 30876 }, { 30874, 30875 }, { 30877, 30878 }, -- ancient window
	{ 33630, 33628 }, { 33631, 33629 }, { 33640, 33638 }, { 33641, 33639 }, -- wall window
	{ 33644, 33642 }, { 33645, 33643 }, -- wall window
}

local opens, closes, types = {}, {}, {}
for _, row in ipairs(windows) do
	opens[row[1]], closes[row[2]] = row[2], row[1]
	types[#types + 1], types[#types + 2] = row[1], row[2]
end

-- Walls lie outside: the house may begin south or east of the window.
local function house_of(at)
	for _, step in ipairs({ { 0, 0 }, { 0, 1 }, { 1, 0 }, { 0, -1 }, { -1, 0 } }) do
		local tile = world.tile(at:offset(step[1], step[2]))
		local house = tile and tile:house()
		if house then
			return house
		end
	end
end

on.use({
	type = types,
	run = function(use)
		local player, type = use.player, use.item:type()
		local house = house_of(use.item:position())
		local inside = world.tile(player:position()):house()
		if house and inside ~= house and player:rank() < GAMEMASTER then
			return player:refuse("Sorry, not possible.")
		end
		use.item:become(opens[type] or closes[type])
		if house then
			player:count_toward(opens[type] and "Let the Sunshine In" or "Do Not Disturb", 100)
		end
	end,
})
