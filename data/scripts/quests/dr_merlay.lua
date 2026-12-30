-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Under the old sewers of Rathleton: the glooth of Roswitha, the statues that
-- keep people out of the laboratory of Dr Merlay and his machine. What he wants
-- is in `lib/quests/merlay.lua`.
local merlay = include("quests/merlay")
local at = world.position

-- Pints of glooth: fresh, green and stale. The items say how long each lasts.
local FRESH, GREEN, STALE = 21137, 21214, 21215
local LIKE_THEM, ROT_LOOK, LASTS_FOR = "Rot Elemental", 615, 30

on.use({
	type = { FRESH, GREEN, STALE },
	run = function(use)
		local player, target = use.player, use.target
		if target and (target:is_item() or not target:is_player() or target:number() ~= player:number()) then
			return false
		end
		local kind = use.item:type()
		use.item:remove(1)
		if kind == FRESH then
			player:disguise(LIKE_THEM, LASTS_FOR)
			world.effect(player:position(), "green rings")
		elseif kind == GREEN then
			world.effect(player:position(), "yellow sound")
			player:say("Aaaand I knew a Mary who was fair and hairy, but one night she turned into a weeeerewooolf...")
		else
			player:say("Urgh!") -- ASSUMED(15.40): what a stale one does
		end
	end,
})

-- ASSUMED(15.40): players tell that they walk through the statues, but the
-- client takes them for something that nobody walks through. So they are used.
local STATUES_Y, FLOOR = 31891, 11
local ways = {}
for x = 33570, 33588 do
	ways[#ways + 1] = at(x, STATUES_Y, FLOOR)
end

on.use({
	position = ways,
	run = function(use)
		local player, statue = use.player, use.item:position()
		if not statue then
			return false
		end
		local goes_in = player:position().y > STATUES_Y
		if goes_in and player:look() ~= ROT_LOOK then
			return player:message("The statues do not let you pass.")
		end
		player:teleport(at(statue.x, STATUES_Y + (goes_in and -1 or 1), FLOOR))
		if goes_in then
			player:achieve("Elementary, My Dear")
		end
	end,
})

-- The potion makes a mixture of the bloom and the machine a pill of that.
on.use({
	type = merlay.POTION,
	run = function(use)
		local target = use.target
		if not target or not target:is_item() or target:type() ~= merlay.BLOOM then
			return false
		end
		use.item:remove(1)
		target:become(merlay.MIXTURE)
		use.player:message("You pour the potion over the bloom. It dissolves to a cool mixture.") -- ASSUMED(15.40): the words
	end,
})

local ACCELERATOR = 21147

on.use({
	type = merlay.MIXTURE,
	run = function(use)
		local target, player = use.target, use.player
		if not target or not target:is_item() or target:type() ~= ACCELERATOR then
			return false
		end
		use.item:become(merlay.PILL)
		world.effect(use.at, "yellow energy")
		if merlay.get(player, "Mission") == merlay.DELIVERING then
			merlay.set(player, "Pill", 1)
		end
		player:message("The machine hums and presses the mixture into a pill.") -- ASSUMED(15.40): the words
	end,
})
