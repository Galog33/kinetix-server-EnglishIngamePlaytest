-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Their Master's Voice: slime covers the dungeon of the mad mage. Once hungry
-- little helpers have gobbled all of it, he sends his servants, one wave after
-- the other, and then comes himself. As he falls, the slime returns.
local quests = include("tools/quests")
local MINUTE = 60

local DUNGEON = world.region({ areas = { { 33300, 31840, 33375, 31925, 9 } } })
local SLIME, CLEAN = { 12059, 12060, 12061, 12062, 12063 }, 12065
local GOBBLER, RESTS, REST = 12077, "their_masters_voice.gobbler", 5
local ENOUGH = 25 -- pieces for a good grip
local WAVES = 20
-- ASSUMED(15.40): the time to beat the mage and that until an empty dungeon is
-- covered again.
local MAGE_STAYS, EMPTY_FOR = 30 * MINUTE, 10 * MINUTE

local MAGE = "Mad Mage"
-- How many of a hundred, as players counted them.
local SERVANTS = { { "Diamond Servant", 12 }, { "Golden Servant", 39 }, { "Iron Servant", 49 } }

local function places_of(list)
	local places = {}
	for _, place in ipairs(list) do
		places[#places + 1] = world.position(place[1], place[2], 9)
	end
	return places
end

local MAGE_COMES = places_of({ { 33328, 31859 }, { 33367, 31873 }, { 33349, 31899 } })
local SERVANTS_COME = places_of({
	{ 33313, 31852 }, { 33313, 31881 }, { 33328, 31860 }, { 33328, 31873 }, { 33328, 31885 }, { 33308, 31873 },
	{ 33320, 31873 }, { 33335, 31873 }, { 33360, 31873 }, { 33336, 31914 }, { 33343, 31914 }, { 33353, 31914 },
	{ 33361, 31914 }, { 33345, 31900 }, { 33352, 31900 }, { 33355, 31854 }, { 33355, 31885 }, { 33345, 31864 },
	{ 33345, 31881 }, { 33309, 31867 }, { 33317, 31879 }, { 33311, 31854 }, { 33334, 31889 }, { 33340, 31890 },
	{ 33347, 31889 },
})

local slime = {} -- every place with slime and its type
local left, wave, alive, mage = 0, 0, 0, nil
local gobbled = {} -- by the number of the player
local empty_since

on.startup(function()
	for _, place in ipairs(DUNGEON:tiles()) do
		local tile = world.tile(place)
		for _, kind in ipairs(SLIME) do
			if tile:item(kind) then
				slime[#slime + 1] = { place, kind }
			end
		end
	end
	left = #slime
end)

local function cover_again()
	DUNGEON:remove_monsters()
	for _, piece in ipairs(slime) do
		local tile = world.tile(piece[1])
		local floor = tile and tile:item(CLEAN)
		if floor then
			floor:become(piece[2])
		end
	end
	left, wave, alive, mage, gobbled, empty_since = #slime, 0, 0, nil, {}, nil
end

local next_wave

local function servant_fell(of_wave)
	if of_wave == wave then
		alive = alive - 1
		if alive == 0 then
			next_wave()
		end
	end
end

local function send_mage()
	mage = world.monster(MAGE, MAGE_COMES[math.random(#MAGE_COMES)])
	if not mage then
		cover_again()
		return
	end
	local this = mage
	this:when("death", function()
		mage = nil
		after(1000, cover_again)
	end)
	after(MAGE_STAYS * 1000, function()
		if mage == this and this:exists() then
			DUNGEON:message("The mage has escaped, better start gobbling to face him again!")
			cover_again()
		end
	end)
end

function next_wave()
	if wave == WAVES then
		send_mage()
		return
	end
	wave = wave + 1
	local this = wave
	for _, place in ipairs(SERVANTS_COME) do
		local luck, name = math.random(100), nil
		for _, servant in ipairs(SERVANTS) do
			name, luck = servant[1], luck - servant[2]
			if luck <= 0 then
				break
			end
		end
		local servant = world.monster(name, place)
		if servant then
			alive = alive + 1
			servant:when("death", function() servant_fell(this) end)
		end
	end
	if alive == 0 then
		send_mage()
	end
end

quests.use_on(GOBBLER, {
	type = SLIME,
	run = function(use, piece)
		local player = use.player
		local number = player:number()
		if not DUNGEON:contains(piece:position()) then
			return false
		elseif player:wait_left(RESTS) > 0 then
			player:refuse("You are exhausted.")
			return
		end
		player:start_wait(RESTS, REST)
		piece:become(CLEAN)
		left = left - 1
		gobbled[number] = (gobbled[number] or 0) + 1
		player:say("The slime gobbler gobbles large chunks of the slime fungus with great satisfaction.")
		player:gain_experience(20)
		player:count_toward("Slimer", 500)
		if gobbled[number] == ENOUGH then
			player:message("You gobbled enough slime to get a good grip on this dungeon's slippery floor.")
		end
		if left <= 0 and wave == 0 then
			player:say("COME! My servants! RISE!")
			next_wave()
		end
	end,
})

-- Left alone, the dungeon is covered again.
local function look()
	after(MINUTE * 1000, look)
	if #DUNGEON:players() > 0 or left == #slime then
		empty_since = nil
	else
		empty_since = empty_since or time()
		if time() - empty_since >= EMPTY_FOR then
			cover_again()
		end
	end
end
on.startup(function() after(MINUTE * 1000, look) end)
