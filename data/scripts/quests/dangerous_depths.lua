-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Dangerous Depths: the daily tasks of the gnomes, the dwarves and the
-- scouts, the lava that has to be stopped and the crystals of the warzones. The
-- three leaders are NPCs; the bosses are in `../fights/dangerous_depths.lua`.
-- ASSUMED(15.40): as players tell on TibiaWiki; the numbers that nobody tells,
-- such as how long rubble lies around, are ours.
local places, passages = include("quests/places"), include("quests/passages")
local findings, hunts, bosses = include("quests/findings"), include("quests/hunts"), include("bosses")

local at = world.position
local MINUTE, HOUR = 60, 3600
local DEPTHS = "U11_50.DangerousDepths."

local function get(player, name)
	return player:quest(DEPTHS .. name)
end

local function set(player, name, value)
	player:set_quest(DEPTHS .. name, value)
end

local function count(player, name, most)
	local value = math.max(get(player, name), 0)
	if value < most then
		set(player, name, value + 1)
	end
	return value < most
end

local function inside(place, box)
	return place.x >= box[1] and place.y >= box[2] and place.x <= box[3] and place.y <= box[4] and place.z == 14
end

------------------------------------------------------- the ways to the warzones

-- Who has enough points with a faction finds the funnels that feed the lava.
-- Breaking one costs the points and opens a warzone, for eight hours from the
-- first step into it.
local POINTS, POINTS_OF_VETERANS = 15, 10
local STAYS_OPEN = 8 * HOUR
local BIGFOOT = "U9_60.BigfootsBurden."

local function price(player)
	for warzone = 1, 3 do
		if player:quest(("%sWarzone%dAccess"):format(BIGFOOT, warzone)) < 1 then
			return POINTS
		end
	end
	return POINTS_OF_VETERANS
end

local WARZONES = {
	{
		name = "IV", faction = "Gnomes",
		energy = at(33829, 32187, 14), funnels_at = at(33982, 32236, 14),
		energy_back = at(33982, 32234, 14), outside = at(33829, 32186, 14),
		funnels = { at(33993, 32265, 14), at(33947, 32259, 14), at(34027, 32246, 14) },
		portal = at(33827, 32172, 14), to = at(33534, 32184, 15),
		pump = at(33673, 32304, 15), achievement = "Buried the Baron", done = "Bosses.TheBaronFromBelowAchiev",
	},
	{
		name = "V", faction = "Dwarves",
		energy = at(33784, 32205, 14), funnels_at = at(33921, 32401, 14),
		energy_back = at(33921, 32402, 14), outside = at(33782, 32205, 14),
		funnels = { at(33927, 32339, 14), at(33898, 32339, 14), at(33958, 32339, 14) },
		portal = at(33777, 32192, 14), to = at(33208, 32119, 15),
		pump = at(33679, 32310, 15), achievement = "His Days are Counted", done = "Bosses.TheCountOfTheCoreAchiev",
	},
	{
		name = "VI", faction = "Scouts",
		energy = at(33831, 32138, 14), funnels_at = at(34023, 32037, 14),
		energy_back = at(34021, 32037, 14), outside = at(33831, 32141, 14),
		funnels = { at(34033, 32001, 14), at(33982, 31983, 14), at(34002, 31987, 14) },
		portal = at(33829, 32128, 14), to = at(33367, 32307, 15),
		pump = at(33685, 32304, 15), achievement = "Duked It Out", done = "Bosses.TheDukeOfTheDepthsAchiev",
	},
}

for _, warzone in ipairs(WARZONES) do
	local stopped, until_when = "Access.LavaPumpWarzone" .. warzone.name, "Access.TimerWarzone" .. warzone.name
	warzone.points, warzone.stopped = warzone.faction .. ".Points", stopped
	passages.open({
		position = warzone.energy, to = warzone.funnels_at,
		may = function(player)
			return get(player, warzone.points) >= price(player), "You can not use this portal yet."
		end,
	})
	passages.open({ position = warzone.energy_back, to = warzone.outside })
	passages.open({
		position = warzone.portal, to = warzone.to,
		may = function(player)
			return get(player, until_when) > time() or get(player, stopped) >= 1,
				"You cannot enter this warzone. The enemy still pumps lava into this area. Find a way to stop the pumps!"
		end,
		passed = function(player)
			if get(player, until_when) > time() then
				return player:message("Entering the warzone.")
			end
			set(player, stopped, 0)
			set(player, until_when, time() + STAYS_OPEN)
			player:message("Entering the warzone (you can enter freely for 8 hours from now).")
		end,
	})
end

-- The funnels, and those of the bosses, that are left once one has fallen.
local FUNNEL, BROKEN_FUNNEL, FUNNEL_BACK = 27501, 27502, MINUTE

local function breaks(funnel)
	local place = funnel:position()
	funnel:become(BROKEN_FUNNEL)
	bosses.strike(bosses.square(place, 1), "fire area", nil)
	after(FUNNEL_BACK * 1000, function() places.change(BROKEN_FUNNEL, FUNNEL, place) end)
end

local function stop_lava(player, funnel, warzone)
	if get(player, warzone.stopped) >= 1 then
		return player:message(("You have already stopped the lava stream. Zone %s is accessible for you."):format(warzone.name))
	end
	local costs, points = price(player), get(player, warzone.points)
	if points < costs then
		return player:message("You have not yet proven your worth to the alliance.")
	end
	set(player, warzone.points, points - costs)
	set(player, warzone.stopped, 1)
	player:say(("With the pump destroyed, the lava stream has been stopped. Zone %s is accessible now!"):format(warzone.name))
	breaks(funnel)
end

local function wreck_pump(player, funnel, warzone)
	breaks(funnel)
	if get(player, warzone.done) < 1 then
		set(player, warzone.done, 1)
		player:achieve(warzone.achievement)
	end
	for _, other in ipairs(WARZONES) do
		if get(player, other.done) < 1 then
			return
		end
	end
	if get(player, "Bosses.LastAchievement") < 1 then
		set(player, "Bosses.LastAchievement", 1)
		player:achieve("Death in the Depths")
	end
end

on.use({
	type = FUNNEL,
	run = function(use)
		local place = use.item:position()
		for _, warzone in ipairs(WARZONES) do
			if warzone.pump == place then
				return wreck_pump(use.player, use.item, warzone)
			end
			for _, funnel in ipairs(warzone.funnels) do
				if funnel == place then
					return stop_lava(use.player, use.item, warzone)
				end
			end
		end
		return false
	end,
})

-- Some of the lava can be walked on, at a price.
on.step_in({
	type = 22675,
	run = function(step)
		local who = step.creature
		if who:is_player() or who:master() then
			who:wound({ element = "fire", from = 500, effect = "fire attack" })
		end
	end,
})

------------------------------------------------------------------ the crystals

-- The larger the crystal, the more often it gives a fragment.
local FRAGMENT, GROWS_BACK = 27713, 5 * MINUTE
local GIVES = { [27503] = 90, [27505] = 50, [27507] = 30 } -- percent
local FIRST, SIZES = 57350, { "MediumCrystal1", "BigCrystal1", "BigCrystal2", "MediumCrystal2", "SmallCrystal1", "SmallCrystal2" }
local SIZES_V = { "BigCrystal1", "MediumCrystal1", "BigCrystal2", "MediumCrystal2", "SmallCrystal1", "SmallCrystal2" }

for index, warzone in ipairs({ "WarzoneVI", "WarzoneV", "WarzoneIV" }) do
	for number, size in ipairs(warzone == "WarzoneVI" and SIZES or SIZES_V) do
		local mined = ("Crystals.%s.%s"):format(warzone, size)
		on.use({
			action_id = FIRST + (index - 1) * 6 + number - 1,
			run = function(use)
				local player, chance = use.player, GIVES[use.item:type()]
				if not chance then
					return false
				elseif get(player, mined) > time() then
					return player:message("You have harvested this crystal not long ago.")
				elseif math.random(100) > chance then
					player:message("The crystal shatters in your hands.")
				else
					local given, reason = player:give(FRAGMENT)
					if not given then
						return player:refuse(reason)
					end
				end
				set(player, mined, time() + GROWS_BACK)
				world.effect(use.item:position(), "hit area")
			end,
		})
	end
end

-------------------------------------------------------- the tasks of the gnomes

findings.add({
	unique_id = 57236, quest = DEPTHS .. "Gnomes.GnomeChartChest", from = 1, to = 2,
	gives = { { 27307, 1 } }, found = "You have found a gnome trignometre.", empty = "It is empty.",
})
findings.add({
	unique_id = 57235, quest = DEPTHS .. "Gnomes.GnomeChartPaper", from = 1, to = 2,
	gives = { { 27308, 1 } }, found = "You have found a gnome chart.", empty = "You have already taken a chart.",
})

-- Something to use at certain places, each of them once.
local function survey(given)
	on.use({
		type = given.type,
		run = function(use)
			local player = use.player
			if get(player, given.quest) ~= 1 then
				return false
			end
			for name, spot in pairs(given.spots) do
				if inside(player:position(), spot) and get(player, "Gnomes." .. name) < 1 then
					set(player, "Gnomes." .. name, 1)
					count(player, given.count, 100)
					player:message(spot.says or given.says)
					world.effect(player:position(), "hit area")
					return
				end
			end
			return false
		end,
	})
end

survey({
	type = 27307, quest = "Gnomes.Measurements", count = "Gnomes.LocationCount",
	says = "You probed the location successfully.",
	spots = {
		LocationA = { 33921, 32141, 33926, 32146 }, LocationB = { 33965, 32139, 33975, 32149 },
		LocationC = { 33911, 32176, 33914, 32180 }, LocationD = { 33947, 32206, 33952, 32209 },
		LocationE = { 33877, 32173, 33881, 32179 },
	},
})

local CHARTED = "You charted the location and dimensions of a strange structure, %s."
survey({
	type = 27308, quest = "Gnomes.Charting", count = "Gnomes.ChartingCount",
	spots = {
		OldGate = { 33978, 32177, 33982, 32177, says = CHARTED:format("an ancient gate") },
		LostRuin = { 33946, 32161, 33951, 32163, says = CHARTED:format("a small ruin") },
		TheGaze = { 33962, 32139, 33976, 32148, says = CHARTED:format("resembling a stone face") },
		Outpost = { 33865, 32008, 33875, 32021, says = CHARTED:format("an outpost") },
		Bastion = { 33923, 31983, 33942, 31998, says = CHARTED:format("a bastion") },
		BrokenTower = { 33859, 32358, 33867, 32363, says = CHARTED:format("a broken tower") },
	},
})

-- Lost gnomes and their animals follow the players, or run from them, along the
-- old trail to where they are safe.
local ESCORT_REACH = 5

local function escorts(who)
	local near = {}
	for _, creature in ipairs(world.around(who:position(), ESCORT_REACH)) do
		if creature:is_player() then
			near[#near + 1] = creature
		end
	end
	return near
end

local function arrive(who, quest, on_task, counter, most)
	for _, player in ipairs(escorts(who)) do
		if get(player, quest) == on_task and count(player, counter, most) then
			player:message("Your escort has ended.")
		end
	end
	world.effect(who:position(), "poff")
	who:vanish()
end

on.step_in({
	action_id = 57241,
	run = function(step)
		if step.creature:is_player() and get(step.creature, "Gnomes.Ordnance") == 1 then
			set(step.creature, "Gnomes.Ordnance", 2)
			step.creature:message("You started an escort, get everyone to safety!")
		end
	end,
})

on.step_in({
	action_id = 57242,
	run = function(step)
		local name = step.creature:is_monster() and step.creature:name()
		if name == "Lost Gnome" then
			arrive(step.creature, "Gnomes.Ordnance", 2, "Gnomes.GnomesCount", 5)
		elseif name == "Gnome Pack Crawler" then
			arrive(step.creature, "Gnomes.Ordnance", 2, "Gnomes.CrawlersCount", 3)
		end
	end,
})

-- The gnomes make stones fall in some of the corridors.
local STONES_FALL, STONES_REACH = 25, 6 -- percent, and how far

on.step_in({
	action_id = 57240,
	run = function(step)
		local who = step.creature
		if who:is_monster() and who:name() == "Lost Gnome" and math.random(100) <= STONES_FALL then
			bosses.strike(bosses.circle(step.position, STONES_REACH), "stones", { element = "physical", from = 1500 })
		end
	end,
})

------------------------------------------------------- the tasks of the dwarves

-- The Lost only count where none of their homes is near.
local HOME, HOME_REACH = "Makeshift Home", 10
local LOST = world.region({ areas = { { 33768, 32227, 33851, 32352, 14 } } })

hunts.each({
	monster = "Lost Exile", party = true, within = LOST,
	run = function(player, event)
		if get(player, "Dwarves.Home") ~= 1 then
			return
		end
		for _, near in ipairs(world.around(event.position, HOME_REACH)) do
			if near:is_monster() and near:name() == HOME then
				return
			end
		end
		count(player, "Dwarves.LostExiles", 20)
	end,
})

hunts.each({
	monster = { "Deepworm", "Diremaw" }, party = true,
	run = function(player)
		if get(player, "Dwarves.Subterranean") == 1 then
			count(player, "Dwarves.Organisms", 50)
		end
	end,
})

-- Beneath what is left of a home someone may be hiding.
local RUBBLE, RUBBLE_LIES, HIDES, PRISONER_WAITS = 398, 2 * MINUTE, 25, 5 * MINUTE
local PRISONER = "Captured Dwarf"

on.death({
	monster = HOME,
	run = function(event)
		local left = world.create(RUBBLE, 1, event.position)
		if left then
			left:set_attribute("action_id", 57233)
			after(RUBBLE_LIES * 1000, function()
				if left:exists() then
					left:remove()
				end
			end)
		end
	end,
})

on.use({
	action_id = 57233,
	run = function(use)
		local player, place = use.player, use.item:position()
		if use.item:type() ~= RUBBLE or get(player, "Dwarves.Home") ~= 1 or get(player, "Dwarves.Prisoners") >= 3 then
			return false
		end
		use.item:remove()
		world.effect(place, "poff")
		if math.random(100) > HIDES then
			return player:message("You find nothing of interest beneath the rubble.")
		end
		local prisoner = world.monster(PRISONER, place)
		if prisoner then
			prisoner:when("hurt", function() return 0 end)
			player:message("You started an escort, get your prisoner to the dwarf outpost!")
			after(PRISONER_WAITS * 1000, function()
				if prisoner:exists() then
					world.effect(prisoner:position(), "poff")
					prisoner:vanish()
				end
			end)
		end
	end,
})

on.step_in({
	action_id = 57231,
	run = function(step)
		if step.creature:is_monster() and step.creature:name() == PRISONER then
			arrive(step.creature, "Dwarves.Home", 1, "Dwarves.Prisoners", 3)
		end
	end,
})

-------------------------------------------------------- the tasks of the scouts

-- A barrel out of the depot, to be dragged to where the growth is and lit.
local DEPOT, BARREL, LIT_BARREL = at(33838, 32077, 14), 27491, 27492
local BARREL_WAITS, BURNS_FOR, SEEN_REACH, BLAST_REACH = 5 * MINUTE, 5, 6, 2
local GROWTH = {
	FirstBarrel = { 33877, 32060, 33888, 32068 }, SecondBarrel = { 33906, 32026, 33916, 32037 },
	ThirdBarrel = { 33865, 32009, 33874, 32020 }, FourthBarrel = { 33837, 31984, 33852, 31991 },
	FifthBarrel = { 33923, 31982, 33942, 31998 },
}
local barrels = {} -- by name of who took it out

on.use({
	action_id = 57234,
	run = function(use)
		local player, lever = use.player, use.item
		if lever:type() ~= places.LEVER and lever:type() ~= places.PULLED then
			return false
		end
		lever:become(lever:type() == places.LEVER and places.PULLED or places.LEVER)
		local name, old = player:name(), barrels[player:name()]
		if get(player, "Scouts.Growth") ~= 1 or get(player, "Scouts.BarrelCount") >= 5 or old and old:exists() then
			return
		end
		local barrel = world.create(BARREL, 1, DEPOT)
		barrels[name] = barrel
		after(BARREL_WAITS * 1000, function()
			if barrels[name] == barrel then
				barrels[name] = nil
			end
			if barrel and barrel:exists() and barrel:type() == BARREL then
				barrel:remove()
			end
		end)
	end,
})

local function explode(barrel, player)
	local place = barrel:exists() and barrel:position()
	if not place then
		return
	end
	barrel:remove()
	bosses.strike(bosses.square(place, SEEN_REACH), "fire area", nil)
	bosses.strike(bosses.circle(place, BLAST_REACH), "fire area", { element = "fire", from = 1000 })
	if not player:exists() then
		return
	end
	player:say("KABOOM!!", place)
	for name, room in pairs(GROWTH) do
		if inside(place, room) and get(player, "Scouts." .. name) < 1 and get(player, "Scouts.Growth") == 1 then
			set(player, "Scouts." .. name, 1)
			count(player, "Scouts.BarrelCount", 5)
		end
	end
end

on.use({
	type = BARREL,
	run = function(use)
		local barrel, player = use.item, use.player
		if not barrel:become(LIT_BARREL) then
			return false
		end
		player:say("Tsssss...!", barrel:position())
		after(BURNS_FOR * 1000, function() explode(barrel, player) end)
	end,
})

findings.add({
	unique_id = 57234, quest = DEPTHS .. "Scouts.GnomishChest", from = 1, to = 2,
	gives = { { 27498, 1 } }, found = "You have found gnomish pesticides.", empty = "It is empty.",
})

-- Only corpses that are half-decayed have eggs in them, and at times a parent.
local PESTICIDES, HALF_DECAYED, NEUTRALISED, PARENT_COMES = 27498, 27495, 27496, 50 -- percent
local OTHER_CORPSES = { [27494] = true, [27496] = true, [27497] = true }

on.use({
	type = PESTICIDES,
	run = function(use)
		local player, corpse = use.player, use.target
		if not corpse or not corpse:is_item() then
			return false
		elseif OTHER_CORPSES[corpse:type()] then
			return player:message("Only half-decayed diremaw corpses can be neutralised with these pesticides.")
		elseif corpse:type() ~= HALF_DECAYED or get(player, "Scouts.Diremaw") ~= 1 then
			return false
		elseif count(player, "Scouts.DiremawsCount", 20) then
			local place = corpse:position()
			world.effect(place, "poison area")
			corpse:become(NEUTRALISED)
			if math.random(100) <= PARENT_COMES then
				world.monster("Diremaw", place)
			end
		end
	end,
})
