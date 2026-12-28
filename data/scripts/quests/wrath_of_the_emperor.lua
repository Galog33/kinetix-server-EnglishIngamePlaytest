-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Wrath of the Emperor: the teleport of the rebels, the sceptre, the portals and
-- the palace. The tunnel of the first mission is in `lions_den.lua` and who one
-- fights in `scripts/fights`.
local quests, places = include("tools/quests"), include("quests/places")
local passages, findings, hunts = include("quests/passages"), include("quests/findings"), include("quests/hunts")
local emperor = include("quests/emperor")

-- The way into the Lion's Den.
quests.want("shovel", {
	position = world.position(33222, 31100, 7),
	run = function(use)
		use.player:teleport(world.position(33223, 31100, 8))
	end,
})

-- Earth and wood of a sacred place, for the teleport to the Muggy Plains.
quests.want("shovel", {
	action_id = 8024,
	run = function(use)
		use.player:hand(11341)
		use.player:say("You dig out a handful of earth from this sacred place.")
	end,
})

quests.want("pick", {
	type = 11340,
	run = function(use)
		use.player:hand(11339)
		use.player:say("The cracked part of the table lets you cut out a large chunk of wood with your pick.")
	end,
})

------------------------------------------------- mission 2: the teleport again

local CLAY, SACRED_EARTH, SACRED_CLAY, SACRED_BOWL = 11329, 11341, 11344, 11331
local BOWL_OF_PURIFICATION, BOWL_OF_WATER, FIRE_BASIN, SACRED_COAL = 11347, 11333, 11345, 11334
local MUDDY_WATER, CLEAR_WATER, POOL, CLEAR_FOR = 10494, 10113, 8025, 60

local pool = {
	world.position(33282, 31036, 10), world.position(33282, 31037, 10), world.position(33283, 31035, 10),
	world.position(33283, 31036, 10), world.position(33283, 31037, 10), world.position(33283, 31038, 10),
}

local function purify(player)
	if emperor.at(player) == 4 then
		emperor.set(player, { Questline = 5, Mission02 = 2 })
	end
	for _, place in ipairs(pool) do
		world.effect(place, "green rings")
		if places.change(MUDDY_WATER, CLEAR_WATER, place) then
			after(CLEAR_FOR * 1000, places.change, CLEAR_WATER, MUDDY_WATER, place)
		end
	end
end

-- { what is used, on what, what the first turns into, what is said }
local steps = {
	{
		CLAY, SACRED_EARTH, SACRED_CLAY, takes = true,
		says = "You carefully mix the clay with the sacred earth.",
	},
	{
		SACRED_EARTH, CLAY, SACRED_CLAY, takes = true,
		says = "You carefully mix the clay with the sacred earth.",
	},
	{
		SACRED_CLAY, SACRED_BOWL, BOWL_OF_PURIFICATION, takes = true,
		says = "You carefully coat the inside of the wooden bowl with the sacred clay.",
	},
	{
		BOWL_OF_PURIFICATION, MUDDY_WATER, BOWL_OF_WATER,
		says = "Filling the corrupted water into the sacred bowl completly purifies the fluid.",
	},
	{ BOWL_OF_WATER, FIRE_BASIN, SACRED_COAL, effect = "poff" },
}

for _, step in ipairs(steps) do
	on.use({
		type = step[1],
		run = function(use)
			local target = use.target and use.target:is_item() and use.target
			if not target or target:type() ~= step[2] then
				return false
			elseif step.takes and not target:remove(1) then
				return
			end
			use.item:become(step[3])
			if step.says then
				use.player:say(step.says)
			end
			if step.effect then
				world.effect(use.at, step.effect)
			end
		end,
	})
end

on.use({
	type = SACRED_COAL,
	run = function(use)
		local target = use.target and use.target:is_item() and use.target
		if not target or target:action_id() ~= POOL or not use.item:remove(1) then
			return false
		end
		use.player:say("As you give the coal into the pool the corrupted fluid begins to dissolve, leaving purified, refreshing water.")
		purify(use.player)
	end,
})

------------------------------------------------- mission 3: what the keeper was

on.use({
	type = 11360,
	run = function(use)
		if emperor.at(use.player) ~= 7 then
			return false
		elseif findings.take(use.player, { gives = { { emperor.TAIL, 1 } } }) then
			emperor.set(use.player, { Questline = 8, Mission03 = 2 })
		end
	end,
})

------------------------------------------------------- mission 4: the sceptre

-- Each one makes their own, on the altar deep below Banuta.
on.use({
	unique_id = 1053,
	run = function(use)
		local player, parts = use.player, {}
		use.item:become(use.item:type() == places.LEVER and places.PULLED or places.LEVER)
		for _, part in ipairs(emperor.PARTS) do
			parts[#parts + 1] = { part, 1 }
		end
		if emperor.at(player) == 10 and player:exchange({ carried = parts, gives = { { emperor.SCEPTRE, 1 } } }) then
			emperor.set(player, { Questline = 11, Mission04 = 2 })
			world.effect(player:position(), "holy area")
		end
	end,
})

---------------------------------------------- missions 6 and 7: in the ministry

local MAGISTRATI, NOBLES = 4, 6

local function counts(monster, questline, mission, most)
	hunts.each({
		monster = monster,
		party = true,
		run = function(player)
			local killed = emperor.get(player, mission)
			if emperor.at(player) == questline and killed < most then
				emperor.set(player, { [mission] = killed + 1 })
			end
		end,
	})
end

counts("Lizard Magistratus", 23, "Mission06", MAGISTRATI)
counts("Lizard Noble", 24, "Mission07", NOBLES)

------------------------------------------------------ mission 8: in the palace

-- The lifts: the lever takes whoever stands in front of it.
for number, to in pairs({ [3184] = world.position(33082, 31110, 2), [3185] = world.position(33078, 31080, 13) }) do
	on.use({
		unique_id = number,
		run = function(use)
			local lever = use.item
			lever:become(lever:type() == places.LEVER and places.PULLED or places.LEVER)
			for _, creature in ipairs(world.tile(use.item:position():offset(0, 1)):creatures()) do
				if creature:is_player() then
					world.effect(creature:position(), "teleport")
					creature:teleport(to)
					world.effect(to, "teleport")
				end
			end
		end,
	})
end

-- The sealed doors: whoever touches one is on its other side.
on.use({
	type = 11141,
	run = function(use)
		local from = use.player:position()
		local door = use.item:position()
		use.player:teleport(door:offset(0, from.y > door.y and -1 or 1))
		world.effect(from, "poff")
	end,
})

------------------------------------------------ mission 9: the sleeping dragon

on.use({
	type = 11372,
	run = function(use)
		local player = use.player
		if emperor.get(player, "InterdimensionalPotion") ~= 1 and use.item:remove(1) then
			emperor.set(player, { InterdimensionalPotion = 1 })
			world.effect(player:position(), "blue magic")
		end
	end,
})

------------------------------------------------------- mission 12: the wardrobe

on.use({
	unique_id = 3200,
	run = function(use)
		local player = use.player
		if emperor.at(player) == 34 and emperor.get(player, "Mission12") == 0 then
			player:give_outfit("Wayfarer", 0)
			emperor.set(player, { Mission12 = 1 })
			player:message("You have found some clothes in wardrobe")
		else
			player:message("The wardrobe is empty.")
		end
	end,
})

------------------------------------------------------------------- the portals

local function access(name)
	return function(player)
		return emperor.get(player, "TeleportAccess." .. name) > 0
	end
end

local function portal(x, y, z, to, name, may)
	passages.open({ position = world.position(x, y, z), to = to, may = may or access(name) })
end

-- Between the Muggy Plains, the hideout of the rebels and the ministry.
portal(33136, 31248, 6, world.position(33211, 31065, 9), "Rebel")
portal(33211, 31067, 9, world.position(33138, 31248, 6), "Rebel")
portal(33216, 31067, 9, world.position(33078, 31219, 8), "Zlak")
portal(33076, 31218, 8, world.position(33216, 31069, 9), "Zlak")
portal(33076, 31219, 8, world.position(33216, 31069, 9), "Zlak")

-- The one to Zizzle works only with a scale of corruption in its basin.
local SCALE, BASIN = 11673, world.position(33086, 31214, 8)

portal(33084, 31213, 8, world.position(33094, 31122, 12), nil, function(player)
	local works = emperor.get(player, "TeleportAccess.Zizzle")
	local passes = works == emperor.FREE or works == emperor.FOR_A_SCALE and places.take(SCALE, BASIN)
	return passes, "This teleporter constantly flickers. It seems to be instable and completely unworking."
end)
portal(33092, 31122, 12, world.position(33083, 31214, 8), "Zizzle")

-- To the dragon and from him to the realm of the emperor. Who is done with the
-- emperor goes there at once.
local BESIDE_ZIZZLE, INNER_REALM = world.position(33109, 31122, 12), world.position(33028, 31086, 13)
local DONE = 2

portal(33111, 31123, 12, function(player)
	local is_done = emperor.get(player, "TeleportAccess.SleepingDragon") == DONE
	return is_done and INNER_REALM or world.position(33240, 31247, 10)
end, "SleepingDragon")
portal(33240, 31249, 10, BESIDE_ZIZZLE, "SleepingDragon")
for x = 33236, 33242 do
	portal(x, 31220, 10, INNER_REALM, "InnerSanctum")
end
portal(33028, 31084, 13, BESIDE_ZIZZLE, "InnerSanctum")

-- To the emperor himself, below his crystals and from the Muggy Plains.
local BEFORE_THE_EMPEROR, BELOW_THE_CRYSTALS = world.position(33361, 31397, 9), world.position(33071, 31152, 15)

portal(33072, 31150, 15, BEFORE_THE_EMPEROR, "AwarnessEmperor")
portal(33360, 31395, 9, BELOW_THE_CRYSTALS, "AwarnessEmperor")
portal(33365, 31415, 10, BELOW_THE_CRYSTALS, "AwarnessEmperor")
portal(33136, 31249, 6, world.position(33360, 31397, 9), "BossRoom")
portal(33359, 31395, 9, world.position(33138, 31249, 6), "BossRoom")

-- What the bowl of purification is made of: ordinary clay and a chunk of wood.
local MUD, WOOD = 11366, 11339

quests.want("rake", {
	type = MUD,
	run = function(use)
		if use.player:give(CLAY) then
			use.player:say("You dig out a handful of ordinary clay.")
		end
	end,
})

quests.want("obsidian_knife", {
	type = WOOD, carried = true,
	run = function(use, wood)
		if wood:become(SACRED_BOWL) then
			use.player:say("You carve a solid bowl of the chunk of wood.")
		end
	end,
})
