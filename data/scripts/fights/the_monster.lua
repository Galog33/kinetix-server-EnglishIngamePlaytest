-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Monster, of Cradle of Monsters. Doctor Marrow cannot be hurt until the
-- four antennas are gone; at half of its health it flees and lets the monster
-- out, which has twenty shields: each puddle it steps on breaks one.
local fights, passages = include("fights"), include("quests/passages")

local BARS, PUDDLE, BROKEN_CONTAINER = 2184, 42075, 39949
local GATE = world.position(33844, 32591, 12)
local SHIELDS, EACH_SHIELD = 20, 0.05
local ICON, PICTURE = "the-monster", "purple shield"

local function at(...)
	local places = {}
	for index, spot in ipairs({ ... }) do
		places[index] = world.position(spot[1], spot[2], 12)
	end
	return places
end

local CONTAINERS = at({ 33834, 32585 }, { 33840, 32585 }, { 33845, 32587 }, { 33845, 32595 }, { 33840, 32597 },
	{ 33834, 32597 }, { 33829, 32595 }, { 33829, 32592 }, { 33829, 32590 }, { 33829, 32587 })

local fight

local function open_gate()
	local tile = world.tile(GATE)
	local bars = tile and tile:item(BARS)
	while bars do
		bars:remove()
		bars = tile:item(BARS)
	end
end

local function antenna_falls(event)
	if fight:count("Antenna", event.creature) == 0 then
		fight:advance()
	end
end

local function marrow_is_hurt(event)
	local doctor = event.creature
	if doctor:health() - event.damage <= doctor:max_health() / 2 then
		after(0, function()
			if doctor:exists() then
				doctor:vanish()
				fight:advance()
			end
		end)
		return 0
	end
end

-- Spills its puddle beside it.
local function container_breaks(event)
	for _, direction in ipairs({ 0, 1, 2, 3 }) do
		local place = event.position:ahead(direction)
		local tile = world.tile(place)
		if tile and tile:is_free() then
			local puddle = world.create(PUDDLE, 1, place)
			return puddle and puddle:start_fading()
		end
	end
end

local function bring_containers()
	for _, place in ipairs(CONTAINERS) do
		local tile = world.tile(place)
		if tile and #tile:creatures() == 0 then
			local broken = tile:item(BROKEN_CONTAINER)
			if broken then
				broken:remove()
			end
			world.monster("Alchemist Container", place)
		end
	end
end

local room = world.region({ areas = { { 33828, 32584, 33846, 32598, 12 } } })

fight = fights.new({
	region = room,
	warning = 0,
	every = { { 10, bring_containers } },
	stages = {
		{
			clears = true,
			run = function()
				open_gate()
				world.create(BARS, 1, GATE)
			end,
		},
		{
			waits = true,
			monsters = {
				{ "Doctor Marrow", at = at({ 33838, 32591 }), when = { hurt = marrow_is_hurt }, born = function(doctor) doctor:set_immune(true) end },
				{
					"The Monster",
					at = at({ 33845, 32591 }),
					when = {
						hurt = function(event) return 1 - (event.creature:icon(ICON) or 0) * EACH_SHIELD end,
						death = function() fight:advance() end,
					},
					born = function(monster) monster:set_icon(ICON, PICTURE, SHIELDS) end,
				},
				{ "Antenna", at = at({ 33834, 32589 }, { 33840, 32589 }, { 33834, 32593 }, { 33840, 32593 }), when = { death = antenna_falls } },
			},
		},
		{
			waits = true,
			run = function()
				for _, doctor in ipairs(fight.region:monsters("Doctor Marrow")) do
					doctor:set_immune(false)
				end
			end,
		},
		{ waits = true, run = open_gate },
	},
	ended = open_gate,
})

world.boss_room({
	boss = "The Monster",
	lever = world.position(33813, 32584, 12),
	places = world.between(world.position(33812, 32584, 12), world.position(33808, 32584, 12)),
	arrives = world.position(33831, 32591, 12),
	region = room, exit = world.position(33810, 32587, 12),
	portal = world.position(33829, 32591, 12),
	level = 250,
	began = function() fight:start() end,
})

on.death({ monster = "Alchemist Container", run = container_breaks })

on.step_in({
	type = PUDDLE,
	run = function(event)
		local monster = event.creature
		if monster:name() ~= "The Monster" then
			return
		end
		event.item:remove()
		local shields = monster:icon(ICON) or 0
		if shields > 0 then
			monster:set_icon(ICON, shields > 1 and PICTURE or nil, shields - 1)
			world.effect(event.position, "orange spark")
		end
	end,
})

-- In and out of the room of the lever.
passages.open({ position = world.position(33792, 32581, 12), to = world.position(33806, 32584, 12) })
passages.open({ position = world.position(33804, 32584, 12), to = world.position(33792, 32579, 12) })
