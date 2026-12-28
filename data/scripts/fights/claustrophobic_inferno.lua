-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The raids of the Claustrophobic Inferno, of the Soul War. On each floor who
-- steps on the hourglasses calls demons and phantoms every ten seconds, and
-- whoever lasts two minutes goes on. The way in closes a few seconds after the
-- first one came, and who left has to wait before going in again.
local fights = include("fights")

local WAVES, SECONDS_EACH = 12, 10
local SECONDS_TO_LEAVE = 5
local CLOSES_AFTER, WAIT = 5, 180 -- seconds

local raids = {
	{
		room = { 33985, 31053, 34045, 31077, 9 },
		hourglasses = { { 34012, 31049 }, { 34013, 31049 }, { 34014, 31049 }, { 34015, 31049 } },
		-- Rows from the hourglasses to the room.
		inwards = 1,
		exit = { 34009, 31083 },
		demons = {
			{ 33991, 31064 }, { 34034, 31060 }, { 34028, 31067 }, { 34020, 31067 }, { 34008, 31067 }, { 34001, 31059 },
			{ 33992, 31069 }, { 34002, 31072 }, { 34013, 31074 }, { 33998, 31060 }, { 34039, 31065 }, { 34032, 31072 },
		},
	},
	{
		room = { 33988, 31042, 34043, 31068, 10 },
		hourglasses = { { 34012, 31075 }, { 34011, 31075 }, { 34010, 31075 } },
		inwards = -1,
		exit = { 34011, 31028 },
		demons = {
			{ 33999, 31046 }, { 34011, 31047 }, { 34015, 31052 }, { 34021, 31044 }, { 34029, 31054 }, { 34037, 31052 },
			{ 34037, 31060 }, { 34023, 31062 }, { 34012, 31061 }, { 33998, 31061 }, { 34005, 31052 },
		},
	},
	{
		room = { 33987, 31043, 34044, 31076, 11 },
		hourglasses = {
			{ 34009, 31036 }, { 34010, 31036 }, { 34011, 31036 }, { 34012, 31036 }, { 34013, 31036 }, { 34014, 31036 },
		},
		inwards = 1,
		exit = { 34014, 31085 },
		demons = {
			{ 34005, 31049 }, { 33999, 31051 }, { 33995, 31055 }, { 33999, 31068 }, { 34016, 31068 }, { 34030, 31070 },
			{ 34038, 31066 }, { 34038, 31051 }, { 34033, 31051 }, { 34025, 31049 }, { 34013, 31058 }, { 34021, 31059 },
			{ 34027, 31063 }, { 34007, 31063 }, { 34004, 31059 },
		},
	},
}

for _, raid in ipairs(raids) do
	local floor = raid.room[5]
	local function places(spots)
		local list = {}
		for index, spot in ipairs(spots) do
			list[index] = world.position(spot[1], spot[2], floor)
		end
		return list
	end

	-- One in three is a phantom.
	local demons, phantoms = {}, {}
	for index, place in ipairs(places(raid.demons)) do
		table.insert(index % 3 == 0 and phantoms or demons, place)
	end
	local wave = {
		lasts = SECONDS_EACH,
		monsters = { { "Brachiodemon", at = demons }, { "Infernal Phantom", at = phantoms } },
	}
	local stages = {}
	for number = 1, WAVES do
		stages[number] = wave
	end
	local room, waits, closed = world.region({ areas = { raid.room } }), {}, false
	room:on_leave(function(creature)
		if creature:is_player() then
			local name = creature:name()
			waits[name] = true
			after(WAIT * 1000, function() waits[name] = nil end)
		end
	end)
	local fight = fights.new({
		region = room,
		stages = stages,
		exit = world.position(raid.exit[1], raid.exit[2], floor),
		ended = function(fight, won)
			closed = false
			if won then
				fight:send_out(SECONDS_TO_LEAVE)
			end
		end,
	})

	on.step_in({
		position = places(raid.hourglasses),
		run = function(event)
			local comes_out = event.from.y == event.position.y + raid.inwards
			local player = event.creature
			if not player:is_player() or comes_out then
				return
			elseif waits[player:name()] then
				player:message("You have to rest for a while before you go in here again.")
				player:teleport(event.from)
			elseif closed then
				player:message("The way in is closed.")
				player:teleport(event.from)
			elseif not fight:is_on() then
				fight:start()
				fight:later(CLOSES_AFTER, function() closed = true end)
			end
		end,
	})
end
