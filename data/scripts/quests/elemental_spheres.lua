-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Elemental Spheres: the machine under the academy of Edron takes twenty
-- enchanted gems and, turned on, leads to the sphere of the vocation. The
-- overlords and the last fight are among the fights.
local quests = include("tools/quests")
local passages = include("quests/passages")

local SPHERES = "U8_2.ElementalSpheres."
local QUESTLINE, GEMS = SPHERES .. "QuestLine", SPHERES .. "MachineGemCount"
local OFF, WANTED = { [842] = true, [843] = true }, 20
local at = world.position
local PURPLE_ENERGY = "purple energy"

-- Ruby, emerald, sapphire and amethyst, by vocation and its promotion. Monks
-- take five of each, but their sphere is not on the map yet.
local gem_of = {
	[1] = 676, [5] = 676,
	[2] = 677, [6] = 677,
	[3] = 675, [7] = 675,
	[4] = 678, [8] = 678,
}

quests.want("gem", {
	position = { world.position(33268, 31830, 10), world.position(33269, 31830, 10) },
	run = function(use, machine)
		local player = use.player
		if not machine or player:quest(QUESTLINE) < 1 or gem_of[player:vocation()] ~= use.item:type() then
			return false
		elseif not OFF[machine:type()] then
			player:say("Turn off the machine first.")
			return
		end
		local count = player:quest(GEMS)
		if count >= WANTED then
			player:say("Turn on the machine now!!")
		elseif use.item:remove(1) then
			player:set_quest(GEMS, count + 1)
			world.effect(machine:position(), PURPLE_ENERGY)
		end
	end,
})

------------------------------------------------------------------- the machines

-- Each machine is two pieces side by side. By piece: what it turns into, where
-- the other piece is and which one that is.
local PIECES = {
	[842] = { into = 846, dx = 1, dy = 0, other = 843 },
	[843] = { into = 847, dx = -1, dy = 0, other = 842 },
	[846] = { into = 842, dx = 1, dy = 0, other = 847 },
	[847] = { into = 843, dx = -1, dy = 0, other = 846 },
	[844] = { into = 848, dx = 0, dy = 1, other = 845 },
	[845] = { into = 849, dx = 0, dy = -1, other = 844 },
	[848] = { into = 844, dx = 0, dy = 1, other = 849 },
	[849] = { into = 845, dx = 0, dy = -1, other = 848 },
}
local ON = { [846] = true, [847] = true, [848] = true, [849] = true }

-- By vocation: where the machine under the academy leads.
local SPHERE_OF = {
	at(33183, 32197, 13), -- sorcerer: fire
	at(33331, 32076, 13), -- druid: earth
	at(33265, 32202, 13), -- paladin: ice
	at(33087, 32096, 13), -- knight: energy
}
local MACHINE = { x = { [33268] = true, [33269] = true }, y = 31830, z = 10 }

local pieces = {}
for piece in pairs(PIECES) do
	pieces[#pieces + 1] = piece
end

on.use({
	type = pieces,
	run = function(use)
		local player, piece, place = use.player, PIECES[use.item:type()], use.item:position()
		local tile = world.tile(at(place.x + piece.dx, place.y + piece.dy, place.z))
		local other = tile and tile:item(piece.other)
		use.item:become(piece.into)
		if other then
			other:become(PIECES[piece.other].into)
		end
		if not ON[piece.into] or not MACHINE.x[place.x] or place.y ~= MACHINE.y or place.z ~= MACHINE.z then
			return
		end
		local vocation = player:vocation()
		local sphere = gem_of[vocation] and SPHERE_OF[(vocation - 1) % 4 + 1]
		if sphere and player:quest(GEMS) >= WANTED then
			player:set_quest(GEMS, 0)
			player:teleport(sphere)
			world.effect(sphere, "teleport")
		end
	end,
})

------------------------------------------------------------------- the way back

-- Out of each sphere, back to the shrine of its element.
for _, way in ipairs({
	{ at(33085, 32094, 13), at(33264, 31835, 10) }, -- energy
	{ at(33262, 32202, 13), at(33272, 31835, 10) }, -- ice
	{ at(33329, 32074, 13), at(33268, 31840, 10) }, -- earth
	{ at(33180, 32197, 13), at(33268, 31831, 10) }, -- fire
}) do
	passages.open({ position = way[1], to = way[2] })
end

------------------------------------------------- the machines of the lord's hall

local HALL = world.region({ areas = { { 33238, 31806, 33297, 31865, 12 } } })
local RARE = { [946] = 1, [947] = 2, [942] = 3, [948] = 4 } -- by vocation
local HALL_MACHINES = {}
for piece in pairs(PIECES) do
	HALL_MACHINES[piece] = true
end

-- ASSUMED(15.40): the map has a machine in three of the four arms of the hall,
-- so the lord comes whether or not all four elements were given.
on.use({
	type = { 942, 946, 947, 948 },
	run = function(use)
		local player, machine = use.player, use.target
		local place = use.at
		if not place or not machine or not machine:is_item() or not HALL:contains(place)
			or not HALL_MACHINES[machine:type()] then
			return false
		end
		local vocation = player:vocation()
		if vocation < 1 or vocation > 8 or RARE[use.item:type()] ~= (vocation - 1) % 4 + 1 then
			return false
		elseif ON[machine:type()] then
			player:say("Turn off the machine first.")
		elseif use.item:remove(1) then
			world.effect(place, PURPLE_ENERGY)
		end
	end,
})
