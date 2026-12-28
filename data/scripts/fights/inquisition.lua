-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Demon Forge of The Inquisition: the wards of the servants of the Ruthless
-- Seven. A portal leads out of each ward, and onwards only for two minutes
-- after its master fell; at any other time it leads back to the retreat.
-- ASSUMED(15.40): as players tell on TibiaWiki.
local places = include("quests/places")

local at = world.position
local QUEST = "U8_2.TheInquisitionQuest."
local QUESTLINE, ENERGY = QUEST .. "Questline", QUEST .. "EnterTeleport" -- how many wards were passed
local RETREAT = at(33165, 31709, 14)
local MINUTES = 2

------------------------------------------------------------------- the masters

-- By the wards one has passed after it: where it is, and whether its portal
-- leads onwards.
local wards = {
	{ masters = { "Ushuriel" }, area = { 33140, 31715, 33175, 31750, 11 } },
	{ masters = { "Zugurosh" }, area = { 33105, 31680, 33145, 31712, 11 } },
	{ masters = { "Madareth" }, area = { 33180, 31750, 33215, 31785, 11 } },
	{ masters = { "Latrivan", "Golgordan" }, area = { 33215, 31710, 33250, 31750, 11 } },
	{ masters = { "Annihilon" }, area = { 33180, 31688, 33215, 31720, 11 } },
	{ masters = { "Hellgorak" }, area = { 33085, 31720, 33125, 31752, 11 } },
}

for _, ward in ipairs(wards) do
	ward.region = world.region({ areas = { ward.area } })
	ward.is_open = false

	on.death({
		monster = ward.masters,
		run = function()
			for _, name in ipairs(ward.masters) do
				for _, monster in ipairs(ward.region:monsters(name)) do
					-- Both of the brothers have to fall.
					if monster:health() > 0 then
						return
					end
				end
			end
			ward.is_open = true
			after(MINUTES * 60 * 1000, function()
				ward.is_open = false
			end)
			ward.region:message(
				("You now have %d minutes to exit this room through the teleporter. It will bring you to the next room."):format(MINUTES)
			)
		end,
	})
end

------------------------------------------------------------------- the portals

local CAVES, HALLS, VATS = at(33069, 31782, 13), at(33372, 31613, 14), at(33153, 31782, 12)
local ARCANUM, HIVE, NEXUS = at(33038, 31753, 15), at(33199, 31686, 12), at(33110, 31682, 12)

local BACK = { "Escaping back to the Retreat.", RETREAT }
-- By unique id: what it says, where it leads, and either how many wards one
-- must have passed, or of which ward it is the way out.
local PORTALS = {
	[2150] = { "Entering Ushuriel's ward.", at(33158, 31728, 11) },
	[2151] = { "Entering the Crystal Caves.", CAVES, out_of = 1 },
	[2152] = BACK,
	[2153] = { "Entering the Crystal Caves.", CAVES, needs = 1 },
	[2154] = { "Entering the Sunken Caves.", at(33169, 31755, 13) },
	[2155] = { "Entering the Mirror Maze of Madness.", at(33065, 31772, 10) },
	[2156] = { "Entering Zugurosh's ward.", at(33124, 31692, 11) },
	[2157] = { "Entering the Blood Halls.", HALLS, out_of = 2 },
	[2158] = BACK,
	[2159] = { "Entering the Blood Halls.", HALLS, needs = 2 },
	[2160] = { "Entering the Foundry.", at(33356, 31589, 11) },
	[2161] = { "Entering Madareth's ward.", at(33197, 31767, 11) },
	[2162] = { "Entering the Vats.", VATS, out_of = 3 },
	[2163] = BACK,
	[2164] = { "Entering the Vats.", VATS, needs = 3 },
	[2165] = { "Entering the Battlefield.", at(33250, 31632, 13) },
	[2166] = { "Entering the Vats.", at(33233, 31758, 12) },
	[2167] = { "Entering the Demon Forge.", at(33232, 31733, 11) },
	[2168] = { "Entering the Arcanum.", ARCANUM, out_of = 4 },
	[2169] = BACK,
	[2170] = { "Entering the Arcanum.", ARCANUM, needs = 4 },
	[2171] = { "Entering the Soul Wells.", at(33093, 31575, 11) },
	[2172] = { "Entering the Arcanum.", at(33186, 31759, 15) },
	[2173] = { "Entering the Annihilon's ward.", at(33197, 31703, 11) },
	[2174] = { "Entering the Hive.", HIVE, out_of = 5 },
	[2175] = BACK,
	[2176] = { "Entering the Hive.", HIVE, needs = 5 },
	[2177] = { "Entering the Hellgorak's ward.", at(33104, 31734, 11) },
	[2178] = { "Entering the Shadow Nexus. Abandon all Hope.", NEXUS, out_of = 6 },
	[2179] = BACK,
	[2180] = { "Entering the Blood Halls.", at(33357, 31589, 12) },
}

local uniques = {}
for unique in pairs(PORTALS) do
	uniques[#uniques + 1] = unique
end

local function pass(player, portal)
	local text, to = portal[1], portal[2]
	player:teleport(to)
	world.effect(player:position(), "teleport")
	player:say(text)
end

on.step_in({
	unique_id = uniques,
	run = function(step)
		local player, portal = step.creature, PORTALS[step.item:unique_id()]
		if not player:is_player() then
			return
		elseif portal.out_of then
			if not wards[portal.out_of].is_open then
				portal = BACK
			elseif player:quest(ENERGY) < portal.out_of then
				player:set_quest(ENERGY, portal.out_of)
			end
		elseif portal.needs and player:quest(ENERGY) < portal.needs then
			return pass(player, { "You don't have enough energy to enter this portal", step.from })
		end
		pass(player, portal)
	end,
})

-- The way into the Demon Forge, for who was sent and touched a throne of the
-- Pits of Inferno.
local PITS, LEVEL, SENT = "U7_9.ThePitsOfInferno.Throne", 100, 20
local THRONES = { Infernatil = 1, Tafariel = 1, Verminor = 1, Apocalypse = 1, Bazir = 1, Ashfalor = 1, Pumin = 10 }

local function touched_a_throne(player)
	for name, touched in pairs(THRONES) do
		if player:quest(PITS .. name) >= touched then
			return true
		end
	end
	return false
end

include("quests/passages").open({
	position = at(33192, 31691, 14),
	to = at(33168, 31683, 15),
	may = function(player)
		return player:level() >= LEVEL and player:quest(QUESTLINE) >= SENT and touched_a_throne(player)
	end,
})

------------------------------------------------- the walls around the brothers

-- By lever: the side of the room, which is a railing or a wall.
local SIDES = {
	[1006] = { world.between(at(33226, 31721, 11), at(33238, 31721, 11)), 2162, 1295 },
	[1007] = { world.between(at(33223, 31724, 11), at(33223, 31732, 11)), 2164, 1294 },
	[1008] = { world.between(at(33226, 31735, 11), at(33238, 31735, 11)), 2162, 1295 },
	[1009] = { world.between(at(33241, 31724, 11), at(33241, 31732, 11)), 2164, 1294 },
}

on.use({
	unique_id = { 1006, 1007, 1008, 1009 },
	run = function(use)
		local side = SIDES[use.item:unique_id()]
		local from, into, lever = side[2], side[3], places.PULLED
		if use.item:type() == places.PULLED then
			from, into, lever = into, from, places.LEVER
		end
		for _, place in ipairs(side[1]) do
			places.change(from, into, place)
		end
		use.item:become(lever)
	end,
})

------------------------------------------------------------------- the nexus

-- Holy water sets it on fire for half a minute, and it is whole again if nobody
-- goes on within twenty seconds; the types change by themselves. A vial is used
-- up only on what is left after three times.
local HEART = at(33115, 31702, 12)
local BURNS = { [7925] = 7926, [7927] = 7928, [7929] = 7930 }
local WHOLE, DYING, HEALS_AFTER = 7925, 7931, 10
local around = world.region({ areas = { { 33105, 31692, 33125, 31712, 12 } } })
local dying = false

local function tell(text)
	for _, player in ipairs(around:players()) do
		player:say(text, HEART, player)
	end
end

local function heal()
	dying = false
	for _, item in ipairs(world.tile(HEART):items()) do
		if item:type() == DYING then
			item:become(WHOLE)
		end
	end
end

include("tools/quests").want("holy water", {
	type = { 7925, 7927, 7929, DYING },
	run = function(use, nexus)
		local player, burning = use.player, BURNS[nexus:type()]
		if burning then
			nexus:become(burning)
			world.effect(HEART, "energy hit")
			return tell(player:name() .. " damaged the shadow nexus! You can't damage it while it's burning.")
		end
		if not use.item:remove(1) then
			return
		end
		if player:quest(QUESTLINE) == 21 then
			player:set_quest(QUESTLINE, 22)
			player:set_quest(QUEST .. "Mission07", 2)
		end
		for _, place in ipairs({ HEART, HEART:offset(-2, 0), HEART:offset(1, 0) }) do
			world.effect(place, "holy area")
		end
		tell(player:name() .. " destroyed the shadow nexus! In 10 seconds it will return to its original state.")
		if not dying then
			dying = true
			after(HEALS_AFTER * 1000, heal)
		end
	end,
})
