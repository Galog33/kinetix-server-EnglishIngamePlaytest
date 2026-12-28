-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- King Zelos, the end of Grave Danger. Four knights raise him, each in a hall of
-- its own, and the longer they live the stronger he is. The way between the
-- halls is on the map, and the one to him opens once all four fell.
-- ASSUMED(15.40): the marks, times and numbers, as players tell them or as
-- Canary has them.
local bosses = include("bosses")
local passages = include("quests/passages")
local places = include("quests/places")
local at = world.position
local MINUTE = 60

-- Against him a blow does all of it at the start, half after six minutes and
-- close to nothing after twelve.
local RAISED_IN, LEAST_POWER = 12 * MINUTE, 0.01

-- Brings a monster to each place, and another one some seconds after it died.
-- `fallen(monster)` runs for each that dies.
local function keep(room, name, spots, seconds, fallen)
	for _, place in ipairs(spots) do
		local function call()
			local monster = room:bring(name, place)
			if monster then
				monster:when("death", function(event)
					if fallen then
						fallen(event.creature)
					end
					room:later(seconds, call)
				end)
			end
		end
		call()
	end
end

-- `run(player or monster)` with whoever is that close.
local function around(place, reach, run)
	for _, creature in ipairs(world.around(place, reach)) do
		if creature:health() > 0 then
			run(creature)
		end
	end
end

------------------------------------------------------------ Rewar the Bloody

-- Every few blows he calls two fetters, and nothing hurts him until they fell.
local REWAR = at(33463, 31562, 13)
local FETTERS = { at(33460, 31562, 13), at(33466, 31562, 13) }
local FETTERED, FREE = "Rewar The Bloody Inv", "Rewar The Bloody"
local FETTERS_EVERY = 5 -- percent of his health

local function bring_rewar(room, fell)
	local rewar = room:bring(FREE, REWAR)
	if not rewar then
		return
	end
	local marks, fetters = {}, 0
	for mark = 100 - FETTERS_EVERY, FETTERS_EVERY, -FETTERS_EVERY do
		marks[#marks + 1] = mark
	end
	local function change(kind)
		rewar:become(kind, true)
		rewar:teleport(REWAR)
	end
	local count = bosses.marks(marks, function()
		for _, place in ipairs(FETTERS) do
			local fetter = room:bring("Fetter", place)
			if fetter then
				world.effect(place, "blue magic")
				fetters = fetters + 1
				fetter:when("death", function()
					fetters = fetters - 1
					if fetters == 0 and rewar:exists() then
						change(FREE)
					end
				end)
			end
		end
		if fetters > 0 then
			change(FETTERED)
		end
	end)
	rewar:when("hurt", function(event)
		return fetters > 0 and 0 or count(event)
	end)
	rewar:when("death", fell)
	keep(room, "Risen Soldier", { REWAR:offset(-6, 0), REWAR:offset(6, 0) }, 30)
end

-------------------------------------------------------------- the Red Knight

-- Only the blood that bursts close to him hurts him, and players too.
local RED_KNIGHT = at(33423, 31562, 13)
local BLOOD_REACH, BLOOD_DOES = 1, { 20000, 25000 }
-- Players who dive in their equipment take less.
local BLOOD_HURTS = { 500, 1000 }

local function bring_red_knight(room, fell)
	local knight = room:bring("The Red Knight", RED_KNIGHT)
	if not knight then
		return
	end
	knight:when("death", fell)
	keep(room, "Vampiric Blood", { RED_KNIGHT:offset(-4, -3), RED_KNIGHT:offset(4, -3), RED_KNIGHT:offset(0, 4) }, 8,
		function(blood)
			local place = blood:position()
			for _, spot in ipairs(world.between(place:offset(-1, -1), place:offset(1, 1))) do
				world.effect(spot, "bubbles")
			end
			around(place, BLOOD_REACH, function(creature)
				if creature:number() == knight:number() then
					creature:hurt(math.random(BLOOD_DOES[1], BLOOD_DOES[2]))
				elseif creature:is_player() then
					creature:wound({ element = "drown", from = BLOOD_HURTS[1], to = BLOOD_HURTS[2] })
				end
			end)
		end)
	keep(room, "Risen Soldier", { RED_KNIGHT:offset(-6, 0), RED_KNIGHT:offset(6, 0) }, 30)
end

-------------------------------------------------------- Magnor Mournbringer

-- He breaks into four shards with one life, that burst as they fall.
local MAGNOR = at(33463, 31529, 13)
local SHARDS, SHARD_REACH, SHARD_DOES = 4, 2, { 2000, 2500 }

local function bring_magnor(room, fell)
	local magnor = room:bring("Magnor Mournbringer", MAGNOR)
	if not magnor then
		return
	end
	magnor:when("death", function(event)
		local place = event.creature:position()
		-- Its place is free only once it is gone.
		room:later(0, function()
			local shards = {}
			for _ = 1, SHARDS do
				shards[#shards + 1] = room:bring("Shard Of Magnor", place)
			end
			local left = #shards
			bosses.share_life(shards, function(shard)
				world.effect(shard:position(), "red magic")
				around(shard:position(), SHARD_REACH, function(creature)
					if creature:is_player() then
						creature:wound({ element = "life drain", from = SHARD_DOES[1], to = SHARD_DOES[2], effect = "red magic" })
					end
				end)
				left = left - 1
				if left == 0 then
					fell()
				end
			end)
		end)
	end)
end

--------------------------------------------------------- Nargol the Impaler

-- What he becomes has to fall in half a minute, or he is back.
local NARGOL, MASS_LASTS = at(33423, 31529, 13), 30

local function bring_nargol(room, fell)
	local nargol = room:bring("Nargol The Impaler", NARGOL)
	if not nargol then
		return
	end
	nargol:when("death", function()
		room:later(0, function()
			local mass = room:bring("Regenerating Mass", NARGOL)
			if not mass then
				return
			end
			mass:when("death", fell)
			room:later(MASS_LASTS, function()
				if mass:exists() and mass:health() > 0 then
					mass:vanish()
					bring_nargol(room, fell)
				end
			end)
		end)
	end)
end

-------------------------------------------------------------------- the king

local THRONE = at(33443, 31545, 13)
local VORTEX = 19799
local is_open = false

world.boss_room({
	boss = "King Zelos", at = THRONE,
	lever = at(33484, 31546, 13),
	places = world.between(at(33485, 31544, 13), at(33486, 31548, 13)),
	arrives = at(33443, 31570, 13),
	area = { 33414, 31520, 33474, 31574, 13 }, exit = at(32172, 31918, 8),
	level = 250,
	time = 24 * MINUTE,
	began = function(room, fight)
		is_open = false
		places.put(VORTEX, THRONE)
		local began, left, power = time(), 4, 0
		local function fell()
			left = left - 1
			if left == 0 then
				is_open, power = true, math.max(LEAST_POWER, 1 - (time() - began) / RAISED_IN)
			end
		end
		fight.boss:when("hurt", function() return power end)
		bring_rewar(room, fell)
		bring_red_knight(room, fell)
		bring_magnor(room, fell)
		bring_nargol(room, fell)
		keep(room, "Risen Soldier", { THRONE:offset(-5, 3), THRONE:offset(5, 3), THRONE:offset(0, 6) }, 5)
	end,
	ended = function()
		is_open = false
		places.take(VORTEX, THRONE)
	end,
})

passages.open({
	action_id = 14579, to = at(33443, 31536, 13),
	may = function() return is_open end,
})

-- The vortex under him takes the hex away, and the hex comes to life.
on.step_in({
	position = THRONE,
	run = function(step)
		local player = step.creature
		if player:is_player() and player:is_ill("greater hex") and places.find(VORTEX, THRONE) then
			player:cure("greater hex")
			local place = player:free_place(THRONE, 2)
			local room = world.boss_room_of("King Zelos")
			if place and room.fight then
				room:bring("Unleashed Hex", place)
			end
		end
	end,
})
