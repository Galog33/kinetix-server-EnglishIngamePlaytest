-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The grave and the tree spirit of the chores of Curos.
local orc_chores, instruments = include("quests/orc_chores"), include("items/instruments")
local at = world.position

on.step_in({
	position = at(33139, 31276, 7),
	run = function(step)
		local player = step.creature
		if player:is_player() and orc_chores.advance(player, "grave") then
			-- ASSUMED(15.40): the words.
			player:message("You meditate at the grave and honour the fallen minotaur.")
			world.effect(step.position, "holy")
		end
	end,
})

-- Who plays before the spirit calms it, or it takes its form for a while and
-- calls its minions.
local FLUTE, BEFORE_IT, SPIRIT = 2948, at(33298, 31387, 7), at(33298, 31386, 7)
-- ASSUMED(15.40): how often it works, how long it is seen and how often it
-- curses; players only tell that each of these happens.
local CALMED, CURSED, SEEN_FOR = 40, 25, 60
local minions, angry_until = { "Haunted Treeling", "Carniphila" }, 0
local CURSE = {}
for turn = 1, 20 do
	CURSE[turn] = 15 -- 300 in all
end

instruments.heard(function(player, item)
	if item:type() ~= FLUTE or player:position() ~= BEFORE_IT or orc_chores.current(player) ~= "spirit"
		or orc_chores.is_done(player) or time() < angry_until then
		return
	end
	if math.random(100) <= CALMED then
		orc_chores.advance(player, "spirit")
		player:message("You have appeased the tree spirit.")
		world.effect(SPIRIT, "green magic")
		return
	end
	angry_until = time() + SEEN_FOR
	world.effect(SPIRIT, "red magic")
	local minion = minions[math.random(#minions)]
	for _ = 1, 2 do
		world.monster(minion, BEFORE_IT)
	end
	if math.random(100) <= CURSED then
		player:sicken({ ill = "curse", hits = CURSE, every = 4 })
	end
end)
