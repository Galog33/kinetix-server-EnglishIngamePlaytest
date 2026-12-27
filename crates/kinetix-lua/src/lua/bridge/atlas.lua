-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The map of the Cyclopedia is in the engine. Scripts tell it about raids they
-- bring by themselves, and the quest log follows who discovers it.
local kinetix, parts = ...
local native, classes = kinetix.native, parts.classes
local Player, world = kinetix.members.creature, kinetix.members.world

local atlas = {}

-- What the mission has once every area was discovered.
local ALL_DONE = 100000

-- Shows a raid of a script on the map: `at`, whether it is `running` and, if
-- it is still to come, when it `starts`, in Unix time. Without them, it goes.
function world.show_raid(name, raid)
	if not raid then
		return native.end_map_raid(name)
	end
	native.set_map_raid(name, raid.at.x, raid.at.y, raid.at.z, raid.running == true, raid.starts)
end

-- The name of the part of the map a place is in, and its number.
function world.map_part(at)
	local number, name = native.map_part(at.x, at.y, at.z)
	return name, number
end

-- How many areas of the map the player discovered completely, and how many
-- there are.
function Player:areas_discovered()
	return native.areas_discovered(self), native.map_areas()
end

--------------------------------------------------------- the quest in the log

local function quest()
	local version = Storage.Quest and Storage.Quest.U11_80
	return version and version.MeasuringTibia
end

local function note(player, storage, value, quiet)
	if player:getStorageValue(storage) ~= value then
		QuestLogMessageMuted = quiet
		player:setStorageValue(storage, value)
		QuestLogMessageMuted = nil
	end
end

-- The number of the mission changes with each point, so that who follows it
-- sees it move.
function kinetix.hooks.explored(who, part, found, areas)
	local log = rawget(_G, "Storage") and quest()
	local player = log and classes.old(who)
	if not player then
		return
	end
	note(player, log.TheWideWorld, areas)
	if areas >= native.map_areas() then
		note(player, log.ASpeckOfLand, ALL_DONE)
	elseif part then
		note(player, log.ASpeckOfLand, part * 10 + found, true)
	end
	note(player, log.Questline, 1, true)
end

-- What the two missions say. ASSUMED(15.40): the words.
function atlas.after_library()
	local Old = rawget(_G, "Player")
	function Old:getDiscoveredAreas()
		return native.areas_discovered(self), native.map_areas()
	end

	function Old:getExploringText()
		local log = quest()
		local value = log and self:getStorageValue(log.ASpeckOfLand) or -1
		if value >= ALL_DONE then
			return "You have discovered every subarea of Tibia."
		end
		local name = value > 0 and native.map_part_name(math.floor(value / 10))
		if not name then
			return "Explore a subarea of Tibia to find its points of interest."
		end
		return ("You have found %d points of interest in the subarea %s."):format(value % 10, name)
	end

	function Game.showRaid(name, raid)
		return world.show_raid(name, raid and { at = raid.position, running = raid.running, starts = raid.startsAt })
	end
	classes.own(Old.getDiscoveredAreas)
	classes.own(Old.getExploringText)
	classes.own(Game.showRaid)
end

return atlas
