-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Bewitched: from the server save of June 21 to that of June 25 the witches of
-- the Green Claw Swamp brew against the banebringers. What they ask for changes
-- every eight hours, and is laid on the counters around the cauldron; dry wood
-- goes on its slide, the whole year. All of it gives favour points, which stay.
-- If nothing was missing the world learns more for some days. The sources are
-- the news of tibia.com and the fansites.
-- ASSUMED(15.40): the hours and the size of the waves, the chance of the Bane
-- Lord, that wood does not count for the success, and where Minzy stands.
local bewitched, gathering = include("events/bewitched"), include("events/gathering")
local quest, at = bewitched.quest, world.position
local MINUTE = 60

local WOOD, SLIDES, COUNTERS = 11982, { 12023, 12139 }, { 2320, 2321 }
local RAFT = world.region({ areas = { { 32726, 31930, 32740, 31940, 12 } } })
local MINZY_AT, SWAMP, SWAMP_REACH = at(32734, 31936, 12), at(32733, 31945, 13), 8
local BANE_BRINGERS, LORD_CHANCE, REST = 6, 10, { 30 * MINUTE, 60 * MINUTE }
local LOOK_EVERY = 20

on.laid({
	type = COUNTERS,
	run = function(event)
		if not RAFT:contains(event.position) then
			return
		end
		local player, moved = event.player, event.moved
		local taken = bewitched.brew(player, moved:type(), moved:count())
		if taken > 0 then
			moved:remove(taken)
			world.effect(event.position, "green magic")
			player:message(("The witches are pleased. Your current favour is %d."):format(bewitched.favour(player)))
		end
	end,
})

on.use({
	type = WOOD,
	run = function(use)
		local target = use.target
		if not target or not target:is_item() or (target:type() ~= SLIDES[1] and target:type() ~= SLIDES[2]) then
			return false
		end
		use.item:remove(1)
		world.effect(use.at, "burning")
		bewitched.burn(use.player)
	end,
})

local function wave()
	gathering.announce("Bane bringers are attacking the witches of the Green Claw Swamp!")
	gathering.monsters("Bane Bringer", SWAMP, BANE_BRINGERS, SWAMP_REACH)
	if math.random(100) <= LORD_CHANCE then
		gathering.monsters("Bane Lord", SWAMP, 1, SWAMP_REACH)
	end
end

local told, next_wave

local function look()
	local phase = bewitched.phase()
	if not phase then
		return
	end
	if told ~= phase then
		told = phase
		gathering.announce(("The witches of the Green Claw Swamp need %d times this for their brew: %s."):format(
			bewitched.EACH, bewitched.wanted(phase).name
		))
	end
	if next_wave and time() >= next_wave then
		wave()
		next_wave = nil
	end
	next_wave = next_wave or time() + math.random(REST[1], REST[2])
end

quest:on_open(function(_, is_new)
	if is_new then
		bewitched.begin()
	end
end)
on.startup(function() gathering.visitor("Minzy", MINZY_AT) end)
on.every(LOOK_EVERY, look)
