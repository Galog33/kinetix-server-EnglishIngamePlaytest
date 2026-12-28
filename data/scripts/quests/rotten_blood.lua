-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Rotten Blood: what opens the pool of blood, the ways between its places,
-- and the rotten charges each of the four areas asks for before its boss may be
-- faced. The fights are in `fights/rotten_blood.lua`, the taints in
-- `rotten_blood_taints.lua`.
local bakragore = include("quests/bakragore")
local passages = include("quests/passages")

local LEVEL = 250
-- How far each player is: 1 sent by Torkada, 2 and 3 a tear is given, 4 the
-- pool is open, 5 the Bloodshade beyond it was heard.
local ACCESS = "rotten_blood.access"
local at = world.position

local function access(player)
	return player:data(ACCESS) or 0
end

---------------------------------------------------- the sacrifice and the pool

local TEARS, PLATE = 32594, 43891

on.use({
	type = PLATE,
	run = function(use)
		local player, stage = use.player, access(use.player)
		if stage >= 4 then
			return player:message("You already have access.")
		elseif stage == 0 then
			return player:message("Nothing happens. Perhaps the inquisition knows more about this place.")
		elseif player:carries(TEARS) < 1 then
			return player:message("Find the keeper of the sanguine tears and offer his life fluids to the sanguine master of this realm.")
		elseif stage == 1 then
			player:set_data(ACCESS, 2)
			return player:message("Reinforce your sacrifice for a blooded tear to the sanguine master of this realm to seal this trade.")
		elseif not player:take(TEARS, 1) then
			return
		end
		player:set_data(ACCESS, stage + 1)
		world.effect(use.item:position(), "blood")
		player:message(stage == 2 and "Your sacrifice has been accepted by the sanguine master of this realm."
			or "Your sacrifices have been accepted by the sanguine master of this realm. Go forth and bedew your root with the waters of life.")
	end,
})

local OUTSIDE, INSIDE = at(32955, 32398, 9), at(34070, 31975, 14)
local HURTS = 20 -- percent of the life that is left

on.step_in({
	position = at(32953, 32398, 9),
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		elseif player:level() < LEVEL then
			player:message(("You need at least level %d to enter."):format(LEVEL))
			return player:teleport(OUTSIDE)
		elseif access(player) < 4 then
			player:message("Your offerings to the sanguine master of this realm have been insufficient. You can not pass.")
			player:teleport(OUTSIDE)
			return player:hurt(math.floor(player:health() * HURTS / 100))
		end
		player:teleport(INSIDE)
		world.effect(INSIDE, "teleport")
	end,
})

passages.open({ position = at(34070, 31974, 14), to = OUTSIDE })

------------------------------------------------------------------- the charges

-- One comes by itself every twenty seconds, and some of what is found there
-- brings more of them. The fight spends them.
local FULL, COMES_EVERY = 100, 20
local CHARGES, PICTURE = "rotten_blood.charges.", "arrow up"

local function show(player, place)
	local count = place and place.boss and (player:data(CHARGES .. place.name) or 0) or 0
	player:set_icon("rotten_blood.charges", count > 0 and PICTURE or nil, count)
end

local function charge(player, place, count)
	local had = player:data(CHARGES .. place.name) or 0
	if had >= FULL then
		return
	end
	local has = math.min(FULL, had + count)
	player:set_data(CHARGES .. place.name, has)
	show(player, place)
	if has == FULL then
		player:message(("You are fully charged. %s can be faced now."):format(place.boss))
	end
end

function bakragore.has_charges(player, boss)
	for _, place in ipairs(bakragore.places) do
		if place.boss == boss then
			local has = player:data(CHARGES .. place.name) or 0
			return has >= FULL, ("You need %d rotten charges to face %s and have %d."):format(FULL, boss, has)
		end
	end
end

function bakragore.spend_charges(player, boss)
	for _, place in ipairs(bakragore.places) do
		if place.boss == boss then
			player:set_data(CHARGES .. place.name, nil)
		end
	end
end

function bakragore.changes(player, place)
	show(player, place)
end

bakragore:every(COMES_EVERY, function(place, players)
	for _, player in ipairs(players) do
		if place.boss then
			charge(player, place, 1)
		end
	end
end)

-- The area a player is in, if it is one of these.
local function area_of(player, ...)
	local place = bakragore:place_of(player)
	for _, name in ipairs({ ... }) do
		if place and place.name == name then
			return place
		end
	end
end

-- Reservoirs and obelisks: five in each area, each of them once in ten minutes
-- for the same player.
local MANY, AGAIN_AFTER, MENDS_AFTER = 15, 600, 10
local used = {} -- by name of the player and place

local function great_one(kind, broken, ...)
	local areas = { ... }
	on.use({
		type = kind,
		run = function(use)
			local player, item = use.player, use.item
			local place = area_of(player, unpack(areas))
			if not place then
				return false
			end
			local key = player:name() .. tostring(item:position())
			if used[key] then
				return player:message("You have to wait a while before you can use this again.")
			end
			used[key] = true
			after(AGAIN_AFTER * 1000, function() used[key] = nil end)
			charge(player, place, MANY)
			world.effect(item:position(), "purple energy")
			if broken then
				item:become(broken)
				after(MENDS_AFTER * 1000, function()
					if item:exists() and item:type() == broken then
						item:become(kind)
					end
				end)
			end
		end,
	})
end

for kind = 43786, 43790 do
	great_one(kind, nil, "roots", "putrefactory")
end
for kind = 43792, 43800, 2 do
	great_one(kind, kind + 1, "pillars", "core")
end

-- What monsters leave and works on something of their area: { area, on what,
-- charges, percent it works, percent it is used up }.
local function range(first, last, list)
	list = list or {}
	for kind = first, last do
		list[kind] = true
	end
	return list
end

local pools = range(18615, 18620)
local finds = {
	[43778] = { area = "roots", on = range(43745, 43745), count = 1 }, -- organic acid, on small spore reservoirs
	[43779] = { area = "core", on = pools, count = 1 }, -- unstable darklight matter, on pools of blood
	[43780] = { area = "core", on = pools, count = 3 }, -- yellow darklight matter
	-- ASSUMED(15.40): which pillars they are.
	[43781] = { area = "pillars", on = range(43783, 43784, range(43516, 43516)), count = 1 }, -- darklight obsidian axe
	-- ASSUMED(15.40): that dead lichen is this floor, and how often the
	-- gobbler eats it and breaks.
	[43782] = { area = "putrefactory", on = range(15022, 15039), count = 1, works = 50, breaks = 50 }, -- lichen gobbler
}

for kind, find in pairs(finds) do
	on.use({
		type = kind, far = true,
		run = function(use)
			local player, target = use.player, use.target
			local place = area_of(player, find.area)
			if not place or not target or not target:is_item() or not find.on[target:type()] then
				return false
			end
			local there = target:position()
			if math.random(100) <= (find.breaks or 100) then
				use.item:remove(1)
			end
			if math.random(100) > (find.works or 100) then
				return world.effect(there, "poff")
			end
			world.effect(there, "purple energy")
			charge(player, place, find.count)
		end,
	})
end

---------------------------------------------------------------------- the ways

local function may_pass(player)
	return access(player) >= 5, "You should pay respect to the Bloodshade guarding this realm before entering."
end

-- `boss` for those that lead to where its lever is.
local ways = {
	{ at(34092, 31978, 14), at(33842, 31651, 13) }, -- the Jaded Roots
	{ at(33842, 31650, 13), at(34092, 31979, 14) },
	{ at(33905, 31693, 15), at(32971, 32368, 15), boss = "Murcion" },
	{ at(34093, 32009, 14), at(33809, 31815, 13) }, -- the Gloom Pillars
	{ at(33809, 31814, 13), at(34092, 32009, 14) },
	{ at(33902, 31881, 15), at(33071, 32370, 15), boss = "Chagorz" },
	{ at(34120, 31978, 14), at(34101, 31678, 13) }, -- the Putrefactory
	{ at(34101, 31677, 13), at(34119, 31979, 14) },
	{ at(34065, 31716, 15), at(32971, 32336, 15), boss = "Ichgahal" },
	{ at(34117, 32010, 15), at(34119, 31876, 14) }, -- the Darklight Core
	{ at(34119, 31875, 14), at(34118, 32010, 15) },
	{ at(34002, 31820, 15), at(33071, 32336, 15), boss = "Vemiath" },
	{ at(33069, 32405, 15), at(34106, 32052, 13) }, -- out of where Bakragore waits
	{ at(34106, 32054, 13), at(33071, 32403, 15), last = true },
}

for _, way in ipairs(ways) do
	on.use({
		position = way[1],
		run = function(use)
			local player = use.player
			local may, reason = may_pass(player)
			if may and way.boss then
				may, reason = bakragore.has_charges(player, way.boss)
			elseif may and way.last then
				may, reason = bakragore.may_face_the_last(player)
				if player:level() < LEVEL then
					may, reason = false, ("You need at least level %d to enter."):format(LEVEL)
				end
			end
			if not may then
				return player:message(reason)
			end
			player:teleport(way[2])
			world.effect(way[2], "teleport")
		end,
	})
end

----------------------------------------------- the totems of the Jaded Roots

-- As something dies there, a totem may rise from it: four rings go out of it,
-- one after the other and each a tile farther.
-- ASSUMED(15.40): how often it rises, and how fast the rings go.
local bosses = include("bosses")
local RISES, RINGS, RING_EVERY = 5, 4, 1000 -- percent; rings; milliseconds
local RING_TAKES = 25 -- percent of all the life

-- Takes a part of all the life of the players on some places.
local function strike_share(places, effect, element, percent)
	bosses.strike(places, effect)
	for _, place in ipairs(places) do
		local tile = world.tile(place)
		for _, creature in ipairs(tile and tile:creatures() or {}) do
			if creature:is_player() then
				local amount = math.floor(creature:max_health() * percent / 100)
				creature:wound({ element = element, from = amount, to = amount })
			end
		end
	end
end

on.death({
	monster = { "Bloated Man-Maggot", "Mycobiontic Beetle", "Oozing Corpus", "Sopping Corpus" },
	run = function(event)
		local middle = event.creature:position()
		if math.random(100) > RISES or not bakragore.places[1].region:contains(middle) then
			return
		end
		world.effect(middle, "small clouds")
		for ring = 1, RINGS do
			after(ring * RING_EVERY, function()
				strike_share(bosses.ring(middle, ring), "death area", "death", RING_TAKES)
				world.effect(middle, "small clouds")
			end)
		end
	end,
})

--------------------------------------- the dark energy of the Gloom Pillars

-- ASSUMED(15.40): how fast it is absorbed is not told.
local ABSORBS_EVERY, ABSORBS = 2, 2
local MOST, FIRST_JUMP, JUMP, REACHES = 100, 3, 6, 5
local TOUGH = { base = 2250, grows = 1.37 } -- paladins, knights and monks
local FRAIL = { base = 900, grows = 1.90 }
local frail = { [1] = true, [2] = true, [5] = true, [6] = true }
local dark = {} -- by number of the player

local function set_dark(player, amount)
	dark[player:number()] = amount > 0 and amount or nil
	player:set_icon("rotten_blood.dark", amount > 0 and "white cross" or nil, amount)
end

local function discharge(player, players)
	local kind = frail[player:vocation()] and FRAIL or TOUGH
	local here, reach, hit, damage = player, 0, {}, kind.base
	for number = 1, REACHES do
		local amount = math.floor(damage)
		hit[here:number()] = true
		here:wound({ element = "energy", from = amount, to = amount, effect = "energy area" })
		damage, reach = damage * kind.grows, number == 1 and FIRST_JUMP or JUMP
		local nearest, least
		for _, other in ipairs(players) do
			local far = other:exists() and not hit[other:number()] and here:position():distance(other:position())
			if far and far <= reach and (not least or far < least) then
				nearest, least = other, far
			end
		end
		if not nearest then
			return
		end
		here = nearest
	end
end

bakragore:every(ABSORBS_EVERY, function(place, players)
	if place.name ~= "pillars" then
		return
	end
	for _, player in ipairs(players) do
		local has = math.min(MOST, (dark[player:number()] or 0) + ABSORBS)
		if has == MOST then
			has = 0
			discharge(player, players)
		end
		set_dark(player, has)
	end
end)

bakragore.places[3].region:on_leave(function(creature)
	if creature:is_player() then
		set_dark(creature, 0)
	end
end)

------------------------------------------------ the outfit of who defeated it

-- Also for whoever was away as Bakragore fell.
local WON = "rotten_blood.won"

function bakragore.reward(player)
	if not player:data(WON) then
		player:set_data(WON, true)
		player:receive_outfits("Decaying Defender", 1)
		player:message("Congratulations! You have won a Decaying Defender Outfit.")
	end
end
