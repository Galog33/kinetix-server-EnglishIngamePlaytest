-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Ferumbras' Ascension: the seals of the Ruthless Seven, what guards each of
-- them, the parts of the Godbreaker and the reward. The bosses are in
-- `../fights/ferumbras_ascension.lua`.
-- ASSUMED(15.40): as players tell on TibiaWiki; the numbers that nobody tells,
-- such as how long a room stays changed, are ours.
local places, passages = include("quests/places"), include("quests/passages")
local findings, quests = include("quests/findings"), include("tools/quests")

local at = world.position
local MINUTE = 60
local ASCENSION = "U10_90.FerumbrasAscension."

local function has(player, name, value)
	return player:quest(ASCENSION .. name) >= (value or 1)
end

local function set(player, name, value)
	player:set_quest(ASCENSION .. name, value or 1)
end

-- Puts something back as it was after so many seconds.
local function back(from, into, place, seconds)
	after(seconds * 1000, function() places.change(from, into, place) end)
end

------------------------------------------------------- the parts of the Godbreaker

local ROD, THUNDER = 22182, "thunder"
local PARTS = {
	[22174] = "Razzagorn", [22175] = "Ragiaz", [22176] = "Zamulosh", [22177] = "Mazoran",
	[22178] = "Tarbaz", [22179] = "Shulgrax", [22180] = "Plagirath",
}

on.use({
	type = ROD,
	run = function(use)
		local player, part = use.player, use.target and use.target:is_item() and PARTS[use.target:type()]
		if not part then
			return false
		elseif has(player, part) then
			return player:message("You already teleported this part of the Godbreaker to Mazarius.")
		end
		set(player, part)
		world.effect(use.at, "death area")
		player:teleport(player:position():offset(0, 0, -1))
		world.effect(player:position(), THUNDER)
	end,
})

local function has_every_part(player)
	for _, part in pairs(PARTS) do
		if not has(player, part) then
			return false
		end
	end
	return true
end

-- Around each part something glimmers.
local GLIMMER, GLIMMERS = 73, {
	at(33472, 32383, 13), at(33469, 32382, 13), at(33463, 32385, 13), at(33468, 32387, 13), at(33359, 32431, 13),
	at(33356, 32433, 13), at(33363, 32435, 13), at(33354, 32437, 13), at(33614, 32671, 15), at(33619, 32672, 15),
	at(33608, 32669, 15), at(33611, 32676, 15), at(33672, 32748, 13), at(33678, 32751, 13), at(33675, 32753, 13),
	at(33684, 32754, 13), at(33205, 31502, 13), at(33203, 31506, 13), at(33198, 31506, 13), at(33211, 31504, 13),
	at(33426, 32844, 13), at(33427, 32849, 13), at(33421, 32847, 13), at(33429, 32845, 13), at(33453, 32811, 14),
	at(33461, 32810, 14), at(33458, 32813, 14), at(33464, 32817, 14),
}

on.every(3, function()
	for _, place in ipairs(GLIMMERS) do
		world.effect(place, GLIMMER)
	end
end)

------------------------------------------------------------------- Mazarius' house

local LEVEL = 150

local function is_strong(player)
	return player:level() >= LEVEL, "You need to be at least level 150 to enter."
end

-- Who has the seven parts finds the house without him.
passages.open({
	action_id = 24837, may = is_strong,
	to = function(player) return at(33275, 32390, has_every_part(player) and 9 or 8) end,
})

passages.open({
	action_id = 24838, to = at(33319, 32317, 13),
	may = function(player)
		local strong, reason = is_strong(player)
		if not strong then
			return false, reason
		end
		return has(player, "Access"), "This portal is not yet strong enough to breach the destination dimension."
	end,
})

passages.open({
	position = at(33271, 32395, 7), effect = false,
	to = function(player) return at(33271, 32396, has_every_part(player) and 9 or 8) end,
	passed = function(player) player:turn("south") end,
})

passages.open({
	position = at(33271, 32395, 9), effect = false, to = at(33271, 32394, 7),
	passed = function(player) player:turn("north") end,
})

----------------------------------------------------------------------- the seals

local UNWORTHY = "You not proven your worth. There is no escape for you here."
local flower_passes = {} -- who may enter the seal of Shulgrax for now, by name

local SEALS = {
	{ mark = 24839, boss = "Tarbaz", to = at(33419, 32841, 11) },
	{ mark = 24840, boss = "Ragiaz", to = at(33452, 32356, 13) },
	{ mark = 24841, boss = "Plagirath", to = at(33230, 31493, 13) },
	{ mark = 24842, boss = "Razzagorn", to = at(33380, 32454, 14) },
	{ mark = 24843, boss = "Zamulosh", to = at(33680, 32736, 11) },
	{
		mark = 24844, boss = "Mazoran", to = at(33593, 32658, 14),
		may = function(player) return has(player, "Elements.Done", 4) end,
	},
	{
		mark = 24845, boss = "Shulgrax", to = at(33436, 32800, 13),
		may = function(player) return flower_passes[player:name()] ~= nil end,
	},
	{ mark = 24846, boss = "Ascending Ferumbras", to = at(33270, 31474, 14), says = "The portal leads you to the final challenge." },
}

for _, seal in ipairs(SEALS) do
	passages.open({
		action_id = seal.mark, to = seal.to,
		may = function(player)
			if seal.may and not seal.may(player) then
				return false, UNWORTHY
			end
			return player:boss_wait_left(seal.boss) <= 0, "You have to wait to challenge this enemy again!"
		end,
		passed = seal.says and function(player) player:message(seal.says) end,
	})
end

local NOT_YET = "You don't have access to this teleport yet."

passages.open({
	action_id = 53800, to = at(33238, 31477, 13),
	may = function(player) return has(player, "TheLordOfTheLiceAccess"), NOT_YET end,
})
passages.open({
	action_id = 53801, to = at(33437, 32443, 15),
	may = function(player) return has(player, "TheShatterer"), NOT_YET end,
})

------------------------------------------------------- Ragiaz: the dried well

-- Four things for the well, the flame of the statue put out and the old rite
-- read there open the lower tunnels.
local RING_GRAVE, SIGNET_RING = 53803, 22170

quests.want("shovel", {
	action_id = RING_GRAVE,
	run = function(use, _, tile)
		if has(use.player, "Ring") then
			return false
		end
		use.player:hand(SIGNET_RING)
		set(use.player, "Ring")
		world.effect(tile.position, "poff")
	end,
})

local GRAVE_FLOWERS, PICKED, GROW_AFTER = 22873, 22874, 30

on.use({
	type = GRAVE_FLOWERS,
	run = function(use)
		local place = use.item:position()
		use.item:become(PICKED)
		use.player:hand(3661)
		back(PICKED, GRAVE_FLOWERS, place, GROW_AFTER)
	end,
})

local OFFERINGS = {
	[3661] = { "Flower", "grave flower" }, [9685] = { "Vampire", "vampire teeth" },
	[22158] = { "Bone", "bones" }, [SIGNET_RING] = { "Ring2", "signet ring" },
}
local WELL = { -- dried, with blood, and where
	{ 2094, 22166, at(33421, 32383, 12) }, { 2095, 22167, at(33422, 32383, 12) },
	{ 2096, 22168, at(33421, 32384, 12) }, { 2097, 22169, at(33422, 32384, 12) },
}
local STATUE, FLAME, DOUSED, STAYS_DARK, BLOOD_FLOWS = at(33415, 32379, 12), 22161, 22163, 5 * MINUTE, 30
local RITE, NEAR_WELL = 22160, 3

local function is_well(place)
	for _, part in ipairs(WELL) do
		if part[3] == place then
			return true
		end
	end
	return false
end

local function gave_all(player)
	for _, offering in pairs(OFFERINGS) do
		if not has(player, offering[1]) then
			return false
		end
	end
	return true
end

on.use({
	type = { 3661, 9685, 22158, SIGNET_RING },
	run = function(use)
		local player, offering = use.player, OFFERINGS[use.item:type()]
		if not use.at or not is_well(use.at) then
			return false
		elseif has(player, offering[1]) then
			return player:say(("You already put the %s on the blood well."):format(offering[2]))
		end
		use.item:remove(1)
		set(player, offering[1])
		player:message(("You put the %s into the dried well."):format(offering[2]))
		world.effect(use.at, "blood")
	end,
})

on.use({
	position = STATUE,
	run = function(use)
		if use.item:type() ~= FLAME or not gave_all(use.player) or has(use.player, "Statue") then
			return false
		end
		use.item:become(DOUSED)
		use.player:message("You douse the sacred statue's flame. The room darkens.")
		back(DOUSED, FLAME, STATUE, STAYS_DARK)
	end,
})

on.use({
	type = RITE,
	run = function(use)
		local player = use.player
		local by_well = player:position().z == WELL[1][3].z and player:position():distance(WELL[1][3]) <= NEAR_WELL
		if not by_well or not gave_all(player) or not places.find(DOUSED, STATUE) then
			return false
		end
		set(player, "Statue")
		for _, part in ipairs(WELL) do
			if places.change(part[1], part[2], part[3]) then
				back(part[2], part[1], part[3], BLOOD_FLOWS)
			end
			world.effect(part[3], "blood")
		end
	end,
})

passages.open({
	action_id = 53802, to = at(33414, 32379, 13),
	may = function(player) return has(player, "Statue") end,
	passed = function(player)
		player:message("You have performed the Blood Well Ritual and now are worthy to enter the lower tunnels.")
	end,
})

---------------------------------------------------- Tarbaz: somebody's lost name

-- Five letters, found one after the other, and the soul that lost them.
local LEVER_LEFT, LEVER_RIGHT = 9125, 9126

local function flip(lever)
	lever:become(lever:type() == LEVER_LEFT and LEVER_RIGHT or LEVER_LEFT)
end

-- The levers at the end of the maze stand in this order.
local COLOURS = { [54382] = 1, [54383] = 2, [54384] = 3, [54385] = 4 }
local COLOUR_NAMES = { "blood", "decay", "magic", "clay" }
local COLOUR_EFFECTS = 166 -- the four that follow

on.use({
	action_id = 54381,
	run = function(use)
		local player = use.player
		flip(use.item)
		if has(player, "FirstDoor") then
			return
		end
		if not has(player, "ColorLever") then
			set(player, "ColorLever", math.random(#COLOUR_NAMES))
		end
		local colour = player:quest(ASCENSION .. "ColorLever")
		world.effect(player:position(), COLOUR_EFFECTS + colour)
		player:message(("You choose the colour of %s."):format(COLOUR_NAMES[colour]))
	end,
})

on.use({
	action_id = { 54382, 54383, 54384, 54385 },
	run = function(use)
		local player, colour = use.player, COLOURS[use.item:action_id()]
		flip(use.item)
		if not has(player, "FirstDoor") and player:quest(ASCENSION .. "ColorLever") == colour then
			set(player, "FirstDoor")
			player:message("You select the correct colour.")
			world.effect(use.item:position(), "poff")
		end
	end,
})

-- Of the animals in the next room, one is the spirit of each player.
local FLUTE, ANIMALS = 22254, { "Snake", "Lion", "Bear", "Seagull", "Pig" }
local ANIMAL_ROOM, SHOWS_ITSELF = world.region({ areas = { { 33477, 32775, 33493, 32781, 11 } } }), 25 -- percent
local SPIRIT = "ferumbras-spirit-animal"

findings.add({
	action_id = 54386, quest = ASCENSION .. "BoneFluteWall", gives = { { FLUTE, 1 } },
	found = "You have found a bone flute.",
	taken = function(player)
		player:set_data(SPIRIT, math.random(#ANIMALS))
		world.effect(player:position(), THUNDER)
	end,
})

on.use({
	type = FLUTE,
	run = function(use)
		local player, animal = use.player, use.target
		if has(player, "BoneFlute") or not animal or animal:is_item() or not animal:is_monster() then
			return false
		end
		local known = false
		for _, name in ipairs(ANIMALS) do
			known = known or animal:name() == name
		end
		if not known or not ANIMAL_ROOM:contains(animal:position()) then
			return false
		end
		if not player:data(SPIRIT) then
			player:set_data(SPIRIT, math.random(#ANIMALS))
		end
		if animal:name() ~= ANIMALS[player:data(SPIRIT)] then
			player:say("This one has shaken its head. This probably means it's not your spirit animal.")
		elseif math.random(100) > SHOWS_ITSELF then
			player:say("This one's still unwilling reveal whether it's your spirit animal.")
		else
			player:say("Finally this one reveal your spirit animal.")
			set(player, "BoneFlute")
			set(player, "MonsterDoor")
			player:set_data(SPIRIT, nil)
			use.item:remove()
		end
	end,
})

-- Everyone lights a basin, and all eight have to burn for the next letter.
local FIRE_BUG, COLD, BURNING, BURNS = 5467, 22875, 22876, 10 * MINUTE
local BASINS = {
	at(33487, 32788, 11), at(33487, 32789, 11), at(33487, 32792, 11), at(33487, 32793, 11),
	at(33493, 32788, 11), at(33493, 32789, 11), at(33493, 32792, 11), at(33493, 32793, 11),
}

on.use({
	type = FIRE_BUG,
	run = function(use)
		local basin = use.target
		if not basin or not basin:is_item() or basin:action_id() ~= 54387 or basin:type() ~= COLD then
			return false
		end
		local place = basin:position()
		basin:become(BURNING)
		world.effect(place, "fire area")
		set(use.player, "BasinCounter")
		back(BURNING, COLD, place, BURNS)
	end,
})

local function all_burn()
	for _, place in ipairs(BASINS) do
		if not places.find(BURNING, place) then
			return false
		end
	end
	return true
end

on.use({
	action_id = 54388,
	run = function(use)
		local player = use.player
		if not has(player, "BoneFlute") or not has(player, "BasinCounter") or not all_burn() then
			return false
		end
		if not has(player, "TarbazNotes") then
			set(player, "TarbazNotes")
		end
		player:message("Suddenly, you see the big picture. It all makes sense now. And then you despair.")
		world.effect(player:position(), THUNDER)
	end,
})

on.use({
	action_id = 54389,
	run = function(use)
		if not has(use.player, "TarbazNotes") then
			return false
		end
		set(use.player, "TarbazNotes", 2)
		use.player:message("Suddenly, you see the letter A. It all makes sense now. And then you know the secret.")
		world.effect(use.player:position(), THUNDER)
	end,
})

-- The soul runs from players until it is back at its owner, who then talks to
-- whoever is there: see the NPC "...".
local OWNER, SEES_SOUL = at(33449, 32805, 11), 9

on.step_in({
	action_id = 54390,
	run = function(step)
		local soul = step.creature
		if soul:is_player() or soul:name() ~= "Desperate Soul" then
			return
		end
		soul:vanish()
		world.effect(step.position, "poff")
		for _, creature in ipairs(world.around(OWNER, SEES_SOUL)) do
			if creature:is_player() then
				set(creature, "DesperateSoul")
			end
		end
	end,
})

------------------------------------------------- Zamulosh: the rooms that change

on.use({
	action_id = 34324,
	run = function(use)
		if use.item:type() ~= LEVER_LEFT then
			return false
		end
		use.item:become(LEVER_RIGHT)
		back(LEVER_RIGHT, LEVER_LEFT, use.item:position(), 3)
		set(use.player, "HabitatsAccess")
		use.player:message("In another room south of this one, something just made a loud booming sound.")
	end,
})

passages.open({
	action_id = 34323, to = at(33630, 32651, 12),
	may = function(player) return has(player, "HabitatsAccess"), UNWORTHY end,
})

-- Four pairs of rooms, one at each side of a hall. For a while a lever gives a
-- room the look of the one across the hall, and brings a lonely creature that
-- belongs there. It has to walk into the other room as that looks like its home.
local HOMES, ACROSS = "world/quest/ferumbras_ascendant/habitats.otbm", 23
local CHANGED_LASTS, BALL, LIT_BALL = 3 * MINUTE, 11114, 22196
local ROOMS = {
	{ quest = "Roshamuul", lever = 34305, door = 34315, wants = "Frazzlemaw", brings = "Deer" },
	{ quest = "Grass", lever = 34306, door = 34316, wants = "Deer", brings = "Frazzlemaw", east = true },
	{ quest = "Mushroom", lever = 34307, door = 34317, wants = "Rotworm", brings = "Scorpion" },
	{ quest = "Desert", lever = 34308, door = 34318, wants = "Scorpion", brings = "Rotworm", east = true },
	{ quest = "Venom", lever = 34309, door = 34319, wants = "Snake", brings = "Polar Bear" },
	{ quest = "Ice", lever = 34310, door = 34320, wants = "Polar Bear", brings = "Snake", east = true },
	{ quest = "Corrupted", lever = 34311, door = 34321, wants = "Souleater", brings = "Yielothax" },
	{ quest = "Dimension", lever = 34312, door = 34322, wants = "Yielothax", brings = "Souleater", east = true },
}

local function look_of_the_other(room, changed)
	local x, y = room.east and 33634 or 33611, room.north
	local step = room.east and -ACROSS or ACROSS
	room.changed = changed
	if changed then
		world.lay_map(HOMES, { area = { x + step, y, x + step + 14, y + 15 }, by = { -step, 0 } })
	else
		world.lay_map(HOMES, { area = { x, y, x + 14, y + 15 } })
	end
end

for index, room in ipairs(ROOMS) do
	room.north = 32658 + math.floor((index - 1) / 2) * 18
	local x = room.east and 33634 or 33611
	local lever_at = at(room.east and 33631 or 33628, room.north + 7, 12)
	local ball_at, region = lever_at:offset(0, 2), world.region({ areas = { { x, room.north, x + 14, room.north + 15, 12 } } })
	local lonely

	on.use({
		action_id = room.lever,
		run = function(use)
			if room.changed then
				return use.player:say("The lever are stuck, need some time to it can be movable again.")
			end
			use.item:become(LEVER_RIGHT)
			places.change(BALL, LIT_BALL, ball_at)
			world.effect(ball_at, "energy area")
			look_of_the_other(room, true)
			use.player:message("The room transforms into a completely different landscape.")
			if not lonely or not lonely:exists() then
				lonely = world.monster("Lovely " .. room.brings, region:places(1)[1])
			end
			after(CHANGED_LASTS * 1000, function()
				look_of_the_other(room, false)
				places.change(LIT_BALL, BALL, ball_at)
				places.change(LEVER_RIGHT, LEVER_LEFT, lever_at)
			end)
		end,
	})

	on.step_in({
		action_id = room.door,
		run = function(step)
			local creature = step.creature
			if creature:is_player() or not creature:name():find("^Lonely ") then
				return
			end
			-- The one that comes out of this very room does not count.
			if creature:name() == "Lonely " .. room.brings then
				return
			end
			if creature:name() ~= "Lonely " .. room.wants or not room.changed then
				creature:say("That seemed wrong!")
				return creature:vanish()
			end
			creature:say("That seemed correct!")
			world.effect(creature:position(), THUNDER)
			creature:vanish()
			for _, player in ipairs(region:players()) do
				set(player, "Habitats." .. room.quest)
			end
		end,
	})
end

local function knows_all_homes(player)
	for _, room in ipairs(ROOMS) do
		if not has(player, "Habitats." .. room.quest) then
			return false
		end
	end
	return true
end

-- The one at the north leads back to who did not finish.
passages.open({
	action_id = 34313,
	to = function(player) return knows_all_homes(player) and at(33618, 32620, 10) or at(33629, 32623, 11) end,
})
passages.open({
	action_id = 34314, to = at(33618, 32620, 10),
	may = function(player) return knows_all_homes(player), NOT_YET end,
	passed = function(player)
		player:message("What was wrong is not necessarily right now. Nevertheless you made it further.")
	end,
})

------------------------------------------------- Mazoran: the levers in the lava

-- A coloured stone tells the order of the three levers, and those tell which of
-- the last three it is. A mistake sends the player back to look for a stone.
local MIDDLE_OF_FLOOR = at(33646, 32654, 13)
local ELEMENTS, DONE = "Elements.Active", "Elements.Done"
local ORDERS = {
	{ "red", "blue", "green", ends = "blood" }, { "blue", "green", "red", ends = "grass" },
	{ "green", "blue", "red", ends = "ice" },
}
local STONES = { [53812] = 1, [53813] = 2, [53814] = 3 }
local LEVERS = {
	red = at(33651, 32661, 13), blue = at(33671, 32638, 13), green = at(33613, 32691, 13),
	blood = at(33671, 32688, 13), grass = at(33672, 32688, 13), ice = at(33673, 32688, 13),
}
local WAITING, PULLED = 9110, 9111
local BASIN_FILLED, WELL_OF_LAVA = 11494, 19092 -- the first of four types each

on.step_in({
	action_id = { 53812, 53813, 53814 },
	run = function(step)
		local player = step.creature
		if not player:is_player() or has(player, DONE, 4) then
			return
		end
		local stone
		for _, item in ipairs(world.tile(step.position):items()) do
			stone = stone or STONES[item:action_id()]
		end
		if not stone then
			return
		end
		set(player, ELEMENTS, stone)
		set(player, DONE, 0)
		player:message(("You hear a whisper: 'You will not be guided but your path shines in the colours %s, %s and %s. Heed this hierarchy.'")
			:format(ORDERS[stone][1], ORDERS[stone][2], ORDERS[stone][3]))
		for index = 0, 3 do
			local place = step.position:offset(index % 2 - 1, math.floor(index / 2) - 2)
			if places.change(BASIN_FILLED + index, WELL_OF_LAVA + index, place) then
				back(WELL_OF_LAVA + index, BASIN_FILLED + index, place, MINUTE)
			end
		end
	end,
})

for colour, place in pairs(LEVERS) do
	on.use({
		position = place,
		run = function(use)
			local player, lever = use.player, use.item
			local order = ORDERS[player:quest(ASCENSION .. ELEMENTS)]
			local done = math.max(0, player:quest(ASCENSION .. DONE))
			if lever:type() ~= WAITING and lever:type() ~= PULLED then
				return false
			end
			lever:become(lever:type() == WAITING and PULLED or WAITING)
			if not order or done >= 4 then
				return
			end
			if (order[done + 1] or order.ends) ~= colour then
				set(player, ELEMENTS, 0)
				set(player, DONE, 0)
				player:teleport(player:free_place(MIDDLE_OF_FLOOR, 2) or MIDDLE_OF_FLOOR)
				world.effect(player:position(), "teleport")
				return player:message("Something clicked at same time a booming sound almost deafens you.")
			end
			set(player, DONE, done + 1)
			if done + 1 == 3 then
				player:message(("A booming sound almost deafens you. From somewhere deep within you hear a whisper: '%s...'")
					:format(order.ends:gsub("^%l", string.upper)))
			else
				player:message("Something clicked.")
			end
		end,
	})
end

----------------------------------------------------- Shulgrax: the three gardens

-- Each of the three flowerbeds has roses of one colour. Together they tell the
-- colour of each of the eighteen tiles; the ones without a rose stay white. A
-- while after the first step, or after it was solved, new roses grow.
local WHITE = 22538
local TILE_COLOURS = { 22539, 22540, 22541 } -- blue, yellow and red
local ROSES, BEDS = { 3677, 3678, 3676 }, { 32685, 32691, 32707 }
local ROSES_EACH, GROW_AGAIN = 3, 10 * MINUTE
local wanted, touched, turn = {}, false, 0 -- the colour of each tile, by index from 0

local function tile_at(index)
	return at(33452 + index % 6 * 3, 32721 + math.floor(index / 6) * 3, 14)
end

local function find_one_of(kinds, place)
	for index, kind in ipairs(kinds) do
		local item = places.find(kind, place)
		if item then
			return item, index
		end
	end
end

local plant

local function plant_later()
	turn = turn + 1
	local now = turn
	after(GROW_AGAIN * 1000, function()
		if turn == now then
			plant()
		end
	end)
end

function plant()
	touched, wanted = false, {}
	local indexes = {}
	for index = 0, 17 do
		table.insert(indexes, math.random(#indexes + 1), index)
	end
	for colour = 1, #ROSES do
		for nth = 1, ROSES_EACH do
			wanted[indexes[(colour - 1) * ROSES_EACH + nth]] = colour
		end
	end
	for index = 0, 17 do
		local tile = find_one_of(TILE_COLOURS, tile_at(index))
		if tile then
			tile:become(WHITE)
		end
		for colour, north in ipairs(BEDS) do
			local place = at(33455 + index % 6, north + math.floor(index / 6), 14)
			local rose = find_one_of(ROSES, place)
			if rose then
				rose:remove()
			end
			if wanted[index] == colour then
				places.put(ROSES[colour], place)
			end
		end
	end
end

on.startup(function() plant() end)

for index = 0, 17 do
	on.step_in({
		position = tile_at(index),
		run = function(step)
			if not step.creature:is_player() then
				return
			end
			local tile, colour = find_one_of(TILE_COLOURS, step.position)
			tile = tile or places.find(WHITE, step.position)
			if not tile then
				return
			end
			-- A tile never gets white again.
			tile:become(TILE_COLOURS[(colour or 0) % #TILE_COLOURS + 1])
			if not touched then
				touched = true
				plant_later()
			end
		end,
	})
end

local function is_solved()
	for index = 0, 17 do
		local _, colour = find_one_of(TILE_COLOURS, tile_at(index))
		if colour ~= wanted[index] then
			return false
		end
	end
	return true
end

-- The beams at both sides of the portal: closed, open and where.
local BEAMS = {
	{ 7144, 1635, at(33476, 32698, 14) }, { 7144, 1634, at(33478, 32698, 14) },
	{ 1635, 7144, at(33475, 32698, 14) }, { 1634, 7144, at(33479, 32698, 14) },
}
local SPARKS, SPARKS_AT = 5068, at(33477, 32698, 14)

local function open_portal()
	for _, beam in ipairs(BEAMS) do
		places.change(beam[1], beam[2], beam[3])
		world.effect(beam[3], "poff")
	end
	places.put(SPARKS, SPARKS_AT)
	after(GROW_AGAIN * 1000, function()
		for _, beam in ipairs(BEAMS) do
			places.change(beam[2], beam[1], beam[3])
		end
		places.take(SPARKS, SPARKS_AT)
		flower_passes = {}
	end)
end

on.use({
	action_id = 34300,
	run = function(use)
		local player = use.player
		use.item:become(use.item:type() == WAITING and PULLED or WAITING)
		if not is_solved() then
			return player:message("The order of the flowers in the garden are wrong.")
		end
		if not places.find(SPARKS, SPARKS_AT) then
			open_portal()
			plant_later()
		end
		flower_passes[player:name()] = true
		player:message("A portal forms as two beams of a strange construction dividing this room move towards each other.")
	end,
})

------------------------------------------------------------------- what is left

findings.add({
	unique_id = 1035, quest = ASCENSION .. "Reward", inside = 2853,
	gives = { { 22731, 1 }, { 22731, 1 }, { 22731, 1 }, { 22731, 1 }, { 22737, 4 }, { 22775, 1 }, { 3043, 10 }, { 22516, 5 } },
	found = "You have found a bag.", empty = "The treasure chest is empty.",
	taken = function(player)
		player:achieve("Hat Hunter")
		player:receive_outfits("Rift Warrior", 3)
	end,
})

-- What the mortal shell of Ferumbras leaves.
local SCROLL, BOOTS, CITADEL = 22865, { 22773, 22774 }, at(32121, 32708, 7)
local BOOTS_REST, RESTED = 24 * 60 * MINUTE, "boots-of-homecoming"

on.use({
	type = SCROLL,
	run = function(use)
		local player = use.player
		if not has(player, "Reward") then
			return player:message("The ascension of great evil must be stopped before the secret of this scroll may be revealed.")
		elseif not player:give_mount("Rift Runner") then
			return player:message("No matter how often you try, you cannot decipher anything.")
		end
		use.item:remove(1)
		player:message("You decipher something! You get a rift runner to accompany you on your journey.")
	end,
})

on.use({
	type = BOOTS,
	run = function(use)
		local player, worn = use.player, use.player:worn(8)
		if not worn or worn ~= use.item then
			return player:message("You need to equip the boots to use them.")
		end
		local tile = world.tile(player:position())
		if not tile:is_protected() or (player:data(RESTED) or 0) > time() then
			world.effect(player:position(), "red magic")
			world.effect(player:position(), "explosion hit")
			return player:message("Some magical sparks blaze up and die out immediately. There is an energy barrier somewhere that you cannot pass yet.")
		end
		player:set_data(RESTED, time() + BOOTS_REST)
		world.effect(player:position(), "poff")
		player:teleport(CITADEL)
		world.effect(CITADEL, "teleport")
		player:message("Magical sparks whirl around the boots and suddenly you are somewhere else.")
	end,
})
