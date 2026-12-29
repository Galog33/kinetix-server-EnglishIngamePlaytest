-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The skirmish of The Order of the Lion. Drume and Kesar come once the three
-- commanders of the usurpers fell; it is lost if the lions fall before.
local at = world.position

local room = world.boss_room({
	boss = "Drume",
	action_id = 59601,
	places = world.between(at(32457, 32508, 6), at(32461, 32508, 6)),
	arrives = at(32453, 32510, 7),
	area = { 32417, 32507, 32461, 32539, 7 }, exit = at(32453, 32503, 7),
	monsters = {
		{ "Lion Commander", at = { at(32444, 32512, 7), at(32449, 32516, 7), at(32444, 32520, 7) } },
		{ "Usurper Commander", at = { at(32450, 32520, 7), at(32444, 32516, 7), at(32448, 32512, 7) } },
	},
	began = function(room)
		room.region:message("You have 20 minutes to defeat Drume.")
	end,
})

-- Each commander comes with five of its own.
local ESCORT = 5

for commander, soldiers in pairs({
	["Lion Commander"] = { "Lion Archer", "Lion Knight", "Lion Warlock" },
	["Usurper Commander"] = { "Hardened Usurper Archer", "Hardened Usurper Warlock", "Hardened Usurper Knight" },
}) do
	on.born({
		monster = commander,
		run = function(monster)
			for _ = 1, ESCORT do
				local soldier = monster:summon(soldiers[math.random(#soldiers)])
				if soldier then
					world.effect(soldier:position(), "teleport")
				end
			end
		end,
	})
end

-- Whether the one that is dying was the last with its name.
local function was_last(event)
	for _, monster in ipairs(room.region:monsters(event.creature:name())) do
		if monster:number() ~= event.creature:number() and monster:health() > 0 then
			return false
		end
	end
	return true
end

on.death({
	monster = "Lion Commander",
	run = function(event)
		if room.fight and not room.fight.won and room.region:contains(event.position) and was_last(event) then
			room.region:message("You lost the skirmish.")
			room:empty()
		end
	end,
})

on.death({
	monster = "Usurper Commander",
	run = function(event)
		if room.fight and room.region:contains(event.position) and was_last(event) then
			local kesar = room:bring("Kesar", at(32444, 32515, 7))
			if kesar then
				kesar:when("hurt", function() return 0 end)
			end
			room:bring("Drume", at(32444, 32516, 7))
		end
	end,
})
