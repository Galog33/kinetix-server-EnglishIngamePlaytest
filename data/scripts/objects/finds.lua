-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Things of the world that anyone may try once a day.
local ONCE_A_DAY = 20 * 3600 -- seconds
local SHELL, OPEN_SHELL = 197, 198

on.use({
	type = SHELL,
	run = function(use)
		local player, at = use.player, use.item:position()
		if player:wait_left("delay-large-seashell") > 0 then
			return player:say("You have already opened a shell today.", at, player)
		elseif not use.item:become(OPEN_SHELL) then
			return
		end
		player:start_wait("delay-large-seashell", ONCE_A_DAY)
		world.effect(at, "bubbles")
		local luck = math.random(100)
		if luck <= 16 then
			player:hurt(200)
			player:say("Ouch! You squeezed your fingers.", at, player)
		elseif luck <= 64 then
			world.create(math.random(281, 282), 1, player:position())
			player:say("You found a beautiful pearl.", at, player)
			player:count_toward("Shell Seeker", 100)
		else
			player:say("Nothing is inside.", at, player)
		end
	end,
})

local compliments = {
	"You could win a beauty contest today!",
	"You rarely looked better.",
	"Well, you can't look good every day.",
	"You should think about a makeover.",
	"Is that the indication of a potbelly looming under your clothes?",
	"You look irresistible.",
	"You look tired.",
	"You look awesome!",
	"You nearly don't recognize yourself.",
	"You look fabulous.",
	"Surprise, surprise, you don't see yourself.",
}

on.use({
	type = { 2603, 2604, 2630, 2631, 2633, 2634, 2636, 2637 }, -- mirrors
	run = function(use)
		local player = use.player
		if player:wait_left("delay-wall-mirror") > 0 then
			return player:say("Don't be so vain about your appearance.")
		end
		player:start_wait("delay-wall-mirror", ONCE_A_DAY)
		player:say(compliments[math.random(#compliments)])
		player:count_toward("Vanity", 300)
	end,
})

local FILLED_TUB, EMPTY_TUB = 26077, 26076

-- Nobody pulls the plug while someone bathes.
on.use({
	type = FILLED_TUB,
	run = function(use)
		local tile = world.tile(use.item:position())
		if tile:creatures()[1] then
			return false
		end
		use.item:become(EMPTY_TUB)
	end,
})
