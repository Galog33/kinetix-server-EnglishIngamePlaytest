-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The war against the hive: what is used there against it, and its gates that
-- open and close with the days. What it counts for is in `lib/quests/hive.lua`.
local changes, hive, hunts = include("world_changes"), include("quests/hive"), include("quests/hunts")
local at, between = world.position, world.between

---------------------------------------------------------------- the antennae

local POWDER, ANTENNAE = 13974, { [13295] = true, [13296] = true }

on.use({
	type = POWDER,
	run = function(use)
		local target = use.target
		if not target or not target:is_item() or not ANTENNAE[target:type()] then
			return false
		elseif not hive.is_on(use.player, "Blind") then
			return use.player:refuse("You have no reason to do that.")
		elseif not hive.blind(use.player, target:position()) then
			return use.player:refuse("You already blinded this antenna.")
		end
		world.effect(target:position(), "poff")
	end,
})

------------------------------------------------------------------- digestion

local BOMB, POINTS = 13976, "Floor Blob"

on.use({
	type = BOMB, far = true,
	run = function(use)
		local player, target = use.player, use.target
		if not target or target:is_item() or not target:is_monster() or target:name() ~= POINTS then
			return false
		elseif not hive.is_on(player, "Digestion") then
			return player:refuse("You have no reason to do that.")
		end
		local place = target:position()
		target:vanish()
		world.effect(place, "green rings")
		hive.advance(player, "Digestion")
	end,
})

------------------------------------------------------------------------ acid

local DISSOLVER, DISSOLVED = 14052, 14053
local CRAWLERS = { [13865] = 13866, [13866] = 13867 } -- fresh ones, and what is left of them
local DRUM, VIBRATING = 14253, 14255 -- items.xml says for how long
local HATCHLING, GROUND = "Swarmer Hatchling", 7
local hive_lands = world.region({ areas = { { 33440, 31150, 33640, 31340, GROUND } } })

on.use({
	type = DISSOLVER,
	run = function(use)
		local target = use.target
		local left = target and target:is_item() and CRAWLERS[target:type()]
		if not left then
			return false
		end
		world.effect(target:position(), "poison hit")
		target:become(left)
		use.item:remove(1)
		use.player:hand(DISSOLVED)
	end,
})

on.use({
	type = DRUM,
	run = function(use)
		local player = use.player
		if not hive_lands:contains(player:position()) then
			return player:refuse("You can only call a hatchling on the ground of the hive.")
		elseif not world.monster(HATCHLING, player:position()) then
			return player:refuse("There is not enough room.")
		end
		world.effect(player:position(), "green sound")
		use.item:become(VIBRATING)
	end,
})

on.use({
	type = DISSOLVED,
	run = function(use)
		local player, target = use.player, use.target
		if not target or target:is_item() or not target:is_monster() or target:name() ~= HATCHLING then
			return false
		elseif not hive.is_on(player, "Acid") then
			return player:refuse("You have no reason to do that.")
		end
		world.effect(target:position(), "poff")
		target:vanish()
		use.item:remove(1)
		hive.advance(player, "Acid")
	end,
})

-------------------------------------------------------------- the swarm pores

local GOO, PORE, OVERGROWN, OVERGROWN_FOR = 14051, 14064, 14065, 60

local function pore_of(target)
	if target:is_item() then
		return target:type() == PORE and target or nil
	end
	local tile = target:is_monster() and target:name() == "Hive Pore" and world.tile(target:position())
	return tile and tile:item(PORE) or nil
end

on.use({
	type = GOO,
	run = function(use)
		local player, pore = use.player, use.target and pore_of(use.target)
		if not pore then
			return false
		elseif not hive.is_on(player, "Disable") then
			return player:refuse("You have no reason to do that.")
		end
		local place = pore:position()
		for _, creature in ipairs(world.tile(place):creatures()) do
			if creature:is_monster() and creature:name() == "Hive Pore" then
				for _, swarmer in ipairs(creature:summons()) do
					world.effect(swarmer:position(), "poff")
					swarmer:vanish()
				end
				creature:vanish()
			end
		end
		pore:become(OVERGROWN)
		after(OVERGROWN_FOR * 1000, function()
			local tile = world.tile(place)
			local grown = tile and tile:item(OVERGROWN)
			if grown then
				grown:become(PORE)
			end
		end)
		hive.advance(player, "Disable")
	end,
})

------------------------------------------------------------------ the guards

hunts.each({
	monster = "Kollos",
	run = function(player)
		hive.advance(player, "Kill")
	end,
})

---------------------------------------------------------------- the crystals

local REAGENT, FLUID = 14054, 14055 -- the fluid turns back by itself, items.xml says when
local SPIDRIS = { [13870] = 13871 }
local MONOLITH, BROKEN, GROWS_AFTER = 14074, 14075, 5 * 60

on.use({
	type = REAGENT,
	run = function(use)
		local target = use.target
		local left = target and target:is_item() and SPIDRIS[target:type()]
		if not left then
			return false
		end
		world.effect(target:position(), "poison hit")
		target:become(left)
		use.item:remove(1)
		use.player:hand(FLUID)
	end,
})

on.use({
	type = FLUID,
	run = function(use)
		local player, target = use.player, use.target
		if not target or not target:is_item() or target:type() ~= MONOLITH then
			return false
		elseif not hive.is_on(player, "Break") then
			return player:refuse("You have no reason to do that.")
		end
		local place = target:position()
		target:become(BROKEN)
		use.item:become(REAGENT)
		world.effect(place, "poison hit")
		after(GROWS_AFTER * 1000, function()
			local tile = world.tile(place)
			local broken = tile and tile:item(BROKEN)
			if broken then
				broken:become(MONOLITH)
			end
		end)
		hive.advance(player, "Break")
	end,
})

------------------------------------------------------------------- the gates

-- Each tower and the stage that opens it.
local towers = {
	{ stage = 2, gates = { { 33557, 31224, 33557, 31227 }, { 33566, 31242, 33569, 31242 } } },
	{ stage = 3, gates = { { 33529, 31230, 33533, 31230 } } },
}
local GROUND_FLOOR = 7
local closed = { [13275] = 13278, [13276] = 13279, [13277] = 13280, [13287] = 13290, [13288] = 13291, [13289] = 13292 }
local open = {}
for from, to in pairs(closed) do
	open[to] = from
end

-- Ladybugs come only when the hive lies open.
local lands = world.region({ areas = { { 33440, 31150, 33640, 31340, GROUND_FLOOR } } })

local function apply()
	local stage = hive.stage()
	for _, tower in ipairs(towers) do
		local into = stage >= tower.stage and open or closed
		for _, gate in ipairs(tower.gates) do
			for _, place in ipairs(between(at(gate[1], gate[2], GROUND_FLOOR), at(gate[3], gate[4], GROUND_FLOOR))) do
				local tile = world.tile(place)
				for _, type in ipairs(tile and tile:types() or {}) do
					if into[type] then
						tile:item(type):become(into[type])
					end
				end
			end
		end
	end
	lands:change_births(function(name)
		if name == "ladybug" and stage < 3 then
			return false
		end
	end)
end

changes.daily("hive", { judge = hive.end_day, apply = apply })

-- ASSUMED(15.40): how the number of today is told.
local STAGES = {
	"The hive is well defended and prepared for war. ...",
	"The defences of the hive are breached. The hive structure to the east is open ...",
	"The hives defences have fallen. Its armies are confused and in shambles. All structures are open for invaders. ...",
}

changes.tell("Hive", function()
	return { STAGES[hive.stage()], ("Today, %d actions were taken against the Hive Born."):format(hive.actions()) }
end)
