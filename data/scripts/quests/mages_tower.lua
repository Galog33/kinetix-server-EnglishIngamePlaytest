-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Mage's Tower in Zao. Some time after the server opens, a mage keeps a
-- portal to the dimension of the yielothax open and comes back whenever he
-- falls. Enough yielothax killed by the whole world make him weak: then he
-- dies, and five minutes later the portal is gone until the next day.
local hunts, places = include("quests/hunts"), include("quests/places")
local at = world.position
local MINUTE = 60

local WORLD_KILLS, OWN_KILLS = 2000, 250
-- Once a day, at a random time after the server opens (tibia.com, October
-- 2013), as are both counts and the five minutes at the end.
-- ASSUMED(15.40): how late it may be.
local OPENS_WITHIN = 8 * 60 * MINUTE
local COLLAPSES_AFTER = 5 * MINUTE

local PORTAL, GATE = 10840, at(33143, 31527, 2)
local DIMENSION = at(32942, 31594, 8) -- where the portal leads
local THRONE, STAIRS = at(33142, 31529, 2), at(33142, 31529, 3)
local TOP = world.region({ areas = { { 33138, 31525, 33147, 31534, 2 } } })
local ENERGIZED, WEAK = "Energized Raging Mage", "Raging Mage"

-- Kept, so that a server that closes does not begin again.
local KILLS, MINE, FELLED = "mages_tower.yielothax", "quests.mages_tower.yielothax", "quests.mages_tower.felled"

local function say(text)
	local tile = world.tile(THRONE)
	for _, player in ipairs(tile and TOP:players() or {}) do
		player:say(text, THRONE, player)
	end
end

local function is_worthy(player)
	return (player:data(MINE) or 0) >= OWN_KILLS
end

local function send_down(player)
	player:teleport(STAIRS)
	world.effect(STAIRS, "teleport")
	player:message("You have not proven worthy in the dimensional struggle against the yielothax.")
end

local weak -- the mage, once he can be killed
local function is_weak()
	return weak ~= nil and weak:exists()
end

on.startup(function()
	places.take(PORTAL, GATE)
	after(math.random(OPENS_WITHIN) * 1000, function()
		if not places.put(PORTAL, GATE) then
			return
		end
		world.effect(GATE, "teleport")
		world.monster(ENERGIZED, THRONE)
	end)
end)

hunts.each({
	monster = "Yielothax",
	run = function(player)
		player:set_data(MINE, (player:data(MINE) or 0) + 1)
	end,
})
on.death({
	monster = "Yielothax",
	run = function()
		world.set_data(KILLS, (world.data(KILLS) or 0) + 1)
	end,
})

-- The portal, while it is open. And who came up unworthy, by the stairs, goes
-- down again while he is weak.
on.step_in({
	position = world.between(at(33138, 31525, 2), at(33147, 31534, 2)),
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		elseif step.position == GATE and places.find(PORTAL, GATE) then
			player:teleport(DIMENSION)
			world.effect(GATE, "green rings")
			world.effect(DIMENSION, "green rings")
			return player:say("Slrrp!")
		elseif is_weak() and step.from.z ~= THRONE.z and not is_worthy(player) then
			send_down(player)
		end
	end,
})

on.death({
	monster = ENERGIZED,
	run = function(event)
		for _, player in ipairs(event.creature:hurt_by()) do
			if player:is_player() then
				player:count_toward("Mageslayer", 2)
			end
		end
		if (world.data(KILLS) or 0) < WORLD_KILLS then
			say("MWAAAHAHAAA!! NO ONE!! NO ONE CAN DEFEAT MEEE!!!")
			world.monster(ENERGIZED, event.position)
			return
		end
		world.set_data(KILLS, nil)
		weak = world.monster(WEAK, event.position)
		say("GNAAAAAHRRRG!! WHAT? WHAT DID YOU DO TO ME!! I... I feel the energies crawling away... from me... DIE!!!")
		for _, player in ipairs(TOP:players()) do
			if not is_worthy(player) then
				send_down(player)
			end
		end
		if weak then
			weak:when("hurt", function(blow)
				if blow.by and blow.by:is_player() then
					blow.by:set_data(MINE, nil)
				end
			end)
		end
	end,
})

on.death({
	monster = WEAK,
	run = function()
		weak = nil
		say("I WILL RETURN!! My death will just be a door to await my homecoming, my physical hull will be... my... argh...")
		world.announce("The remains of the Raging Mage are scattered on the floor of his Tower. The dimensional portal quakes.")
		after(COLLAPSES_AFTER * 1000, function()
			if places.take(PORTAL, GATE) then
				world.announce("With a great bang the dimensional portal in Zao collapsed and with it the connection to the other dimension shattered.")
			end
		end)
	end,
})
