-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Hidden City of Beregar: the way in, the gates of the tavern, the elevator
-- and the lava before Pythius. The wagons are in beregar_wagons.lua and the
-- fight in fights/pythius.lua.
local passages = include("quests/passages")
local places = include("quests/places")
local quests, items = include("tools/quests"), include("items")

local POFF = 3
local BEREGAR = "U8_4.TheHiddenCityOfBeregar."

-- The way in, a crack on Mistrock that Maris tells about.
quests.want("pick", {
	action_id = 50090,
	run = function(use)
		if use.player:quest(BEREGAR .. "WayToBeregar") ~= 1 then
			return false
		end
		use.player:teleport(world.position(32566, 31338, 10))
	end,
})

-- Who finds the first wagon learns to use them all.
on.step_in({
	action_id = 50091,
	run = function(step)
		local player = step.creature
		if player:is_player() and player:quest(BEREGAR .. "OreWagon") ~= 1 then
			player:set_quest(BEREGAR .. "OreWagon", 1)
			player:message("You have found the entrance to the hidden city of Beregar and may now use the ore wagon.")
		end
	end,
})

-- The elevator, once Xorlosh has his gear wheels.
for action, to in pairs({ [50092] = world.position(32612, 31499, 15), [50093] = world.position(32612, 31499, 14) }) do
	passages.open({
		action_id = action, to = to,
		may = function(player)
			return player:quest(BEREGAR .. "GoingDown") == 2, "You don't know how to use this yet."
		end,
	})
end

-- The gates beside the tavern: a lever on either side, two fields to shut.
local GATE = { 1613, 1608 }

on.use({
	action_id = 30005,
	run = function(use)
		local lever = use.item:position()
		local x = lever.x < 32580 and 32569 or 32600
		local fields = { world.position(x, 31421, 9), world.position(x, 31422, 9) }
		for _, at in ipairs(fields) do
			if #world.tile(at):creatures() > 0 then
				use.player:refuse("not possible")
				return
			end
		end
		local shut = world.tile(fields[1]):item(GATE[1]) ~= nil
		for _, at in ipairs(fields) do
			for _, kind in ipairs(GATE) do
				if shut then
					places.take(kind, at)
				else
					world.create(kind, 1, at)
				end
			end
		end
		use.item:become(use.item:type() == places.LEVER and places.PULLED or places.LEVER)
	end,
})

-- A ladder too broken to be climbed the common way.
on.use({
	action_id = 40022,
	run = function(use)
		use.player:teleport(world.position(32681, 31507, 10))
		world.effect(use.player:position(), "teleport")
	end,
})

-- Firewalker Boots: letting the steam out cools the lava on the way to
-- Pythius. The fight puts everything back.
local LAVA, COOLED, ROCK, PORTAL, TO_PYTHIUS = 21477, 5815, 1791, 1949, 50126

quests.want("pick", {
	action_id = 50127,
	run = function(use, steam, tile)
		if use.player:level() < 100 or use.player:quest(BEREGAR .. "FirewalkerBoots") == 1 then
			return false
		end
		steam:remove()
		local rock = tile:item(ROCK)
		if rock then
			rock:remove()
		end
		for x = 32550, 32551 do
			for y = 31373, 31379 do
				local at = world.position(x, y, 15)
				local here = world.tile(at)
				local lava = here and here:item(LAVA)
				if lava then
					lava:become(COOLED)
				end
				if x == 32551 and y > 31373 then
					world.effect(at, POFF)
				end
			end
		end
		local portal = world.create(PORTAL, 1, world.position(32551, 31376, 15))
		if portal then
			portal:set_attribute("action_id", TO_PYTHIUS)
		end
	end,
})

-- Pythius the living lets those through who gave him something precious.
passages.open({
	unique_id = 50127, effect = false,
	to = function(player)
		if player:wait_left("the offering to Pythius") > 0 then
			local to = world.position(32601, 31397, 14)
			world.effect(player:position(), "teleport")
			world.effect(to, "teleport")
			return to
		end
		world.effect(player:position(), "fire area")
		player:say("OFFER ME SOMETHING IF YOU WANT TO PASS!", world.position(32589, 31407, 15), player)
		return world.position(32598, 31406, 15)
	end,
})

-- Wood is sawn into ties for the rails.
local SAW, WOOD, TIES = 3461, 5901, 9114

quests.use_on(SAW, {
	type = WOOD, carried = true,
	run = function(use, wood)
		local at = wood:position()
		if items.trade(use.player, { item = wood, gives = { { TIES, 1 } } }) then
			world.effect(at, "poff")
		end
	end,
})
