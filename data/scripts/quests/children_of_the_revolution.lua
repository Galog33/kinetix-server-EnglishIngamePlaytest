-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Children of the Revolution.
local findings, passages, places = include("quests/findings"), include("quests/passages"), include("quests/places")
local tools, doorway = include("tools/common"), include("doorway")
local rebels = include("quests/rebel_chores")
local at = world.position

local CHILDREN = "U8_54.ChildrenOfTheRevolution."
local QUESTLINE = CHILDREN .. "Questline"

-- The door of Zalamon, for who fights beside him. By its number, as other
-- doors of its type ask for a number that this one does not have.
local DOOR, CLOSED, OPEN = 3170, 9874, 9875

local function may_see_him(player)
	return player:quest("U8_54.TheNewFrontier.Mission08") >= 2 and player:quest("U8_6.WrathOfTheEmperor.Mission11") < 2
end

on.use({
	unique_id = DOOR,
	run = function(use)
		local door, player = use.item, use.player
		if door:type() ~= CLOSED then
			doorway.close(door, CLOSED)
		elseif may_see_him(player) then
			doorway.open(door, OPEN)
			player:teleport(door:position())
		else
			player:message("The door seems to be sealed against unwanted intruders.")
		end
	end,
})

on.step_in({
	unique_id = DOOR,
	run = function(step)
		if step.creature:is_player() and not may_see_him(step.creature) then
			step.creature:teleport(step.from)
		end
	end,
})

-- The way between Zao and the tomb of the army.
for _, way in ipairs({
	{ at(33356, 31124, 7), at(33261, 31077, 8) },
	{ at(33261, 31076, 8), at(33356, 31126, 7) },
}) do
	passages.open({
		position = way[1],
		to = way[2],
		may = function(player)
			return player:quest(CHILDREN .. "teleportAccess") == 1
		end,
	})
end

-------------------------------------------------------- mission 1: corruption

on.step_in({
	position = at(33177, 31193, 7),
	run = function(step)
		local player = step.creature
		if player:is_player() and player:quest(QUESTLINE) == 4 then
			player:set_quest(CHILDREN .. "Mission01", 2)
			player:set_quest(QUESTLINE, 5)
			player:say("The temple has been corrupted and is lost. Zalamon should be informed about this as soon as possible.")
		end
	end,
})

------------------------------------------ mission 2: imperial secret weapons

for _, building in ipairs({
	{
		{ at(33229, 31157, 7), at(33230, 31157, 7) },
		"SpyBuilding01",
		"An impressive ammount of fish is stored here.",
	},
	{
		at(33228, 31151, 8),
		"SpyBuilding02",
		"A seemingly endless array of weapon stretches before you into the darkness.",
	},
	{
		{ at(33257, 31174, 7), at(33258, 31174, 7) },
		"SpyBuilding03",
		"These barracks seem to be home for quite a lot of soldiers.",
	},
}) do
	on.step_in({
		position = building[1],
		run = function(step)
			local player = step.creature
			if player:is_player() and player:quest(QUESTLINE) == 7 and player:quest(CHILDREN .. building[2]) < 1 then
				player:set_quest(CHILDREN .. "Mission02", player:quest(CHILDREN .. "Mission02") + 1)
				player:set_quest(CHILDREN .. building[2], 1)
				player:say(building[3])
			end
		end,
	})
end

-------------------------------------------------- mission 3: the killing fields

local FLASK, RICE_FIELD = 10183, 8012

findings.add({
	position = at(33318, 31410, 8),
	quest = QUESTLINE,
	from = 9,
	gives = { { FLASK, 1 } },
	found = "You have found a flask of poison.",
	empty = "The chest is empty.",
})

on.use({
	type = FLASK,
	run = function(use)
		local player, field = use.player, use.target
		if not field or not field:is_item() or field:action_id() ~= RICE_FIELD then
			return false
		end
		if player:quest(QUESTLINE) ~= 10 or not use.item:remove(1) then
			return false
		end
		player:set_quest(QUESTLINE, 11)
		player:set_quest(CHILDREN .. "Mission03", 2)
		player:say(
			"The rice has been poisoned. This will weaken the Emperor's army significantly. "
				.. "Return and tell Zalamon about your success."
		)
	end,
})

------------------------------------------------- mission 4: the way of stones

local SYMBOLS = CHILDREN .. "StrangeSymbols"

on.step_in({
	position = at(33357, 31123, 5),
	run = function(step)
		local player = step.creature
		if player:is_player() and player:quest(SYMBOLS) < 1 and player:quest(CHILDREN .. "Mission03") >= 2 then
			player:set_quest(CHILDREN .. "Mission04", 2)
			player:set_quest(SYMBOLS, 1)
			player:say("A part of the floor before you displays an arrangement of strange symbols.")
		end
	end,
})

-- Five levers, each turning some of the four symbols over.
local OIL, READY, PULLED, SPRINGS_BACK_AFTER = 10189, 9125, 9126, 5
local symbols = {
	{ at(33352, 31126, 5), 9935, 9933 },
	{ at(33353, 31126, 5), 9936, 9937 },
	{ at(33354, 31126, 5), 9939, 9934 },
	{ at(33355, 31126, 5), 9929, 9938 },
}
local solution = { 9933, 9936, 9939, 9938 }
local levers = {
	{ at(33349, 31123, 5), turns = { 1, 2, 4 } },
	{ at(33349, 31124, 5), turns = { 1, 2, 4 } },
	{ at(33349, 31125, 5), turns = { 3, 4 } },
	{ at(33349, 31126, 5), turns = { 2, 3 } },
	{ at(33349, 31127, 5), turns = { 1, 3 } },
}

local function is_lever(place)
	for _, lever in ipairs(levers) do
		if lever[1] == place then
			return true
		end
	end
	return false
end

on.use({
	type = OIL,
	run = function(use)
		local player = use.player
		if not use.at or not is_lever(use.at) or player:quest(QUESTLINE) ~= 13 or not use.item:remove(1) then
			return false
		end
		player:set_quest(QUESTLINE, 14)
		player:set_quest(CHILDREN .. "Mission04", 4)
		player:say("Due to being extra greasy, the leavers can now be moved.")
	end,
})

for _, lever in ipairs(levers) do
	on.use({
		position = lever[1],
		run = function(use)
			local player = use.player
			if use.item:type() == READY then
				tools.change_for(SPRINGS_BACK_AFTER, use.item, PULLED)
			end
			if player:quest(QUESTLINE) ~= 14 then
				return
			end
			for _, number in ipairs(lever.turns) do
				local symbol = symbols[number]
				if not places.change(symbol[2], symbol[3], symbol[1]) then
					places.change(symbol[3], symbol[2], symbol[1])
				end
			end
			for number, kind in ipairs(solution) do
				if not places.find(kind, symbols[number][1]) then
					return
				end
			end
			player:say("After a cracking noise a deep humming suddenly starts from somewhere below.")
			player:set_quest(QUESTLINE, 17)
			player:set_quest(CHILDREN .. "Mission04", 5)
		end,
	})
end

---------------------------------------------------- mission 5: the phantom army

-- Four who fought this far stand in the ranks of the army. The hatch opens,
-- and the army comes in waves.
local RANKS = { at(33258, 31080, 8), at(33266, 31084, 8), at(33259, 31089, 8), at(33263, 31093, 8) }
local HATCH, OPEN_HATCH, hatch = 1897, 1977, at(33265, 31116, 8)
local STAIRS, BROKEN_STAIRS, way_out = 566, 8281, at(33265, 31116, 7)
local WAVE_EVERY, SIZE, waves = 30, 20, { "Eternal Guardian", "Eternal Guardian", "Eternal Guardian", "Lizard Chosen" }
local camp, zalamon = { west = 33252, north = 31105, east = 33288, south = 31134 }, at(33353, 31410, 8)
local field = world.region({ areas = { { 33242, 31093, 33294, 31145, 0, 7 } } })
local ENDS_AFTER, marches = (#waves + 1) * WAVE_EVERY, false

-- For the mission, or each week for the task.
local function may_march(player)
	return player:quest(QUESTLINE) == 19 or rebels.strike.current(player) ~= nil and not rebels.strike.is_done(player)
end

local function summon(monster)
	for _ = 1, SIZE do
		local place = at(math.random(camp.west, camp.east), math.random(camp.north, camp.south), 7)
		if world.monster(monster, place) then
			world.effect(place, "teleport")
		end
	end
end

local function finish()
	marches = false
	for _, player in ipairs(field:players()) do
		player:teleport(zalamon)
		world.effect(zalamon, "teleport")
		if player:quest(QUESTLINE) == 19 then
			player:set_quest(QUESTLINE, 20)
		end
		rebels.strike.advance(player, "strike")
	end
	field:remove_monsters()
end

on.step_in({
	position = RANKS,
	run = function(step)
		if marches or not step.creature:is_player() or not may_march(step.creature) then
			return
		end
		local there = {}
		for _, rank in ipairs(RANKS) do
			for _, creature in ipairs(world.tile(rank):creatures()) do
				if creature:is_player() then
					there[#there + 1] = creature
					break
				end
			end
		end
		for _, player in ipairs(there) do
			player:say("A clicking sound tatters the silence.")
		end
		if #there < #RANKS then
			return
		end
		marches = true
		step.creature:say(
			"The army is complete again. You hear a hatch opening elsewhere, followed by a grinding sound.",
			at(33261, 31081, 8)
		)
		places.change(HATCH, OPEN_HATCH, hatch)
		after(WAVE_EVERY * 1000, function()
			places.change(OPEN_HATCH, HATCH, hatch)
		end)
		for number, monster in ipairs(waves) do
			after(number * WAVE_EVERY * 1000, function()
				summon(monster)
			end)
		end
		after(ENDS_AFTER * 1000, finish)
	end,
})

on.step_in({
	position = hatch,
	run = function(step)
		local player = step.creature
		if not player:is_player() or not places.find(OPEN_HATCH, hatch) then
			return
		end
		local stairs = places.find(STAIRS, way_out)
		if stairs then
			tools.change_for(ENDS_AFTER, stairs, BROKEN_STAIRS)
		end
		player:say("The area around the gate is suspiciously quiet, you have a bad feeling about this.")
		if player:quest(CHILDREN .. "Mission05") == 1 then
			player:set_quest(CHILDREN .. "Mission05", 2)
		end
	end,
})

-------------------------------------------------- after the quests: supplies

local SUPPLIES = rebels.supplies

-- Racks and fish hanging on the walls of Chaochai.
local RACKS, HANGING_FISH = { 10062, 10063 }, { 6984, 10245, 10246 }
local CHAOCHAI = world.region({ areas = { { 33222, 31146, 33264, 31178, 7, 8 } } })

-- Gives `count` of them to who is on the task and has none yet.
local function gather(types, kind, count, found)
	on.use({
		type = types,
		run = function(use)
			local player = use.player
			if not CHAOCHAI:contains(use.item:position()) or not SUPPLIES.current(player) then
				return false
			elseif player:carries(kind) > 0 or SUPPLIES.is_done(player) and kind == rebels.FISH then
				player:message("You have already taken enough.")
			else
				player:hand(kind, count)
				player:message(found)
			end
		end,
	})
end
-- ASSUMED(15.40): the words of both.
gather(RACKS, rebels.CRATE, 1, "You have found a weapons crate.")
gather(HANGING_FISH, rebels.FISH, 2, "You have found two corned fish.")

-- One of the fish goes to the prisoners, through the bars of their cage.
local CAGE = world.region({ areas = { { 33259, 31157, 33263, 31161, 7 } } })

on.use({
	type = rebels.FISH,
	run = function(use)
		local player = use.player
		if not use.at or not CAGE:contains(use.at) or not SUPPLIES.current(player) or SUPPLIES.is_done(player) then
			return false
		elseif use.item:remove(1) then
			SUPPLIES.advance(player, "supplies")
			-- ASSUMED(15.40): the words.
			player:message("The prisoners gratefully take the fish.")
			player:achieve("Vive la Resistance")
		end
	end,
})

----------------------------------------------- after the quests: strange plants

local COLLECT, fruits = rebels.collect, {}
for _, fruit in pairs(rebels.plants) do
	fruits[fruit] = true
end

-- ASSUMED(15.40): the words when a plant gives nothing.
on.use({
	type = include("items").types(rebels.plants),
	run = function(use)
		local player, fruit = use.player, rebels.plants[use.item:type()]
		if not COLLECT.current(player) or COLLECT.is_done(player) then
			return false
		elseif player:carries(fruit) > 0 or rebels.has_tasted(player, fruit) then
			player:message("You already have what this plant gives.")
		else
			player:hand(fruit)
		end
	end,
})

on.use({
	type = include("items").types(fruits),
	run = function(use)
		local player, fruit = use.player, use.item:type()
		if not use.item:remove(1) then
			return
		end
		world.effect(player:position(), "green rings")
		-- ASSUMED(15.40): the sound.
		player:say("Munch.")
		if COLLECT.current(player) and rebels.taste(player, fruit) >= rebels.KINDS then
			COLLECT.advance(player, "collect")
		end
	end,
})
