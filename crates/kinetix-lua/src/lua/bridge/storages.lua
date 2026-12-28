-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Names of storages that scripts of Canary use and nobody there defines: the
-- others who take part in the same quest know them by another name, or the
-- number is missing altogether. Without them the quest stops where they are.
local kinetix, parts = ...
local storages = {}

-- Far from the numbers of Canary, which end below 100,000.
local FIRST = 900000000

function storages.after_library()
	local all, world = rawget(_G, "Storage"), rawget(_G, "GlobalStorage")
	if not all or not world then
		return
	end
	local next_number = FIRST
	-- Puts a value where the path says, unless something is there already. The
	-- numbers are given in order, so new ones go to the end.
	local function define(root, path, value)
		if value == nil then
			value = next_number
			next_number = next_number + 1
		end
		local at, last = root, nil
		for part in path:gmatch("[^.]+") do
			if last then
				at[last] = at[last] or {}
				at = at[last]
			end
			last = part
		end
		if at[last] == nil then
			at[last] = value
		end
	end
	local function known(path)
		local at = all
		for part in path:gmatch("[^.]+") do
			at = type(at) == "table" and at[part] or nil
		end
		-- Zero is nothing to anyone, and does not shift the new numbers.
		return at or 0
	end

	-- Hero of Rathleton: the pipes open the teleports by one name and the
	-- teleports ask by another.
	for gate = 1, 3 do
		define(world, "HeroRathleton.AccessTeleport" .. gate, known("HeroRathleton.AccessTeleport" .. gate))
	end
	define(world, "HeroRathleton.DeepTerrorRunning", world.HeroRathleton and world.HeroRathleton.DeepRunning or 0)
	define(all, "HeroRathleton.FastWay", world.HeroRathleton and world.HeroRathleton.FastWay or 0)
	define(world, "FerumbrasAscendant.Habitats", known("Quest.U10_90.FerumbrasAscension.Habitats"))
	define(all, "TheIceIslands.Questline", known("Quest.U8_0.TheIceIslands.Questline"))
	define(all, "OutfitQuest.GoldenOutfit", known("Quest.U12_15.GoldenOutfits"))

	define(world, "TheDreamCourts.FacelessBane.Deaths")
	define(world, "TheDreamCourts.FacelessBane.StepsOn")
	define(world, "TheDreamCourts.FacelessBane.ResetSteps")
	define(all, "Quest.U9_60.BigfootsBurden.NeedsBeer")
	define(all, "Quest.U7_8.DruidOutfits.DefaultStart")
	define(all, "BloodHerbQuest")
	define(all, "Quest.U5_0.Dragonfetish", known("Dragonfetish"))
end

local numbers = {} -- by the name of a quest

local function number_of(name)
	local number = numbers[name]
	if not number then
		number = Storage.Quest
		for part in tostring(name):gmatch("[^.]+") do
			number = type(number) == "table" and (number[part] or number[tonumber(part)]) or nil
		end
		if type(number) ~= "number" then
			error(("there is no quest '%s'"):format(tostring(name)), 4)
		end
		numbers[name] = number
	end
	return number
end

storages.number_of = number_of

-- Asked by the scripts of this server, which know quests by name.
function kinetix.hooks.quest(who, name)
	return math.max(0, parts.classes.old(who):getStorageValue(number_of(name)))
end

function kinetix.hooks.has_begun(who, name)
	return parts.classes.old(who):getStorageValue(number_of(name)) ~= -1
end

function kinetix.hooks.set_quest(who, name, value)
	return parts.classes.old(who):setStorageValue(number_of(name), value)
end

function kinetix.hooks.disguise(who, monster, seconds)
	-- Defined by the library of Canary.
	return parts.classes.old(who):setMonsterOutfit(monster, seconds * 1000)
end

return storages
