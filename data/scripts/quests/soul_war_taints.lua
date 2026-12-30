-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What Goshnar's Taints do in the places of the Soul War, one after the other:
-- monsters leap at the player, others come for each one that is hit, damage is
-- worse (in the library), monsters refuse to die, and life and mana fade. In
-- exchange everyone may find a bag you desire.
local goshnar = include("quests/goshnar")

local LEAPS, COMES, HEALS = 10, 0.5, 10 -- percent, for the first, second and fourth
local FADES, FADES_EVERY = 10, 5 -- percent of what is left, and seconds, as the client tells
local BAG = 34109

------------------------------------------------- the first: monsters leap

goshnar:leaps({
	chance = function(player) return goshnar:level(player) >= 1 and LEAPS or 0 end,
	may = function(monster, place)
		local name = monster:name()
		return name == place.hunter or place.is_room and name == "Spiteful Spitter"
	end,
	effect = function(place) return place.is_room and "purple energy" or "death area" end,
	run = function(monster, at, place)
		local to = monster:free_place(at, 2, true)
		if to then
			monster:teleport(to)
			world.effect(to, "teleport")
			monster:say(place.leaps)
		end
	end,
})

------------------------------------------ the second: others come to help

local WARNS_FOR, SPARED_FOR = 3, 30 -- seconds
local STAYS, TELLS_BEFORE = 600, 20 -- seconds
local spared = {} -- by number of the player

local function come(place, at)
	local monster = world.monster(place.hunter, at)
	if not monster then
		return
	end
	after((STAYS - TELLS_BEFORE) * 1000, function()
		if monster:exists() then
			monster:say("My time is ticking away.")
		end
	end)
	after(STAYS * 1000, function()
		if monster:exists() then
			world.effect(monster:position(), "poff")
			monster:vanish()
		end
	end)
end

local function strikes(event)
	local player, target = event.creature, event.target
	local place, number = goshnar:place_of(player), player:number()
	if not place or spared[number] or math.random() * 100 >= COMES or not target:is_monster() then
		return
	end
	spared[number] = true
	after(SPARED_FOR * 1000, function() spared[number] = nil end)
	local at = player:free_place(player:position(), 2) or player:position()
	world.effect(at, "teleport")
	player:say(place.comes, at)
	after(WARNS_FOR * 1000, function()
		if target:exists() and target:health() > 0 then
			come(place, at)
		end
	end)
end

function goshnar.changes(player, place, level)
	player:when("strikes", place and level >= 2 and strikes or nil)
end

------------------------------------- the fourth: some heal instead of dying

local function refuses_to_die(event)
	local by = event.by and (event.by:master() or event.by)
	if not by or not by:is_player() or goshnar:level(by) < 4 or math.random() * 100 >= HEALS then
		return
	end
	local monster = event.creature
	monster:set_health(monster:max_health())
	monster:say("Health restored by the mystic powers of Zarganash!")
	return false
end

for _, place in ipairs(goshnar.places) do
	function place.born(monster)
		if not place.is_room or monster:name() == place.hunter then
			monster:when("dying", refuses_to_die)
		end
	end
end

------------------------------------------- the fifth: life and mana fade

goshnar:every(FADES_EVERY, function(_, players)
	for _, player in ipairs(players) do
		if goshnar:level(player) >= 5 then
			player:sap(FADES)
		end
	end
end)

------------------------------------------------------- the bag you desire

-- ASSUMED(15.40): nobody was told the chances, only that each taint adds to
-- them. In percent: of a monster for each taint; and how many times likelier
-- each taint makes it of a boss, and each Megalomania that had none.
local FROM_MONSTERS, FROM_BOSSES, FROM_MEGALOMANIA = 0.003, 0.1, 0.1
local FINAL = "Goshnar's Megalomania"
local WITHOUT = "soul_war.without_bag"

on.death({
	monster = {
		"Brachiodemon", "Infernal Demon", "Infernal Phantom", "Branchy Crawler", "Mould Phantom", "Rotten Golem",
		"Bony Sea Devil", "Capricious Phantom", "Hazardous Phantom", "Turbulent Elemental", "Cloak of Terror",
		"Vibrant Phantom", "Courage Leech", "Many Faces", "Distorted Phantom", "Paladin's Apparition",
		"Knight's Apparition", "Druid's Apparition", "Sorcerer's Apparition", "Monk's Apparition",
	},
	run = function(event)
		for _, player in ipairs(event.creature:hurt_by()) do
			if goshnar:place_of(player) and math.random() * 100 < FROM_MONSTERS * goshnar:level(player) then
				player:give_reward(BAG, 1)
				player:message("You have found a bag you desire. It is in your reward chest.", "loot")
			end
		end
	end,
})

on.spoils({
	monster = goshnar.bosses,
	odds = function(player)
		return { [BAG] = 1 + FROM_BOSSES * goshnar:level(player) }
	end,
})

on.spoils({
	monster = { "Goshnar's Megalomania Blue", "Goshnar's Megalomania Green", FINAL },
	odds = function(player)
		return { [BAG] = 1 + FROM_MEGALOMANIA * (player:data(WITHOUT) or 0) }
	end,
	run = function(player, _, items)
		local found = false
		for _, kind in ipairs(items or {}) do
			found = found or kind == BAG
		end
		player:set_data(WITHOUT, not found and (player:data(WITHOUT) or 0) + 1 or nil)
	end,
})
