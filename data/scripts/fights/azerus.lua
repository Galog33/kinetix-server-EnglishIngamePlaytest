-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Azerus, the end of In Service of Yalahar. Whoever still has to stop him wakes
-- the apparatus in the middle of the room, and nothing hurts him until the
-- fourth wave of what comes through the rift.
local fights, passages = include("fights"), include("quests/passages")
local yalahar = include("quests/yalahar")

local at = world.position

local BOSS = "Azerus"
local ROOM = { 32776, 31157, 32792, 31175, 10 }
local CENTRE, INSIDE, OUTSIDE = at(32783, 31167, 10), at(32783, 31174, 10), at(32784, 31178, 9)
local RIFTS = {
	at(32779, 31166, 10), at(32787, 31166, 10), at(32782, 31162, 10),
	at(32784, 31162, 10), at(32782, 31170, 10), at(32784, 31170, 10),
}

-- ASSUMED(15.40): how long each wave lasts. The whole fight takes 12 minutes.
local WAVE, IN_ALL = 60, 12 * 60

-- The way out of the fight, where he falls.
local FORCEFIELD, WAY, WAY_STAYS, BEYOND = 1949, 7811, 2 * 60, at(32780, 31168, 14)

local fight

local function only_azerus()
	return fight.region:monsters(BOSS)[1]
end

-- With every wave he appears somewhere else.
local function moves()
	local azerus, place = only_azerus(), fight.region:places(1)[1]
	if azerus and place then
		world.effect(azerus:position(), "poff")
		azerus:teleport(place)
		world.effect(place, "teleport")
	end
end

local function falls(event)
	local place = event.creature:position()
	-- The last row has the way back, which nothing may cover.
	place = at(place.x, math.min(place.y, INSIDE.y), place.z)
	local portal = world.create(FORCEFIELD, 1, place)
	if portal then
		portal:set_attribute("action_id", WAY)
		after(WAY_STAYS * 1000, function()
			if portal:exists() and portal:remove() then
				world.effect(place, "poff")
			end
		end)
	end
	world.effect(place, "teleport")
	for _, player in ipairs(fight.region:players()) do
		player:say("Azerus ran into teleporter! It will disappear in 2 minutes. Enter it!", place, player)
	end
	-- Only once he is gone, for the end takes every monster away.
	after(0, function() fight:stop(true) end)
end

fight = fights.new({
	region = world.region({ areas = { ROOM } }),
	warning = 2,
	stages = {
		{
			clears = true,
			lasts = WAVE,
			monsters = {
				{ "Rift Worm", at = RIFTS },
				{
					BOSS,
					at = { CENTRE },
					when = {
						hurt = function() return not fight.is_mortal and 0 or nil end,
						death = falls,
					},
				},
			},
		},
		{ run = moves, monsters = { { "Rift Brood", at = RIFTS } }, lasts = WAVE },
		{ run = moves, monsters = { { "Rift Scythe", at = RIFTS } }, lasts = WAVE },
		{
			run = function()
				fight.is_mortal = true
				moves()
				local azerus = only_azerus()
				if azerus then
					azerus:say("No! I am losing my energy!")
				end
				fight:later(IN_ALL - 3 * WAVE, function() fight:stop() end)
			end,
			monsters = { { "War Golem", at = RIFTS } },
			waits = true,
		},
	},
	ended = function()
		fight.is_mortal = false
	end,
})

on.use({
	unique_id = 3086,
	run = function(use)
		if fight:is_on() then
			return use.player:say("You have to wait some time before this globe charges.")
		elseif yalahar.at(use.player) ~= 51 then
			return use.player:message("Only who still has to stop Azerus can wake this apparatus.")
		end
		world.effect(at(32779, 31161, 10), "holy area")
		world.effect(at(32787, 31171, 10), "holy area")
		fight:start()
	end,
})

-- In, for who was told of the ritual and for who comes back to help, and out.
-- No one goes either way during a fight.
passages.open({
	unique_id = 7809,
	to = INSIDE,
	may = function(player)
		return yalahar.at(player) >= 51 and not fight:is_on()
	end,
	passed = function(player)
		player:say("The apparatus in the centre looks odd! You should inspect it.")
	end,
})
passages.open({ unique_id = 7810, to = OUTSIDE, may = function() return not fight:is_on() end })
passages.open({
	action_id = WAY,
	to = BEYOND,
	passed = function(player)
		player:say("You have a very bad feeling about this...")
	end,
})
