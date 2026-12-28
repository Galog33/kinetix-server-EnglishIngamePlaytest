-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Scarlett Etzel, in the Cobra Bastion. Blows heal her, unless she sees the old
-- chestplate of Galthen. Between four mirrors that face her, one blow then does
-- a quarter of her life at once.
-- ASSUMED(15.40): the numbers, as players tell them; and that the mirrors turn
-- after each time.
local places = include("quests/places")
local at = world.position

local CHESTPLATE, STAND = 31482, at(33398, 32640, 6)
local STARES, BACK_IN = 8, 30 -- seconds
local MIRRORS_DO, BURST_REACH, BLOWS_HEAL = 7500, 2, 5000

-- Each mirror by where it faces, the next one as it is turned.
local FIRST, LAST = 31474, 31477
local NORTH_WEST, NORTH_EAST, SOUTH_EAST, SOUTH_WEST = 31474, 31475, 31476, 31477
local WEST, NORTH, APART, SQUARES = 33390, 32642, 4, 3

-- Whether the four around a place face it.
local function is_mirrored(place)
	local column = math.floor((place.x - WEST) / APART)
	local row = math.floor((place.y - NORTH) / APART)
	if place.x == WEST + SQUARES * APART then
		column = column - 1
	end
	if place.y == NORTH + SQUARES * APART then
		row = row - 1
	end
	if column < 0 or column >= SQUARES or row < 0 or row >= SQUARES then
		return false
	end
	local corner = at(WEST + column * APART, NORTH + row * APART, place.z)
	return places.find(NORTH_WEST, corner) ~= nil
		and places.find(NORTH_EAST, corner:offset(APART, 0)) ~= nil
		and places.find(SOUTH_WEST, corner:offset(0, APART)) ~= nil
		and places.find(SOUTH_EAST, corner:offset(APART, APART)) ~= nil
end

local function each_mirror(run)
	for column = 0, SQUARES do
		for row = 0, SQUARES do
			local place = at(WEST + column * APART, NORTH + row * APART, STAND.z)
			for kind = FIRST, LAST do
				local mirror = places.find(kind, place)
				if mirror then
					run(mirror)
					break
				end
			end
		end
	end
end

local function turn_mirrors()
	each_mirror(function(mirror) mirror:become(math.random(FIRST, LAST)) end)
end

-- She no longer stares: `stare` is one time that she does.
local function wake(room, stare)
	local fight = room.fight
	if fight and fight.stare == stare then
		fight.stare = nil
		fight.boss:hold(false)
		room:later(1, turn_mirrors)
		return true
	end
	return false
end

local function burst(place)
	for _, spot in ipairs(world.between(place:offset(-BURST_REACH, -BURST_REACH), place:offset(BURST_REACH, BURST_REACH))) do
		world.effect(spot, "groundshaker")
	end
	for _, creature in ipairs(world.around(place, BURST_REACH)) do
		if creature:is_player() then
			creature:wound({ element = "earth", from = MIRRORS_DO, effect = "poison area" })
		end
	end
end

local room = world.boss_room({
	boss = "Scarlett Etzel", at = at(33396, 32643, 6),
	lever = at(33395, 32660, 6),
	places = { at(33395, 32661, 6), at(33394, 32662, 6), at(33396, 32662, 6), at(33395, 32662, 6), at(33395, 32663, 6) },
	arrives = at(33396, 32651, 6),
	area = { 33385, 32638, 33406, 32660, 6 }, exit = at(33395, 32665, 6),
	began = function(self, fight)
		places.put(CHESTPLATE, STAND)
		fight.boss:when("hurt", function(event)
			local scarlett, stare = event.creature, fight.stare
			if not event.by then
				return 0
			elseif not stare then
				scarlett:recover(BLOWS_HEAL)
				return 0
			elseif not is_mirrored(scarlett:position()) then
				return
			end
			wake(self, stare)
			scarlett:say("Aaaaaaah!!!")
			-- Not in the middle of the blow.
			local place = scarlett:position()
			self:later(0, function() burst(place) end)
			return event.damage > 0 and MIRRORS_DO / event.damage or 0
		end)
	end,
})

for kind = FIRST, LAST do
	on.use({
		type = kind,
		run = function(use)
			local place = use.item:position()
			if not place or not room.region:contains(place) then
				return false
			end
			world.effect(place, "poff")
			use.item:become(kind == LAST and FIRST or kind + 1)
		end,
	})
end

on.use({
	type = CHESTPLATE,
	run = function(use)
		local fight, player = room.fight, use.player
		if not fight or fight.won or fight.stare or not room.region:contains(player:position()) then
			return false
		end
		world.effect(player:position(), "thunder")
		if not use.item:remove(1) then
			return false
		end
		player:message("You hold the old chestplate of Galthen in front of you. It does not fit and is far too old to withstand any attack.")
		local stare = {}
		fight.stare = stare
		fight.boss:hold(true)
		fight.boss:say("Galthen... is that you?")
		room:later(STARES / 2, function()
			if fight.stare == stare then
				fight.boss:say("Where... have you been all that time?")
			end
		end)
		room:later(STARES, function()
			if wake(room, stare) then
				fight.boss:say("What...? How dare you? Give me that back!")
			end
		end)
		-- Even if the fight ends before.
		after(BACK_IN * 1000, function() places.put(CHESTPLATE, STAND) end)
	end,
})
