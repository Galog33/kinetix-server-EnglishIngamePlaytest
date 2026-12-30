-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Upper Roshamuul: dreams to mend and to soothe, the mines, the cistern, the tea
-- of Morax and the bottles that the first mate left. What each is worth is in
-- `lib/quests/upper_roshamuul.lua`; the stairs of the cistern are with the other
-- passages.
local dreams, hunts, places = include("quests/upper_roshamuul"), include("quests/hunts"), include("quests/places")
local passages, quests, changes = include("quests/passages"), include("tools/quests"), include("world_changes")
local days = include("events/days")
local at = world.position
local MINUTE, HOUR = 60, 3600

local function is_item(thing, kinds)
	return thing and thing:is_item() and (kinds == thing:type() or type(kinds) == "table" and kinds[thing:type()]) or false
end

-- An item of the map that is something else for a while, once someone used it.
local function spend(item, into, seconds)
	return places.turn_for(item, into, seconds)
end

--------------------------------------------------------------------- the hunts

for name, task in pairs(dreams.tasks) do
	if task.monster then
		hunts.each({ monster = task.monster, run = function(player) dreams.advance(player, name) end })
	end
end

---------------------------------------------------------------- broken dreams

-- What glimmers in the plants: what they are once somebody looked, and what
-- else is in them.
local RUBBISH, IRON, TWIG, LEAVES, CRYSTAL = 3126, 3110, 3106, 3129, 16279
local told = {
	[RUBBISH] = "You cut open the eggs, but there's only rubbish inside.",
	[IRON] = "You poke into the thing, but there's only some rubbish inside.",
	[TWIG] = "A twig dropped out of the cypress. It's rubbish.",
	[LEAVES] = "You shook some leaves off the cypress. They're rubbish.",
	[CRYSTAL] = "You shake out the glowing contents, but it's only dew and rubbish.",
}
-- ASSUMED(15.40): which rubbish is in which, but for the cypresses and the eggs.
local glimmers = {
	[20099] = { 20118, CRYSTAL }, [20100] = { 20119, CRYSTAL }, [20101] = { 20116, TWIG, LEAVES },
	[20102] = { 20117, TWIG, LEAVES }, [20103] = { 20111, IRON }, [20104] = { 20112, IRON }, [20105] = { 20109, IRON },
	[20106] = { 20113, CRYSTAL }, [20107] = { 20114, IRON }, [20108] = { 20115, RUBBISH },
}
local BROKEN_DREAM, GLIMMERS_AGAIN = 20029, 5 * MINUTE
local FINDS_A_DREAM, FINDS_RUBBISH = 10, 50 -- ASSUMED(15.40): in percent; players only tell that the first is low

local glimmering = {}
for kind in pairs(glimmers) do
	glimmering[#glimmering + 1] = kind
end

on.use({
	type = glimmering,
	run = function(use)
		local player, plant = use.player, glimmers[use.item:type()]
		spend(use.item, plant[1], GLIMMERS_AGAIN)
		local luck = math.random(100)
		if luck <= FINDS_A_DREAM then
			player:hand(BROKEN_DREAM)
			player:message("You found a broken dream.")
		elseif luck <= FINDS_A_DREAM + FINDS_RUBBISH then
			local rubbish = plant[math.random(2, #plant)]
			player:hand(rubbish)
			player:message(told[rubbish])
		else
			player:message("Nothing happens.")
		end
	end,
})

-- The mouths of the giant faces. ASSUMED(15.40): how often each happens.
local FACES = { [20032] = true, [20036] = true, [20041] = true, [20044] = true }
local CRUMBLES, NIGHTMARE, FACE_RESTS = 40, 25, 3 * MINUTE
local BUTTERFLY, FREES_IN_ALL = "Shimmying Butterfly", 102
local quiet = {} -- until when a face says nothing, by its place

local function key(place)
	return ("%d.%d.%d"):format(place.x, place.y, place.z)
end

on.use({
	type = BROKEN_DREAM,
	run = function(use)
		local player, face = use.player, use.target
		if not is_item(face, FACES) then
			return false
		elseif not dreams.is_on(player, "Mend") then
			return player:refuse("You have no reason to do that.")
		elseif dreams.is_done(player, "Mend") then
			return player:refuse("You freed enough of them. Tell the Dream Butterfly.")
		end
		local place = face:position()
		if (quiet[key(place)] or 0) > time() then
			return player:refuse("You have to wait a while before you can use this face again.")
		end
		use.item:remove(1)
		local luck = math.random(100)
		if luck <= CRUMBLES then
			world.effect(place, "poff")
			return player:message("The Broken Dream crumbles in your hands.")
		end
		quiet[key(place)] = time() + FACE_RESTS
		if luck <= CRUMBLES + NIGHTMARE then
			world.monster("Nightmare", player:position())
			return player:message("Uh-oh. You mended a nightmare.")
		end
		world.monster(BUTTERFLY, player:position())
		world.effect(place, "blue magic")
		player:message("A dream butterfly emerges and flits, flits, flits away. Hurray!")
		dreams.advance(player, "Mend")
		player:count_toward("Dream Wright", FREES_IN_ALL)
	end,
})

------------------------------------------------------------------ what waits

-- One place in the ruins, over the water: from the pond to the chest and from
-- the lake of tar to the bookcase. Players tell of two; the map has this one.
local CHEST, CHEST_AT, BY_CHEST = 2472, at(33685, 32397, 6), at(33686, 32398, 6)
local BOOKCASE, BOOKCASE_AT, BY_BOOKCASE = 2435, at(33688, 32400, 6), at(33687, 32400, 6)
local STAIRS_BACK, TAR_STAIRS = at(33687, 32397, 6), at(33686, 32417, 7)
local BY_POND, BY_TAR = at(33718, 32398, 7), at(33686, 32419, 7)
local CAME_BY = "upper_roshamuul.came_by_pond"

on.startup(function()
	places.put(CHEST, CHEST_AT)
	places.put(BOOKCASE, BOOKCASE_AT)
end)

on.use({
	type = { 20316, 20317, 20318, 20319 },
	run = function(use)
		if dreams.get(use.player, "Mend") ~= dreams.REPORTED then
			return use.player:message("You see nothing but your own reflection.") -- ASSUMED(15.40): the words
		end
		use.player:set_data(CAME_BY, true)
		use.player:teleport(BY_CHEST)
		world.effect(BY_CHEST, "water splash")
	end,
})

passages.open({
	position = TAR_STAIRS, to = BY_BOOKCASE,
	may = function(player) return dreams.get(player, "Soothe") == dreams.REPORTED end,
	passed = function(player) player:set_data(CAME_BY, nil) end,
})

passages.open({
	position = STAIRS_BACK,
	to = function(player) return player:data(CAME_BY) and BY_POND or BY_TAR end,
})

on.use({
	position = CHEST_AT,
	run = function(use)
		if dreams.fetch(use.player, "Mend", dreams.WISHFUL, 2) then
			dreams.add(use.player, "MendTimes")
		end
	end,
})

on.use({
	position = BOOKCASE_AT,
	run = function(use) dreams.fetch(use.player, "Soothe", dreams.DREAD, 3) end,
})

-------------------------------------------------------------------- bad dreams

local PAN, SAND, CRUDE, SONGS, SHIELD = 20048, 20030, 20129, 20050, 5
local RIVER = 20137 -- the only water with dream sand in it
-- ASSUMED(15.40): how often each happens, in percent.
local LOSES_PAN, FINDS_SAND, FINDS_CRUDE = 8, 35, 20

on.use({
	type = PAN,
	run = function(use)
		local player = use.player
		if not is_item(use.target, RIVER) then
			return false
		end
		world.effect(use.at, "water splash")
		local luck = math.random(100)
		if luck <= LOSES_PAN then
			use.item:remove(1)
			player:message("You accidentally drop the pan in the whirling water.")
		elseif luck <= LOSES_PAN + FINDS_SAND then
			player:hand(SAND)
			player:message("You find some dream sand nuggets in your pan.")
		elseif luck <= LOSES_PAN + FINDS_SAND + FINDS_CRUDE then
			player:hand(CRUDE)
			player:message("You found some useless pebbles and crystals.")
		else
			player:message("You sieve the water, but without luck.")
		end
	end,
})

-- Three blossoms hum a part of the song each, and tell of the next.
-- ASSUMED(15.40): the words; players only tell where each of them leads to.
local BLOSSOMS = {
	{ at(33712, 32274, 7), "The blossom hums a tune. The song goes on in the aqueduct." },
	{ at(33682, 32375, 6), "The blossom hums a tune. The song goes on near the waterfall." },
	{ at(33633, 32386, 7), "The blossom hums a tune. The song goes on at the coast." },
}
local ALL_BLOSSOMS = 7

for number, blossom in ipairs(BLOSSOMS) do
	local bit = 2 ^ (number - 1)
	on.use({
		position = blossom[1],
		run = function(use)
			local player = use.player
			local heard = dreams.get(player, "Blossoms")
			world.effect(blossom[1], "green sound")
			if heard == ALL_BLOSSOMS then
				if player:carries(SONGS) > 0 then
					return player:message("You already know the whole song.")
				end
				player:hand(SONGS)
				return player:message("You have learned the whole song and write it down.")
			end
			if math.floor(heard / bit) % 2 == 0 then
				dreams.set(player, "Blossoms", heard + bit)
			end
			player:message(blossom[2])
		end,
	})
end

on.use({
	type = SAND,
	run = function(use)
		local player, target = use.player, use.target
		if not target or target:is_item() or not target:is_monster() or target:name() ~= "Bad Dream" then
			return false
		elseif not dreams.is_on(player, "Soothe") or dreams.is_done(player, "Soothe") then
			return player:refuse("You have no reason to do that.")
		end
		local book = player:worn(SHIELD)
		if not book or book:type() ~= SONGS then
			return player:refuse("You have to hold the song in your hand to sing it.")
		end
		use.item:remove(1)
		world.effect(target:position(), "blue sound")
		target:vanish()
		dreams.advance(player, "Soothe")
		player:message("<humming a disturbing grating tune> - The dream settles down a little.")
	end,
})

--------------------------------------------------------------------- the mines

local BOX, BOX_AT, NEBULISER = 2473, at(33689, 32349, 7), 20049 -- ASSUMED(15.40): where by the entrance; the map has none
local LANTERNS, LANTERN_RESTS, SEES_FOR = { [20095] = 20096, [20097] = 20098 }, 150, 10
local TRACES, TRACES_LEFT, TRACES_REST = 20051, 20128, 5 * MINUTE
local ANCIENT_DREAM, LASTS_FOR = 20047, 9
-- ASSUMED(15.40): how often each happens, in percent.
local REMOVES, FREES = 40, 25

on.startup(function()
	local box = places.put(BOX, BOX_AT)
	if box then
		box:set_attribute("action_id", 100) -- what nobody can move away
	end
end)

on.use({
	position = BOX_AT,
	run = function(use)
		local player = use.player
		if player:wait_left("dream_nebuliser") > 0 then
			return player:message("It is empty.")
		end
		local given, reason = player:give(NEBULISER, 1)
		if not given then
			return player:refuse(reason)
		end
		player:start_wait("dream_nebuliser", 3 * HOUR)
		player:message("You have found a dream nebuliser.")
	end,
})

on.use({
	type = { 20095, 20097 },
	run = function(use)
		spend(use.item, LANTERNS[use.item:type()], LANTERN_RESTS)
		use.player:start_wait("dream_fog", SEES_FOR)
		-- ASSUMED(15.40): the words of this and of who has not used one.
		use.player:message("The fog of the lantern surrounds you. You can see the ancient dreams for a short time.")
	end,
})

on.use({
	type = NEBULISER,
	run = function(use)
		local player, traces = use.player, use.target
		if not is_item(traces, TRACES) then
			return false
		elseif player:wait_left("dream_fog") <= 0 then
			return player:refuse("You cannot see the dream clearly enough. Use a fog lantern first.")
		end
		local place, nebuliser = traces:position(), use.item
		spend(traces, TRACES_LEFT, TRACES_REST)
		local luck = math.random(100)
		if luck <= REMOVES then
			player:hand(ANCIENT_DREAM)
			player:message("You successfully removed an Ancient Dream from the rock.")
			local used = (nebuliser:attribute("action_id") or 0) + 1
			if used >= LASTS_FOR then
				nebuliser:remove(1)
				player:message("The dream nebuliser breaks.")
			else
				nebuliser:set_attribute("action_id", used)
			end
		elseif luck <= REMOVES + FREES then
			world.monster(math.random(2) == 1 and "Feversleep" or "Terrorsleep", place)
			player:message("The nebuliser accidentally liberated hostile living energy.")
		else
			player:hand(CRUDE)
			world.effect(place, "poff")
			player:message("You blasted the dream to pieces.")
		end
	end,
})

------------------------------------------------------------------- the cistern

-- The map has these stairs over nothing.
local FLOOR = 19825
on.startup(function()
	for _, stairs in ipairs({
		at(33669, 32268, 8), at(33680, 32257, 8), at(33672, 32257, 8), at(33703, 32288, 8), at(33665, 32279, 8),
		at(33666, 32275, 8), at(33698, 32284, 8),
		at(33668, 32273, 10), at(33676, 32279, 10), at(33700, 32292, 10), at(33672, 32295, 10),
	}) do
		places.put(FLOOR, stairs)
	end
end)

local PENDULUM, SPINES, SPINE_GROWS = 20141, { 20191, 20192, 20193 }, MINUTE
local IS_SPINE = { [20191] = true, [20192] = true, [20193] = true }

on.use({
	type = SPINES,
	run = function(use)
		use.player:message("Ouch! Maybe if you had the right tool, the spine wouldn't sting you.")
	end,
})

local LEVER, WHEEL_RESTS = 9110, 2 * MINUTE
local WHEELS = { at(33677, 32276, 8), at(33676, 32281, 8), at(33699, 32262, 8) }
local ALL_WHEELS = 7
local pulled = {}

on.startup(function()
	for _, place in ipairs(WHEELS) do
		places.put(LEVER, place)
	end
end)

for number, place in ipairs(WHEELS) do
	local bit = 2 ^ (number - 1)
	on.use({
		position = place,
		run = function(use)
			local player = use.player
			if not dreams.is_on(player, "Waters") then
				return player:refuse("You have no reason to do that.")
			elseif (pulled[number] or 0) > time() then
				return player:refuse("The lever does not move yet.")
			end
			pulled[number] = time() + WHEEL_RESTS
			local wheels = dreams.get(player, "Wheels")
			if math.floor(wheels / bit) % 2 == 0 then
				dreams.set(player, "Wheels", wheels + bit)
			end
			player:say("The water wheel powers up again.")
		end,
	})
end

-- The chamber of the shiversleeps, for one player at a time.
local CHAMBER = world.region({ areas = { { 33677, 32256, 33702, 32278, 10 } } })
local GATE, INSIDE, SAFE_ZONE = at(33675, 32274, 11), at(33693, 32266, 10), at(33673, 32279, 11)
local SLEEPER, SLEEPERS = "Shiversleep", 3
local VORTEX, VORTEX_AT = 19800, at(33680, 32271, 10) -- ASSUMED(15.40): the place; the map has none
local STAY = 10 * MINUTE -- ASSUMED(15.40): how long
local REWARD, BONES, BONES_AT = at(33682, 32272, 11), 4285, at(33682, 32271, 11)
local OUTSIDE = at(33675, 32304, 7)
local HYPNOTISED = "upper_roshamuul.hypnotised"
local visit = 0

on.startup(function()
	places.put(VORTEX, VORTEX_AT)
	places.put(BONES, BONES_AT)
end)

-- Whoever stays for too long is back in the safe zone.
passages.open({
	position = GATE, to = INSIDE,
	may = function(player)
		if not dreams.is_on(player, "Waters") or dreams.get(player, "Wheels") < ALL_WHEELS then
			return false, "You have to power up all the water wheels first."
		elseif #CHAMBER:players() > 0 then
			return false, "Someone is already in there."
		end
		return true
	end,
	passed = function(player)
		CHAMBER:remove_monsters()
		player:set_data(HYPNOTISED, 0)
		for _ = 1, SLEEPERS do
			world.monster(SLEEPER, INSIDE)
		end
		visit = visit + 1
		local this = visit
		after(STAY * 1000, function()
			if this == visit then
				for _, late in ipairs(CHAMBER:players()) do
					late:teleport(SAFE_ZONE)
				end
				CHAMBER:remove_monsters()
			end
		end)
	end,
})

-- A spine grows back once nobody stands there.
local function grow_again(kind, place)
	after(SPINE_GROWS * 1000, function()
		if #world.tile(place):creatures() > 0 then
			return grow_again(kind, place)
		end
		places.put(kind, place)
	end)
end

on.use({
	type = PENDULUM,
	run = function(use)
		local player, target = use.player, use.target
		if is_item(target, IS_SPINE) then
			local kind, place = target:type(), target:position()
			target:remove()
			world.effect(place, "poff")
			grow_again(kind, place)
			return
		elseif not target or target:is_item() or not target:is_monster() or target:name() ~= SLEEPER then
			return false
		end
		local place = target:position()
		target:vanish()
		world.monster(BUTTERFLY, place)
		player:set_data(HYPNOTISED, (player:data(HYPNOTISED) or 0) + 1)
		player:say("The shiversleep believes itself to be a butterfly.")
	end,
})

passages.open({
	position = VORTEX_AT, to = REWARD,
	may = function(player)
		return (player:data(HYPNOTISED) or 0) >= SLEEPERS, "The shiversleeps are still awake."
	end,
	passed = function(player)
		CHAMBER:remove_monsters()
		player:say("<cough> What a foul stench! Best get out quickly.")
	end,
})

on.use({
	position = BONES_AT,
	run = function(use)
		local player = use.player
		if (player:data(HYPNOTISED) or 0) < SLEEPERS or dreams.get(player, "Waters") ~= dreams.ON then
			return player:message("It is empty.")
		end
		local given, reason = player:give(dreams.WISHFUL, 1)
		if not given then
			return player:refuse(reason)
		end
		player:set_data(HYPNOTISED, nil)
		dreams.set(player, "Waters", dreams.REPORTED)
		dreams.set(player, "Wheels", 0)
		player:message("You have found an essence of wishful thinking.")
	end,
})

passages.open({ position = at(33682, 32273, 11), to = OUTSIDE })

------------------------------------------------------------------- a cup of tea

local LEAF_BOWL, SPOON, CUP, FILLED = 20190, 20189, 20094, 20210
local POTTERY = {
	[LEAF_BOWL] = { at(33737, 32296, 6), at(33673, 32359, 6), at(33601, 32390, 7) },
	[SPOON] = { at(33712, 32418, 7), at(33729, 32380, 7), at(33663, 32421, 7) },
	[CUP] = { at(33682, 32264, 9), at(33674, 32280, 11), at(33693, 32362, 9) },
}
local WITH_WATER, STIRRED = 1, 2 -- how far the tea is

for kind, where in pairs(POTTERY) do
	on.use({
		position = where,
		run = function(use)
			local player = use.player
			if player:carries(kind) > 0 or kind == CUP and player:carries(FILLED) > 0 then
				return player:message("There is nothing else of use.")
			end
			local given, reason = player:give(kind, 1)
			if not given then
				return player:refuse(reason)
			end
			player:message(("You have found a %s."):format(given[1]:name()))
		end,
	})
end

on.use({
	type = LEAF_BOWL,
	run = function(use)
		if not is_item(use.target, CUP) then
			return false
		end
		use.item:remove(1)
		use.target:become(FILLED)
	end,
})

on.use({
	type = FILLED,
	run = function(use)
		if not is_item(use.target, RIVER) then
			return false
		end
		use.item:set_attribute("action_id", WITH_WATER)
		world.effect(use.at, "water splash")
		use.player:message("You fill the cup with water of the Dream Sand River.") -- ASSUMED(15.40): the words
	end,
})

on.use({
	type = SPOON,
	run = function(use)
		local cup = use.target
		if not is_item(cup, FILLED) then
			return false
		elseif (cup:attribute("action_id") or 0) ~= WITH_WATER then
			return use.player:refuse("There is no water in it.")
		end
		cup:set_attribute("action_id", STIRRED)
		use.item:remove(1)
		use.player:message("You stir the tea.") -- ASSUMED(15.40): the words
	end,
})

-- His bed. ASSUMED(15.40): the map lacks the place of his dream, so whoever
-- sleeps there with the tea finds him where he sits.
local BED_AT, BY_MORAX = at(33580, 32367, 5), at(33627, 32344, 6)

on.use({
	position = BED_AT,
	run = function(use)
		local player = use.player
		if player:carries(FILLED) == 0 or dreams.get(player, "TeaDone") > 0 then
			return player:message("You are not tired.")
		end
		dreams.set(player, "Tea", dreams.ON)
		player:teleport(BY_MORAX)
		world.effect(BY_MORAX, "purple smoke")
		player:message("You fall asleep and find yourself in the dream of Morax.")
	end,
})

------------------------------------------------------------ the first mate

local BOTTLE = 20168
local MESSAGES = {
	{ "Three", at(33497, 32567, 7) }, { "green", at(33487, 32549, 7) }, { "you", at(33486, 32530, 7) },
	{ "will", at(33498, 32473, 7) }, { "show", at(33516, 32443, 7) }, { "where", at(33728, 32460, 7) },
	{ "in", at(33699, 32505, 7) }, { "to", at(33684, 32526, 7) }, { "bedded", at(33676, 32533, 7) },
	{ "stones", at(33616, 32539, 7) }, { "dig.", at(33576, 32565, 7) },
}
local ALL_BOTTLES = 2 ^ #MESSAGES - 1
local FISHES_IT = 40 -- ASSUMED(15.40): in percent
local DAY = 24 * HOUR

-- One of them floats each day.
changes.daily("upper_roshamuul.bottle", {
	apply = function()
		local today = math.floor(days.save_before(time()) / DAY) % #MESSAGES + 1
		for number, message in ipairs(MESSAGES) do
			if number == today then
				places.put(BOTTLE, message[2])
			else
				places.take(BOTTLE, message[2])
			end
		end
	end,
})

quests.want({ "fishing_rod", "mechanical_fishing_rod" }, {
	type = BOTTLE,
	run = function(use, bottle)
		local player, place = use.player, bottle:position()
		for number, message in ipairs(MESSAGES) do
			if message[2] == place then
				world.effect(place, "energy loss")
				player:message("You cast your fishing rod to see if you can catch the bottle.")
				if math.random(100) > FISHES_IT then
					return
				end
				player:message(("You find a letter inside the bottle. It says: '%s'"):format(message[1]))
				local found, bit = dreams.get(player, "Bottles"), 2 ^ (number - 1)
				if math.floor(found / bit) % 2 == 0 then
					found = found + bit
					dreams.set(player, "Bottles", found)
					if found == ALL_BOTTLES then
						player:message("You have found all messages in this puzzle, now you can piece together all the clues.")
					end
				end
				return
			end
		end
		return false
	end,
})

-- Three stones, bedded in green. ASSUMED(15.40): the map lacks the cave below
-- it, so what is left of him lies right under the ground. The words are ours.
local GRAVE = at(33677, 32511, 7)
local NOTES = 2819
local PAGES = {
	"We were twenty as we landed here. Marv, our captain, drove us on against that wall, whatever it took. "
		.. "He won a broken ring in a game once, and here he found how to mend it.",
	"It changed him. Who stood up against him is dead, and he left me here with quill and ink. "
		.. "There are other rings! He wants you to\n\nHan, once first mate of the Primordia",
}

quests.want("shovel", {
	position = GRAVE,
	run = function(use)
		local player = use.player
		if dreams.get(player, "Bottles") ~= ALL_BOTTLES or dreams.get(player, "FirstMate") > 0 then
			return false
		end
		local given, reason = player:give({ { NOTES, 1 }, { NOTES, 1 } })
		if not given then
			return player:refuse(reason)
		end
		for number, page in ipairs(given) do
			page:set_attribute("text", PAGES[number])
		end
		dreams.set(player, "FirstMate", 1)
		world.effect(use.at, "poff")
		player:message("You dig up the remains of a sailor. There are two pages in his bony hand.")
		player:achieve("Nevermending Story")
	end,
})
