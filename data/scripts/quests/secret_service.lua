-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Secret Service: the missions of the TBI, the AVIN and the CGB.
local quests, places, hunts = include("tools/quests"), include("quests/places"), include("quests/hunts")
local at = world.position

local SERVICE = "U8_1.SecretService."

-- What the parcels of the three agencies have inside.
local tools = { [897] = 9598, [898] = 9596, [899] = 9594 }
for parcel, tool in pairs(tools) do
	on.use({
		type = parcel,
		run = function(use)
			if use.item:remove(1) then
				use.player:hand(tool)
				use.player:say("You've found a useful little tool for secret agents in the parcel.")
			end
		end,
	})
end

-- Those who wait for who steps somewhere in one of the missions.
local function ambush(mission, tiles, monster, places_of_them)
	on.step_in({
		position = tiles,
		run = function(step)
			local player = step.creature
			if not player:is_player() or player:quest(SERVICE .. mission) ~= 1 then
				return
			end
			player:set_quest(SERVICE .. mission, 2)
			for _, place in ipairs(places_of_them) do
				world.monster(monster, place)
			end
		end,
	})
end

--------------------------------------------------------------------- the TBI

quests.want("fire_bug", {
	action_id = { 12550, 12551 },
	run = function(use)
		local mission = SERVICE .. "TBIMission01"
		if use.player:quest(mission) ~= 1 then
			return false
		end
		if include("tools/common").strikes_fire(use) then
			world.create(2118, 1, at(32893, 32012, 6))
			use.player:set_quest(mission, 2)
		end
	end,
})

ambush("TBIMission03", at(32640, 32735, 7), "Pirate Buccaneer", { at(32641, 32733, 7), at(32642, 32733, 7) })

-- Mission 5: a ring left as evidence.
local RING, drawer = 349, at(32020, 31439, 1)

on.use({
	type = RING,
	run = function(use)
		local player, mission = use.player, SERVICE .. "TBIMission05"
		if use.at ~= drawer or player:quest(mission) ~= 1 or not use.item:remove(1) then
			return false
		end
		player:set_quest(mission, 2)
		player:say("You have placed the false evidence!")
	end,
})

-- Mission 6: an amazon breaks a cask of beer in front of witnesses.
local KIT, DISGUISED_FOR = 397, 20
local AMAZON, COLOURS = 137, { 113, 120, 114, 132 }

on.use({
	type = KIT,
	run = function(use)
		if use.item:remove(1) then
			use.player:disguise_as(AMAZON, DISGUISED_FOR, COLOURS)
			use.player:say("You disguise yourself as a beautiful amazon!")
		end
	end,
})

quests.want("crowbar", {
	action_id = 12566,
	run = function(use)
		local player, mission = use.player, SERVICE .. "TBIMission06"
		if player:quest(mission) ~= 1 or player:look() ~= AMAZON then
			return false
		end
		player:set_quest(mission, 2)
		local witness = at(32204, 31157, 8)
		world.monster("Barbarian Skullhunter", witness)
		player:say("Nooooo! What have you done??", witness)
		world.monster("Barbarian Skullhunter", witness:offset(0, -1))
	end,
})

-------------------------------------------------------------------- the AVIN

ambush("AVINMission03", { at(32328, 31802, 8), at(32328, 31803, 8) }, "Amazon", {
	at(32326, 31803, 8), at(32330, 31803, 8),
})

hunts.advance({ monster = "Black Knight", quest = SERVICE .. "AVINMission04", from = 1, to = 2 })

--------------------------------------------------------------------- the CGB

-- Mission 3: bugs that eat the wall of a shipyard.
local BUGS, TRAIL, STAY_FOR, door = 350, 1069, 10 * 60, at(32908, 32112, 7)

on.use({
	type = BUGS,
	run = function(use)
		local player, mission = use.player, SERVICE .. "CGBMission03"
		if use.at ~= door or player:quest(mission) ~= 1 or not use.item:remove(1) then
			return false
		end
		player:set_quest(mission, 2)
		player:say("The bugs are at work!")
		for step = 1, 4 do
			local trail = door:offset(step, 0)
			if not places.find(TRAIL, trail) and places.put(TRAIL, trail) then
				after(STAY_FOR * 1000, function()
					places.take(TRAIL, trail)
				end)
			end
		end
	end,
})

--------------------------------------------------------- the mad technomancer

-- The lever wakes up his guards, who do not come twice.
local guards = {
	["Dwarf Henchman"] = {
		{ 32570, 31858 }, { 32573, 31861 }, { 32562, 31860 }, { 32564, 31856 }, { 32580, 31860 },
		{ 32574, 31850 }, { 32574, 31870 }, { 32576, 31856 }, { 32562, 31858 }, { 32584, 31868 },
	},
	["Stone Golem"] = {
		{ 32570, 31861 }, { 32579, 31868 }, { 32569, 31852 }, { 32584, 31866 }, { 32572, 31851 },
	},
	["Mechanical Fighter"] = { { 32573, 31858 }, { 32570, 31868 }, { 32579, 31852 } },
	["Mad Technomancer"] = { { 32571, 31859 } },
}
local awake = {}

on.use({
	position = at(32576, 31862, 14),
	run = function(use)
		local lever = use.item
		if lever:type() ~= places.LEVER then
			return lever:become(places.LEVER)
		end
		lever:become(places.PULLED)
		for _, guard in ipairs(awake) do
			if guard:exists() then
				return
			end
		end
		awake = {}
		for name, list in pairs(guards) do
			for _, place in ipairs(list) do
				awake[#awake + 1] = world.monster(name, at(place[1], place[2], 14))
			end
		end
	end,
})
