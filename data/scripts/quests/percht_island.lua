-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- How to look like a percht and pass the portal to the lair of their queen: a
-- snow heap and a barrel, a stunned bunny, a frozen carrot, an animated snowman
-- and its twig arms, with a broken bell and percht horns.
local at = world.position
local quests = include("tools/quests")
-- An event begins, and ends, as the server starts.
local is_on
on.startup(function()
	is_on = world.has_event("Winterlight Solstice")
end)

local SNOW_HEAP, SNOWBALL, LARGE_SNOWBALL = 611, 2992, 30219
local BARREL, SOFT_HAMMER = 30304, 30194
local STUNNED_BUNNY, CARROT = 30302, 30193
local DISGUISE = { 30185, 30186, 30337 } -- broken bell, percht horns, twig arms
local PERCHT = 1161 -- the look
local STAFF = 4 -- the rank from which one passes without it

-- ASSUMED(15.40): how long the looks and the bunny last.
local LOOKS_FOR, STUNNED_FOR = 10 * 60, 60
local NEXT_SNOWMAN, SNOWMAN_WAIT = "percht_island.snowman", 30 * 60
local PORTAL, BEFORE_IT, LAIR = at(33807, 31090, 9), at(33808, 31090, 9), at(33790, 31105, 9)

on.use({
	type = SNOW_HEAP,
	run = function(use)
		if not is_on then
			return false
		end
		use.player:hand(SNOWBALL)
	end,
})

local function find(player, kind, text)
	local given, reason = player:give(kind)
	if given then
		player:message(text)
	else
		player:refuse(reason)
	end
	return given ~= nil
end

on.use({
	type = BARREL,
	run = function(use)
		if use.player:carries(SOFT_HAMMER) > 0 then
			use.player:message("You already have a soft hammer.")
		else
			find(use.player, SOFT_HAMMER, "You have found a soft hammer.")
		end
	end,
})

on.use({
	type = SOFT_HAMMER,
	run = function(use)
		local bunny = use.target
		if not bunny or bunny:is_item() or not bunny:is_monster() or bunny:name() ~= "Bonny Bunny" then
			return false
		end
		local place = bunny:position()
		bunny:vanish()
		world.effect(place, "stun")
		local lies = world.create(STUNNED_BUNNY, 1, place)
		after(STUNNED_FOR * 1000, function()
			if lies and lies:exists() then
				lies:remove()
			end
		end)
	end,
})

on.use({
	type = STUNNED_BUNNY,
	run = function(use)
		if find(use.player, CARROT, "You have found a frozen carrot.") then
			use.item:remove()
		end
	end,
})

-- Two snowballs make a large one, which is too heavy to carry.
quests.use_on(SNOWBALL, {
	type = SNOWBALL, carried = true,
	run = function(use, other)
		if not is_on then
			return false
		end
		local place = other:carrier() and use.player:position() or other:position()
		if other == use.item then
			if other:count() < 2 or not other:remove(2) then
				return false
			end
		else
			use.item:remove(1)
			other:remove(1)
		end
		world.create(LARGE_SNOWBALL, 1, place)
		world.effect(place, "ice area")
	end,
})

quests.use_on(CARROT, {
	type = LARGE_SNOWBALL,
	run = function(use, ball)
		if not is_on then
			return false
		end
		local wait = use.player:wait_left(NEXT_SNOWMAN)
		if wait > 0 then
			use.player:message(("You have to wait %s to build another snowman."):format(world.in_words(wait)))
			return
		end
		local place = ball:position()
		if not world.monster("Animated Snowman", place) then
			return false
		end
		use.player:start_wait(NEXT_SNOWMAN, SNOWMAN_WAIT)
		ball:remove()
		use.item:remove(1)
		world.effect(place, "ice area")
	end,
})

local function dress(use, other)
	if other:type() == use.item:type() then
		return false
	end
	local player = use.player
	for _, part in ipairs(DISGUISE) do
		if player:carries(part) < 1 then
			player:message("You need twig arms, a broken bell and percht horns to look like a percht.")
			return
		end
	end
	for _, part in ipairs(DISGUISE) do
		player:take(part)
	end
	player:end_disguise()
	player:disguise_as(PERCHT, LOOKS_FOR)
	world.effect(player:position(), "blue magic")
end
for _, part in ipairs(DISGUISE) do
	quests.use_on(part, { type = DISGUISE, carried = true, run = dress })
end

on.step_in({
	position = PORTAL,
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		end
		local passes = player:look() == PERCHT or player:rank() >= STAFF
		local to = passes and LAIR or BEFORE_IT
		player:teleport(to)
		world.effect(to, "teleport")
		if not passes then
			player:message("Only perchts may enter the lair of their queen.")
		end
	end,
})
