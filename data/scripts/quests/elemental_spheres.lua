-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Elemental Spheres: the machine under the academy of Edron takes twenty
-- enchanted gems and then leads to the sphere of the vocation. Turning it on
-- is still in the older scripts.
local quests = include("tools/quests")

local SPHERES = "U8_2.ElementalSpheres."
local QUESTLINE, GEMS = SPHERES .. "QuestLine", SPHERES .. "MachineGemCount"
local OFF, WANTED = { [842] = true, [843] = true }, 20
local PURPLE_ENERGY = 48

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
