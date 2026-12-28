-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The tasks of the gnomes in the Spike: Gnomilly's in the upper part,
-- Gnombold's in the middle and Gnomargery's in the lower one. Each is taken
-- again a day later.
local hunts, passages = include("quests/hunts"), include("quests/passages")
local at = world.position

local SPIKE = "U10_20.SpikeTaskQuest."

-- Whether a task was taken and still has something to be done.
local function is_on(player, task, goal)
	return player:has_begun(SPIKE .. task) and player:quest(SPIKE .. task) < goal
end

-- One step further. Tells whether that was the last.
local function advance(player, task, goal, gnome)
	local done = player:quest(SPIKE .. task) + 1
	player:set_quest(SPIKE .. task, done)
	return done >= goal, function()
		player:message(("Report the task to %s."):format(gnome))
	end
end

-- A tool of the gnomes used on something of theirs, of type `kind`.
local function tool(kind, on_what, run)
	on.use({
		type = kind,
		run = function(use)
			local target = use.target
			if not target or not target:is_item() or target:type() ~= on_what then
				return false
			end
			return run(use, use.player, target)
		end,
	})
end

-- What was used up comes back by itself.
local function spend(item, into)
	if item:become(into) then
		item:start_fading()
	end
end

----------------------------------------------------------------- the elevators

for mark, to in pairs({
	[4227] = at(32624, 31855, 11),
	[4228] = at(32228, 32596, 8),
	[4229] = at(32237, 32605, 8),
	[4230] = at(32243, 32619, 9),
	[4231] = at(32237, 32605, 9),
	[4232] = at(32240, 32620, 10),
	[4233] = at(32237, 32605, 10),
	[4234] = at(32227, 32598, 11),
	[4235] = at(32237, 32605, 11),
	[4236] = at(32238, 32622, 12),
	[4237] = at(32237, 32605, 12),
	[4238] = at(32244, 32619, 13),
	[4239] = at(32237, 32605, 13),
	[4240] = at(32244, 32588, 14),
	[4241] = at(32237, 32605, 14),
	[4242] = at(32224, 32606, 15),
	[4243] = at(32237, 32605, 15),
}) do
	passages.open({ action_id = mark, to = to })
end

passages.open({
	action_id = 4226,
	to = at(32243, 32598, 8),
	may = function(player)
		return player:is_premium(), "Only premium accounts can use this teleporter."
	end,
})

-------------------------------------------------------------------- the hunts

for _, hunt in ipairs({
	{ "Demon Skeleton", "Spike_Upper_Kill_Main", "Gnomilly", { 32008, 32522, 32365, 32759, 8, 10 } },
	{ "Crystalcrusher", "Spike_Middle_Kill_Main", "Gnombold", { 32100, 32470, 32380, 32725, 11, 12 } },
	{ "Drillworm", "Spike_Lower_Kill_Main", "Gnomargery", { 32120, 32470, 32345, 32710, 13, 15 } },
}) do
	local monster, task, gnome, GOAL = hunt[1], hunt[2], hunt[3], 7
	hunts.each({
		monster = monster,
		party = true,
		within = world.region({ areas = { hunt[4] } }),
		run = function(player)
			if not is_on(player, task, GOAL) then
				return
			end
			local over, report = advance(player, task, GOAL, gnome)
			player:message(("You have slayed %d out of %d %ss."):format(player:quest(SPIKE .. task), GOAL, monster))
			if over then
				report()
			end
		end,
	})
end

-------------------------------------------------------- Gnomilly: the presence

local DETECTOR, TRACK, PRESENCES, NEAR = 19205, "Spike_Upper_Track_Main", 3, 4
local FIRST_CAVE, caves = 8, {}
for floor = FIRST_CAVE, FIRST_CAVE + PRESENCES - 1 do
	caves[floor] = world.region({ areas = { { 32171, 32512, 32352, 32671, floor } } })
end
local presence = {} -- by player number; another one after a restart

local function next_presence(player)
	local place = caves[FIRST_CAVE + player:quest(SPIKE .. TRACK)]:places(1)[1]
	presence[player:number()] = place
	return place
end

-- A bit under 1/tan(67.5°) and over tan(67.5°): between them it is a diagonal.
local FLAT, STEEP = 0.4142, 2.4142
local FAR, VERY_FAR = 100, 275

local function direction_of(dx, dy)
	local slope = dx ~= 0 and math.abs(dy / dx) or math.huge
	local north_south, east_west = dy < 0 and "north" or "south", dx > 0 and "east" or "west"
	if slope < FLAT then
		return east_west
	elseif slope > STEEP then
		return north_south
	end
	return north_south .. "-" .. east_west
end

local function points_to(here, there)
	local dx, dy = there.x - here.x, there.y - here.y
	local level = there.z < here.z and 1 or there.z > here.z and 2 or 3
	if math.abs(dx) <= NEAR and math.abs(dy) <= NEAR then
		return ({ "above you", "below you", "next to you" })[level]
	end
	local distance = math.sqrt(dx * dx + dy * dy)
	local how_far = "very far to the "
	if distance < FAR then
		how_far = ({ "on a higher level to the ", "on a lower level to the ", "to the " })[level]
	elseif distance < VERY_FAR then
		how_far = "far to the "
	end
	return how_far .. direction_of(dx, dy)
end

on.use({
	type = DETECTOR,
	run = function(use)
		local player = use.player
		if not is_on(player, TRACK, PRESENCES) then
			return false
		end
		local here, there = player:position(), presence[player:number()]
		if not there or there.z ~= FIRST_CAVE + player:quest(SPIKE .. TRACK) then
			there = next_presence(player)
			if not there then
				return false
			end
		end
		local found = here.z == there.z and here:distance(there) <= NEAR
		if not found then
			player:message(("The detector points %s."):format(points_to(here, there)))
			return
		end
		local over, report = advance(player, TRACK, PRESENCES, "Gnomilly")
		if not over then
			next_presence(player)
			player:message("You found a malignant presence, the glowing detector signals another presence nearby.")
			return
		end
		presence[player:number()] = nil
		use.item:remove()
		player:message(
			"You found a malignant presence, the glowing detector signals that it does not need any further data."
		)
		report()
	end,
})

---------------------------------------- Gnomilly: the mounds and the pacifiers

local SHOVEL, MOUND, OPENED, DIG = 19203, 19211, 19212, "Spike_Upper_Mound_Main"

-- What comes out of a mound, by the luck of one in a hundred it takes.
local buried = {
	{ 90, "Enraged Soul", "You unearthed a spirit's anger!!!", is_it = true },
	{ 80, "Ghost", "Your crude digging has angered some ancient ghost." },
	{ 70, "Demon Skeleton", "You unearthed some not-so-death creature." },
	{ 50, "Zombie", "You unearthed some not-so-death creature." },
}

tool(SHOVEL, MOUND, function(use, player, mound)
	if not is_on(player, DIG, 1) then
		return false
	end
	spend(mound, OPENED)
	world.effect(use.at, "groundshaker")
	local luck = math.random(100)
	for _, what in ipairs(buried) do
		if luck >= what[1] then
			player:message(what[3])
			world.monster(what[2], use.at)
			if what.is_it then
				local _, report = advance(player, DIG, 1, "Gnomilly")
				use.item:remove()
				report()
			end
			return
		end
	end
	player:message("You've found nothing special.")
end)

local FORK, PACIFIER, CHARGED, TUNE, PACIFIERS = 19204, 19208, 19213, "Spike_Upper_Pacifier_Main", 7

tool(FORK, PACIFIER, function(use, player, pacifier)
	if not is_on(player, TUNE, PACIFIERS) then
		return false
	end
	spend(pacifier, CHARGED)
	world.effect(use.at, "blue sound")
	local over, report = advance(player, TUNE, PACIFIERS, "Gnomilly")
	if over then
		use.item:remove()
		report()
	end
end)

------------------------------------------------- Gnombold: geomantic charges

local CHARGE, NEST = "Spike_Middle_Charge_Main", "Spike_Middle_Nest_Main"
local MONOLITH, CHARGELESS, LODESTONE, HALF, FULL = 19217, 19379, 19207, 19216, 19218
local CHARGES, THROWN_AWAY = 3, 40
local middle = world.region({ areas = { { 32152, 32502, 32365, 32725, 11, 12 } } })

-- The stone takes three charges, one from each monolith, and turns to dust.
-- Then whoever held it has the energy, which the extractor takes out.
local charged = { [LODESTONE] = HALF, [HALF] = FULL }
for _, stone in ipairs({ LODESTONE, HALF, FULL }) do
	tool(stone, MONOLITH, function(use, player, monolith)
		if not is_on(player, CHARGE, 1) then
			return false
		end
		if charged[stone] then
			use.item:become(charged[stone])
		else
			use.item:remove()
			player:set_quest(SPIKE .. CHARGE, 1)
		end
		spend(monolith, CHARGELESS)
		world.effect(use.at, "energy hit")
		local place = math.random(100) <= THROWN_AWAY and middle:places(1)[1]
		if place then
			player:teleport(place)
		end
	end)
end

-- The extractor also makes who has nests to destroy smell like a larva.
local NESTS, LARVA, SMELLS_FOR = 5, 307, 120

on.step_in({
	action_id = 56421,
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		end
		if is_on(player, CHARGE, CHARGES) and player:quest(SPIKE .. CHARGE) >= 1 then
			player:set_quest(SPIKE .. CHARGE, CHARGES)
			player:message("You have charged your body with geomantic energy and can report about it.")
			world.effect(step.position, "energy hit")
		elseif is_on(player, NEST, NESTS) and player:look() ~= LARVA then
			player:disguise_as(LARVA, SMELLS_FOR)
			world.effect(step.position, "energy hit")
		else
			player:teleport(step.from)
		end
	end,
})

------------------------------------------- Gnombold: the nests and mushrooms

local HATCHERY, DESTROYED, HATCHES = 19209, 19210, 40
local brood = { "Spider", "Larva", "Scarab", "Tarantula" }

on.use({
	type = HATCHERY,
	run = function(use)
		local player, nest = use.player, use.item
		if player:look() ~= LARVA or not is_on(player, NEST, NESTS) then
			return false
		end
		local place = nest:position()
		local over, report = advance(player, NEST, NESTS, "Gnombold")
		player:message("You have destroyed a monster nest.")
		if over then
			report()
		end
		if math.random(100) <= HATCHES then
			world.monster(brood[math.random(#brood)], player:position())
		end
		spend(nest, DESTROYED)
		world.effect(place, "poison hit")
	end,
})

local FERTILISER, MUSHROOM, FERTILISE, MUSHROOMS = 19214, 19215, "Spike_Middle_Mushroom_Main", 4
local fertilised = {} -- places, by player number

tool(FERTILISER, MUSHROOM, function(use, player)
	if not is_on(player, FERTILISE, MUSHROOMS) then
		return false
	end
	-- The first of a task forgets those of the one before.
	local begins = player:quest(SPIKE .. FERTILISE) == 0
	local done = not begins and fertilised[player:number()] or {}
	for _, place in ipairs(done) do
		if place == use.at then
			player:message("You have already fertilised this mushroom.")
			return
		end
	end
	done[#done + 1] = use.at
	fertilised[player:number()] = done
	world.effect(use.at, "small plants")
	local over, report = advance(player, FERTILISE, MUSHROOMS, "Gnombold")
	if over then
		fertilised[player:number()] = nil
		use.item:remove()
		report()
	end
end)

------------------------------------------------------ Gnomargery: the hot spot

-- One of the lava pools is the hottest, another one each time the server starts.
local THERMOMETER, MEASURE = 19206, "Spike_Lower_Lava_Main"
local pools = {
	{ 32263, 32481, 32274, 32490, 13 },
	{ 32163, 32558, 32173, 32567, 13 },
	{ 32201, 32667, 32211, 32672, 13 },
	{ 32135, 32606, 32143, 32614, 14 },
	{ 32330, 32519, 32339, 32521, 14 },
	{ 32260, 32697, 32272, 32705, 14 },
	{ 32176, 32493, 32186, 32502, 15 },
	{ 32341, 32577, 32347, 32586, 15 },
	{ 32220, 32643, 32223, 32652, 15 },
}
local hot_spot = world.region({ areas = { pools[math.random(#pools)] } })

on.use({
	type = THERMOMETER,
	run = function(use)
		local player = use.player
		if not is_on(player, MEASURE, 1) then
			return false
		elseif not hot_spot:contains(player:position()) then
			player:message("This is not the hot spot!")
			return
		end
		use.item:remove()
		player:set_quest(SPIKE .. MEASURE, 1)
		world.effect(player:position(), "burning")
		player:message("Whew! That was that hot, it melted the thermometer! At least you've found the hot spot!")
	end,
})
