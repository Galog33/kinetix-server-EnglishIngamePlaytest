-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Timira the Many-Headed, of Marapur. Nagas keep coming in the first two
-- rooms. In the first one buckets of sparkling water mend the shattered water;
-- in the second one the corrupted water is used until the way is open. Each of
-- them leaves a chest, and the third one has Timira.
local fights, items = include("fights"), include("items")

local BUCKET = { empty = 39242, full = 39243, sparkling = 39244 }
local SHATTERED, MENDED, CORRUPTED_WATER = 39269, 39268, 39267
local OPEN_PORTAL, CLOSED_PORTAL, CHEST = 35500, 39238, 39390
local SPLASH = 2886
local SPARKLES = { 1722, 1723 }
local SHALLOW_WATER = { 1722, 1723, 38125, 38134, 38130, 38126, 38136 }

local BUCKETS_EACH, USES_EACH = 2, 2 -- for each player in the fight
local SECONDS_BETWEEN_USES = 8
local SECONDS_TO_LEAVE = 60
local ICON = "timira-secondStage"

local WATER = world.position(33798, 32689, 10)
local rooms = {
	{
		nagas = world.region({ areas = { { 33787, 32684, 33793, 32694, 10 } } }),
		portal = world.position(33787, 32699, 10),
		chest = world.position(33789, 32699, 10),
	},
	{
		nagas = world.region({ areas = { { 33793, 32704, 33802, 32709, 9 } } }),
		portal = world.position(33804, 32704, 9),
		chest = world.position(33802, 32703, 9),
	},
}
local BUCKET_PLACES = {
	world.position(33796, 32685, 10), world.position(33797, 32691, 10),
	world.position(33787, 32687, 10), world.position(33785, 32676, 10),
}
-- Tiles of the first room that sparkle, row by row: first column, last, row.
local SPARKLING = {}
for _, row in ipairs({ { 33793, 33794, 32679 }, { 33793, 33795, 32680 }, { 33793, 33796, 32681 }, { 33794, 33796, 32682 }, { 33794, 33796, 32683 } }) do
	for x = row[1], row[2] do
		SPARKLING[#SPARKLING + 1] = world.position(x, row[3], 10)
	end
end

-- What the chests hold: one valuable, or now and then equipment.
-- ASSUMED(15.40): how often, which CipSoft never told.
local EQUIPMENT_CHANCE = 0.012
local VALUABLES = { 3043, 32626, 30061, 32622, 33778, 33779 }
local EQUIPMENT = { 39164, 39166, 39158, 39161, 39165, 39167, 39155, 39156, 39157, 39162, 39163, 39159, 39160 }

local open_rooms, points, sparkles -- of the fight going on
local rewarded = { {}, {} } -- who opened each chest

local function replace(place, before, now)
	local tile = world.tile(place)
	local item = tile and tile:item(before)
	if item then
		item:remove()
		if now then
			world.create(now, 1, place)
		end
	end
end

local function set_sparkling(shines)
	sparkles = shines
	for _, place in ipairs(SPARKLING) do
		if shines then
			world.create(SPARKLES[math.random(#SPARKLES)], 1, place)
		else
			for _, type in ipairs(SPARKLES) do
				replace(place, type)
			end
		end
	end
end

local function prepare()
	open_rooms, points, rewarded = 1, 0, { {}, {} }
	if sparkles then
		set_sparkling(false)
	end
	replace(WATER, MENDED, SHATTERED)
	for _, place in ipairs(BUCKET_PLACES) do
		if not world.tile(place):item(BUCKET.empty) then
			world.create(BUCKET.empty, 1, place)
		end
	end
	for _, room in ipairs(rooms) do
		replace(room.portal, OPEN_PORTAL, CLOSED_PORTAL)
		replace(room.chest, CHEST)
	end
end

local fight

-- Opens the way out of a room, once.
local function open_way(number)
	local room = rooms[number]
	if sparkles then
		set_sparkling(false)
	end
	replace(room.portal, CLOSED_PORTAL, OPEN_PORTAL)
	world.create(CHEST, 1, room.chest)
	open_rooms, points = number + 1, 0
	fight:advance()
end

local function bring_nagas()
	local room = rooms[open_rooms]
	for _, name in ipairs(room and { "Rogue Naga", "Corrupt Naga" } or {}) do
		if fight:count(name) < 3 then
			fight:spawn({ name, at = room.nagas:places(1) })
		end
	end
end

fight = fights.new({
	region = world.region({
		areas = { { 33777, 32673, 33801, 32700, 10 }, { 33784, 32701, 33805, 32711, 9 }, { 33803, 32690, 33828, 32715, 9 } },
	}),
	warning = 0,
	exit = world.position(33810, 32699, 8),
	-- The water sparkles for two seconds of every ten.
	every = {
		{ 1, bring_nagas },
		{ 10, function(fight)
			if open_rooms == 1 then
				set_sparkling(true)
				fight:later(2, function() set_sparkling(false) end)
			end
		end },
	},
	stages = {
		{ clears = true, run = prepare, waits = true },
		{ clears = true, waits = true },
		{
			clears = true,
			waits = true,
			monsters = {
				{ "Timira the Many-Headed", at = { world.position(33815, 32703, 9) }, when = { death = function() fight:advance() end } },
			},
		},
	},
	ended = function(fight, won)
		if won then
			fight.region:message(
				("Timira the Many-Headed has been defeated. You have %d seconds to leave the room."):format(SECONDS_TO_LEAVE)
			)
			fight:send_out(SECONDS_TO_LEAVE)
		end
	end,
})

on.fight("Timira the Many-Headed", function() fight:start() end)

------------------------------------------------------------------ first room

local is_water = {}
for _, type in ipairs(SHALLOW_WATER) do
	is_water[type] = true
end

local function mend(use)
	if not items.trade(use.player, { item = use.item, gives = { { BUCKET.empty, 1 } } }) then
		return
	end
	world.effect(use.at, "water drop")
	points = points + 1
	if fight:is_on() and open_rooms == 1 and points >= #fight.region:players() * BUCKETS_EACH then
		use.player:say("The water has formed into a shape!", WATER)
		replace(WATER, SHATTERED, MENDED)
		return open_way(1)
	end
	use.player:say("The pieces are shining!", WATER)
end

on.use({
	type = { BUCKET.empty, BUCKET.full, BUCKET.sparkling },
	far = true,
	run = function(use)
		local bucket, target = use.item:type(), use.target
		local on_type = target and target:is_item() and target:type()
		if bucket == BUCKET.sparkling and on_type == SHATTERED and points then
			mend(use)
		elseif bucket == BUCKET.full and target and on_type ~= SHATTERED then
			if items.trade(use.player, { item = use.item, gives = { { BUCKET.empty, 1 } } }) then
				local splash = world.create(SPLASH, 1, use.at)
				if splash then
					splash:start_fading()
				end
			end
		elseif bucket == BUCKET.empty and is_water[on_type] then
			items.trade(use.player, { item = use.item, gives = { { sparkles and BUCKET.sparkling or BUCKET.full, 1 } } })
		else
			world.effect(use.player:position(), "poff")
			return false
		end
	end,
})

----------------------------------------------------------------- second room

on.use({
	type = CORRUPTED_WATER,
	run = function(use)
		local player = use.player
		if not fight:is_on() or open_rooms ~= 2 then
			return false
		elseif player:icon(ICON) then
			world.effect(player:position(), "poff")
			return
		end
		points = points + 1
		if points >= #fight.region:players() * USES_EACH then
			return open_way(2)
		end
		player:set_icon(ICON, "red shield", 1)
		after(SECONDS_BETWEEN_USES * 1000, function()
			if player:exists() then
				player:set_icon(ICON, nil)
			end
		end)
	end,
})

---------------------------------------------------------------------- chests

for number, room in ipairs(rooms) do
	on.use({
		position = room.chest,
		run = function(use)
			local player, who = use.player, use.player:character()
			if use.item:type() ~= CHEST then
				return false
			elseif rewarded[number][who] then
				world.effect(player:position(), "poff")
				return player:message("The chest is empty.")
			end
			rewarded[number][who] = true
			local list = math.random() < EQUIPMENT_CHANCE * player:rates().loot and EQUIPMENT or VALUABLES
			local prize = list[math.random(#list)]
			player:hand(prize)
			player:message(("You have found a %s."):format(kind(prize, "name")))
		end,
	})
end
