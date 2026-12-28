-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Soul War: the portals below Zarganash, what each of the five places asks
-- for before its shard of Goshnar may be faced, and the reward. What was done
-- in a place is lost as the player leaves it. The rising water is in
-- `soul_war_ebb_and_flow.lua`, the raids of the inferno in
-- `fights/claustrophobic_inferno.lua`.
local goshnar = include("quests/goshnar")
local hunts = include("quests/hunts")
local passages = include("quests/passages")

local LEVEL = 250
local ACCESS, WON, REWARDED = "soul_war.access", "soul_war.won", "soul_war.rewarded"

local function at(place)
	return world.position(place[1], place[2], place[3])
end

--------------------------------------------------- what is done in a place

-- The whole of each place, with where monsters do not go.
local whole = {
	ebb = { 33869, 30991, 33968, 31150, 8, 9 },
	crater = { 33814, 31819, 33907, 31920, 3, 6 },
	wasteland = { 33901, 30986, 33980, 31105, 11, 13 },
	nightmare = { 33877, 31164, 33991, 31241, 9, 13 },
}
local regions = {}
local done = {} -- by place and name of the player

for name, area in pairs(whole) do
	done[name] = {}
	regions[name] = world.region({ areas = { area } })
	regions[name]:on_leave(function(creature)
		if creature:is_player() then
			done[name][creature:name()] = nil
		end
	end)
end

local function progress(name, player)
	local all = done[name]
	all[player:name()] = all[player:name()] or {}
	return all[player:name()]
end

------------------------------------------------------------------ the portals

local portals = {
	{ from = { 33615, 31422, 10 }, to = { 34009, 31014, 9 } }, -- Claustrophobic Inferno
	{ from = { 33618, 31422, 10 }, to = { 33972, 31041, 11 } }, -- Rotten Wasteland
	{ from = { 33621, 31422, 10 }, to = { 33894, 31019, 8 } }, -- Ebb and Flow
	{ from = { 33624, 31422, 10 }, to = { 33858, 31831, 3 } }, -- Furious Crater
	{ from = { 33627, 31422, 10 }, to = { 33887, 31188, 10 } }, -- Mirrored Nightmare
}

for _, portal in ipairs(portals) do
	passages.open({
		position = at(portal.from), to = at(portal.to),
		may = function(player)
			if player:level() < LEVEL then
				return false, ("You need level %d to enter here."):format(LEVEL)
			end
			return player:data(ACCESS) == true, "Your soul does not yet resonate with the frequency required to enter here."
		end,
	})
end

-- Where the last fight waits. The map itself leads on from there.
on.step_in({
	position = at({ 33611, 31430, 10 }),
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		end
		local may, reason = goshnar.may_face_the_last(player)
		if not may then
			player:message(reason)
			player:teleport(step.from)
		end
	end,
})

passages.open({ position = at({ 34022, 31091, 11 }), to = at({ 33685, 31599, 14 }) }) -- to Goshnar's Malice

---------------------------------------------------- the hazardous phantoms

local PHANTOMS = 20

hunts.each({
	monster = "Hazardous Phantom", party = true, within = regions.ebb,
	run = function(player)
		local mine = progress("ebb", player)
		mine.phantoms = math.min(PHANTOMS, (mine.phantoms or 0) + 1)
		player:message(("You killed %d of %d Hazardous Phantoms."):format(mine.phantoms, PHANTOMS))
	end,
})

passages.open({
	position = at({ 33950, 31109, 8 }), to = at({ 33780, 31634, 14 }), -- to Goshnar's Spite
	may = function(player)
		local killed = progress("ebb", player).phantoms or 0
		return killed >= PHANTOMS, ("You killed %d of %d Hazardous Phantoms."):format(killed, PHANTOMS)
	end,
})

------------------------------------------- the apparitions of the mirrors

local APPARITIONS_EACH = 25
local MIRROR, BROKEN_MIRROR, MIRROR_MENDS = 33782, 33783, 30 -- seconds
local SAME_VOCATION = 70 -- percent
local apparitions = { "Sorcerer's Apparition", "Druid's Apparition", "Paladin's Apparition", "Knight's Apparition", "Monk's Apparition" }
local MONKS = { [9] = true, [10] = true }

hunts.each({
	monster = apparitions, party = true, within = regions.nightmare,
	run = function(player, event)
		local mine, name = progress("nightmare", player), event.creature:name()
		mine[name] = math.min(APPARITIONS_EACH, (mine[name] or 0) + 1)
		player:message(("%s: %d of %d."):format(name, mine[name], APPARITIONS_EACH))
	end,
})

passages.open({
	position = at({ 33937, 31217, 11 }), to = at({ 33782, 31665, 14 }), -- to Goshnar's Greed
	may = function(player)
		local mine, lacks = progress("nightmare", player), {}
		for _, name in ipairs(apparitions) do
			if (mine[name] or 0) < APPARITIONS_EACH then
				lacks[#lacks + 1] = ("%s: %d of %d"):format(name, mine[name] or 0, APPARITIONS_EACH)
			end
		end
		return #lacks == 0, "You still have to defeat:\n" .. table.concat(lacks, "\n")
	end,
})

on.use({
	type = MIRROR,
	run = function(use)
		local mirror, player = use.item, use.player
		mirror:become(BROKEN_MIRROR)
		world.monster("Mirror Image", player:free_place(player:position(), 2) or player:position())
		after(MIRROR_MENDS * 1000, function()
			if mirror:exists() and mirror:type() == BROKEN_MIRROR then
				mirror:become(MIRROR)
			end
		end)
	end,
})

-- An image takes the shape of whoever attacks it first, more often than not.
local function own_apparition(player)
	local vocation = player:vocation()
	return MONKS[vocation] and 5 or vocation > 0 and (vocation - 1) % 4 + 1 or math.random(#apparitions)
end

local function show_true_face(image, player)
	local shape = own_apparition(player)
	if math.random(100) > SAME_VOCATION then
		shape = (shape + math.random(#apparitions - 1) - 1) % #apparitions + 1
	end
	image:become(apparitions[shape])
end

for _, place in ipairs(goshnar.places) do
	if place.name == "nightmare" then
		place.region:on_enter(function(creature)
			if creature:is_monster() and creature:name() == "Mirror Image" then
				creature:when("hurt", function(event)
					local by = event.by and (event.by:master() or event.by)
					if by and by:is_player() then
						local image = event.creature
						image:when("hurt", nil)
						after(0, function()
							if image:exists() and by:exists() then
								show_true_face(image, by)
							end
						end)
						return 0
					end
				end)
			end
		end)
	end
end

------------------------------------------------ the shrines of the wasteland

local shrines = {
	[33019] = at({ 33926, 31091, 13 }), [33021] = at({ 33963, 31078, 13 }),
	[33022] = at({ 33970, 30988, 13 }), [33024] = at({ 33970, 31012, 13 }),
}

for kind, place in pairs(shrines) do
	on.use({
		position = place,
		run = function(use)
			local mine = progress("wasteland", use.player)
			if mine[kind] then
				return use.player:message("You have already activated this shrine.")
			end
			mine[kind] = true
			world.effect(place, "holy")
			use.player:message("You have activated this shrine.")
		end,
	})
end

on.use({
	position = at({ 33914, 31032, 12 }), -- to Goshnar's Hatred
	run = function(use)
		local mine = progress("wasteland", use.player)
		for kind in pairs(shrines) do
			if not mine[kind] then
				return use.player:message("You still need to activate all the shrines.")
			end
		end
		use.player:teleport(at({ 33774, 31604, 14 }))
		world.effect(use.player:position(), "teleport")
	end,
})

-------------------------------------------------- the energies of the crater

local ENERGY, ENERGY_STAYS = 34005, 60 -- seconds
-- ASSUMED(15.40): the guides only say that hits make them drop it "at times".
local DROPS = 15 -- percent of the hits
local CHARGED = { "Vibrant Phantom", "Cloak of Terror", "Courage Leech" }
local floors = {
	{ floor = 3, asks = 40, from = { 33889, 31873, 3 }, to = { 33830, 31881, 4 } },
	{ floor = 4, asks = 55, from = { 33829, 31880, 4 }, to = { 33856, 31889, 5 } },
	{ floor = 5, asks = 70, from = { 33856, 31884, 5 }, to = { 33857, 31865, 6 } }, -- to Goshnar's Cruelty
}

on.step_in({
	type = ENERGY,
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		end
		step.item:remove()
		for _, floor in ipairs(floors) do
			if floor.floor == step.position.z then
				local mine = progress("crater", player)
				mine[floor.floor] = math.min(floor.asks, (mine[floor.floor] or 0) + 1)
				world.effect(step.position, "purple energy")
				player:message(mine[floor.floor] == floor.asks and "You are fully charged. The way down is open to you."
					or ("You have collected %d of %d pulsating energies."):format(mine[floor.floor], floor.asks))
			end
		end
	end,
})

for _, floor in ipairs(floors) do
	passages.open({
		position = at(floor.from), to = at(floor.to),
		may = function(player)
			local has = progress("crater", player)[floor.floor] or 0
			return has >= floor.asks, ("You have collected %d of %d pulsating energies."):format(has, floor.asks)
		end,
	})
end

-- The blood of a cloak, by its size: what it does to a player, in percent of the
-- most life it has. The cloaks themselves drink it.
local BLOOD_STAYS = 30
local blood = { [33854] = 20, [34006] = 15, [34007] = 10 }
local sizes = { 33854, 34006, 34007 }

local function bleeds(event)
	if event.damage <= 0 or not event.by then
		return
	end
	local here = event.creature:position()
	local tile = world.tile(here)
	if event.creature:name() == "Cloak of Terror" then
		local there = false
		for _, kind in ipairs(sizes) do
			there = there or tile:item(kind) ~= nil
		end
		if not there then
			local pool = world.create(sizes[math.random(#sizes)], 1, here)
			after(BLOOD_STAYS * 1000, function()
				if pool and pool:exists() then
					pool:remove()
				end
			end)
		end
	end
	if math.random(100) <= DROPS and not tile:item(ENERGY) then
		local energy = world.create(ENERGY, 1, here)
		after(ENERGY_STAYS * 1000, function()
			if energy and energy:exists() then
				energy:remove()
			end
		end)
	end
end

for _, name in ipairs(CHARGED) do
	CHARGED[name] = true
end

regions.crater:on_enter(function(creature)
	if creature:is_monster() and CHARGED[creature:name()] then
		creature:when("hurt", bleeds)
	end
end)

for kind, percent in pairs(blood) do
	on.step_in({
		type = kind,
		run = function(step)
			local creature = step.creature
			if creature:is_player() then
				step.item:remove()
				local most = math.floor(creature:max_health() * percent / 100)
				creature:wound({ element = "energy", from = most, to = most, effect = "energy hit" })
			elseif creature:is_monster() and creature:name() == "Cloak of Terror" then
				step.item:remove()
				creature:heal(math.random(1500, 2000))
			end
		end,
	})
end

------------------------------------------------------------------ the reward

-- Soulcutter to soulbastion and, for monks, soulkamas, soulsoles and soulgarb.
-- ASSUMED(15.40): that the chest got those of the monks as they came.
local REWARDS = {
	50159, 50240, 50254, 34082, 34083, 34084, 34085, 34086, 34087, 34088, 34089, 34090, 34091, 34092, 34093, 34094, 34095, 34096, 34097, 34098, 34099,
}

passages.open({
	position = at({ 33621, 31416, 10 }), to = at({ 33621, 31411, 10 }),
	may = function(player)
		return player:data(WON) == true, "Only warriors who defeated Goshnar's Megalomania can access this area."
	end,
})

on.use({
	position = at({ 33620, 31400, 10 }),
	run = function(use)
		local player = use.player
		if not player:data(WON) then
			return player:message("You need to defeat Goshnar's Megalomania to receive your reward.")
		elseif player:data(REWARDED) then
			return player:message("The chest is empty.")
		end
		local reward = REWARDS[math.random(#REWARDS)]
		if player:hand(reward, 1) then
			player:set_data(REWARDED, true)
			player:message(("You have found a %s."):format(kind(reward, "name")))
		end
	end,
})
