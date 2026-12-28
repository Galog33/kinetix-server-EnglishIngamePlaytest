-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Dream Courts: the ways into both courts, the ward stones, the haunted
-- house, the buried cathedral and the seven doors of the dream labyrinth. The
-- fights are in `../fights/dream_courts.lua`.
-- ASSUMED(15.40): what happens is as players tell on TibiaWiki; the words come
-- from Canary, and the chances and times that nobody tells are ours.
local tools, passages, findings, places = include("tools/quests"), include("quests/passages"),
	include("quests/findings"), include("quests/places")
local doorway = include("doorway")

local at = world.position
local MINUTE = 60 * 1000
local COURTS = "U12_00.TheDreamCourts."
local MAIN, WARDS, RELEASE = COURTS .. "Main.", COURTS .. "WardStones.", COURTS .. "UnsafeRelease."
local HOUSE, CATHEDRAL, KEYS = COURTS .. "HauntedHouse.", COURTS .. "BurriedCatedral.", COURTS .. "TheSevenKeys."
local SCAR = COURTS .. "DreamScar."

-- Whether something is used on one of these places.
local function aims_at(use, list)
	for _, place in ipairs(use.at and list or {}) do
		if use.at == place then
			return true
		end
	end
	return false
end

-- How many of these someone has done, kept where the quest log and the people
-- of the quest look: { what = the least value it has once done }.
local function tally(player, count, parts)
	local done = 0
	for quest, least in pairs(parts) do
		done = done + (player:quest(quest) >= least and 1 or 0)
	end
	player:set_quest(count, done)
	return done
end

-- What rests for a while after it was used, by where it is.
local resting = {}
local function rests(place, time)
	local key = ("%d,%d,%d"):format(place.x, place.y, place.z)
	if resting[key] then
		return true
	end
	resting[key] = true
	after(time, function() resting[key] = nil end)
	return false
end

-- Changes something on the map and puts it back later.
local function change_for(time, from, into, place)
	if not places.change(from, into, place) then
		return false
	end
	after(time, function() places.change(into, from, place) end)
	return true
end

------------------------------------------------------------ the ways of dreams

for _, way in ipairs({
	-- { from, to, what it asks for, the least of it }
	{ at(33675, 32147, 7), at(32354, 31249, 3), MAIN .. "Questline", 1 },
	{ at(32354, 31247, 3), at(33675, 32149, 7), MAIN .. "Questline", 1 },
	{ at(33672, 32227, 7), at(33584, 32209, 7), MAIN .. "Questline", 1 },
	{ at(33584, 32207, 7), at(33672, 32229, 7), MAIN .. "Questline", 1 },
	{ at(32014, 31946, 13), at(33695, 32189, 5), KEYS .. "Questline", 1 },
	{ at(33695, 32191, 5), at(32014, 31948, 13), KEYS .. "Questline", 1 },
	{ at(32066, 31949, 13), at(33688, 32113, 5), KEYS .. "Questline", 1 },
	{ at(33688, 32111, 5), at(32066, 31951, 13), KEYS .. "Questline", 1 },
	{ at(32016, 32037, 13), at(32057, 32001, 13), KEYS .. "RoseBush", 2 },
	{ at(32055, 32001, 13), at(32016, 32035, 13) },
	{ at(32041, 32022, 14), at(32042, 31924, 15) },
	{ at(32042, 31922, 15), at(32041, 32024, 14) },
	{ at(32043, 31954, 15), at(32095, 32038, 13) },
	{ at(32042, 31938, 15), at(32208, 32093, 13) },
	{ at(32042, 31939, 15), at(32208, 32093, 13) },
	{ at(32043, 31938, 15), at(32208, 32093, 13) },
	{ at(32043, 31939, 15), at(32208, 32093, 13) },
	{ at(32208, 32091, 13), at(32043, 31943, 15) },
	{ at(32203, 32078, 14), at(33672, 32118, 7) },
	{ at(32217, 32071, 14), at(33718, 32182, 7) },
}) do
	passages.open({
		position = way[1], to = way[2],
		may = way[3] and function(player)
			return player:quest(way[3]) >= way[4]
		end,
	})
end

local function through_the_nexus(player)
	return player:quest(HOUSE .. "Questline") >= 2,
		"Connect all three gateways to restore the circle of energy sustaining this nexus."
end

passages.open({ position = at(33618, 32546, 13), to = at(32723, 32270, 8), may = through_the_nexus })
passages.open({ position = at(32720, 32270, 8), to = at(33618, 32544, 13), may = through_the_nexus })
passages.open({
	position = at(33619, 32526, 15), to = at(33619, 32528, 15),
	may = function(player)
		return player:quest(HOUSE .. "Questline") >= 2
	end,
	passed = function(player)
		player:message("You traverse the rubble with ease but more of it falls down behind you, "
			.. "essentially blocking your path once again.")
	end,
})

local function waits_for(player, boss)
	local left = player:boss_wait_left(boss)
	return left <= 0, ("You have to wait %s to challenge %s again!"):format(world.in_words(left), boss)
end

local SCAR_AT = at(32208, 32048, 14)

passages.open({
	position = at(32208, 32033, 13), to = at(32208, 32026, 13),
	may = function(player)
		if player:quest(SCAR .. "Permission") < 1 then
			return false
		end
		for _, room in ipairs(world.boss_rooms()) do
			if room.region:contains(SCAR_AT) then
				return waits_for(player, room:name())
			end
		end
	end,
})
passages.open({
	position = at(32211, 32081, 15), to = at(32211, 32075, 15),
	may = function(player)
		if player:quest(SCAR .. "BossCount") < 5 then
			return false, "You can not use this teleport yet."
		end
		return waits_for(player, "The Nightmare Beast")
	end,
})

---------------------------------------------------------- what is found on the way

for unique, find in pairs({
	[23102] = { HOUSE .. "SkeletonContainer", 29310, "a strange empty bucket" },
	[23103] = { MAIN .. "CourtChest", 30146, "an elven parchment" },
	[23104] = { MAIN .. "CourtChest", 30146, "an elven parchment" },
	[23105] = { CATHEDRAL .. "FishingRod", 29950, "an acid resistant fishing rod" },
	[23109] = { KEYS .. "RoseBush", 29993, "a rosebush" },
	[23110] = { KEYS .. "MushRoom", 30009, "a colourful mushroom" },
	[23111] = { KEYS .. "Book", 29991, "an anatomy book" },
	[23112] = { KEYS .. "OrcSkull", 29989, "an orc skull" },
	[23113] = { KEYS .. "Recipe", 30147, "a recipe for magical paint" },
	[23114] = { KEYS .. "MinotaurSkull", 29988, "a minotaur skull" },
	[23115] = { KEYS .. "TrollSkull", 29990, "a troll skull" },
}) do
	findings.add({
		unique_id = unique, quest = find[1], gives = { { find[2], 1 } },
		found = ("You have found %s."):format(find[3]), empty = "It is empty.",
	})
end

----------------------------------------------------------------- the ward stones

local TALISMAN, CHARGED_COMPASS, USED_COMPASS = 30132, 29294, 29291
local GLOWS_FOR = 30 * 1000
local WINTER = { 29336, 29337, "You charge the winter ward stone and the engraved ice crystal glows in a blue light." }
local SUMMER = { 29334, 29335, "You charge the summer ward stone and the engraved sun crystal glows in a golden light." }
local STONES = {
	{ at(32251, 31386, 5), WINTER, "OkolnirStone" },
	{ at(31939, 31653, 10), WINTER, "FoldaStone" },
	{ at(32058, 32792, 13), WINTER, "CalassaStone" },
	{ at(33555, 32220, 7), SUMMER, "FeyristStone" },
	{ at(32383, 32610, 7), SUMMER, "MerianaStone" },
	{ at(33273, 31997, 7), SUMMER, "CormayaStone" },
	{ at(33576, 32537, 15), SUMMER, "CatedralStone" },
	{ at(32769, 32621, 10), SUMMER, "PortHopeStone" },
}
local stones = {}
for _, stone in ipairs(STONES) do
	stones[WARDS .. stone[3]] = 1
end

local function charge(player, stone)
	player:set_quest(WARDS .. stone[3], 1)
	tally(player, WARDS .. "Count", stones)
	change_for(GLOWS_FOR, stone[2][1], stone[2][2], stone[1])
end

on.use({
	type = TALISMAN,
	run = function(use)
		local player = use.player
		for _, stone in ipairs(STONES) do
			if use.at == stone[1] and stone[3] ~= "PortHopeStone" then
				local begun = player:quest(WARDS .. "Questline") >= 1
				local in_cathedral = stone[3] == "CatedralStone"
				if not begun or player:quest(WARDS .. stone[3]) >= 1
					or in_cathedral and player:quest(HOUSE .. "Questline") ~= 5 then
					return false
				end
				if in_cathedral then
					player:set_quest(HOUSE .. "Questline", 6)
				end
				charge(player, stone)
				player:message(stone[2][3])
				return
			end
		end
		return false
	end,
})

on.use({
	type = CHARGED_COMPASS,
	run = function(use)
		local player, stone = use.player, STONES[#STONES]
		if use.at ~= stone[1] or player:quest(RELEASE .. "Questline") ~= 3 or player:quest(WARDS .. stone[3]) >= 1 then
			return false
		end
		use.item:become(USED_COMPASS)
		charge(player, stone)
		player:say("The energy is transferred to the rune stone. It glows now!")
		world.effect(stone[1], "thunder")
	end,
})

---------------------------------------------- the unsafe release: the crystals

local GOLDEN_AXE = 29286
local BREAKS, OWN_COLOUR, NEXT_BLOW = 10, 80, 30 * 1000 -- percent, percent, time
local CRYSTALS = { { 29287, "blue" }, { 29288, "green" }, { 29289, "violet" } }
local COLUMNS = { [23121] = 1, [23122] = 2, [23123] = 3 } -- by action id, what each has the most of

tools.want("weapon", {
	action_id = { 23121, 23122, 23123 },
	run = function(use, target)
		local player = use.player
		local own = COLUMNS[target:action_id()]
		if use.item:type() ~= GOLDEN_AXE or player:quest(RELEASE .. "GotAxe") < 1 then
			return false
		elseif rests(use.at, NEXT_BLOW) then
			player:message("Wait some time before you mine this crystal again.")
			return
		end
		world.effect(use.at, "hit area")
		if math.random(100) > BREAKS then
			return
		end
		local which = own
		if math.random(100) > OWN_COLOUR then
			which = (own + math.random(0, 1)) % #CRYSTALS + 1
		end
		player:hand(CRYSTALS[which][1])
		player:message(("You got a %s crystal!"):format(CRYSTALS[which][2]))
	end,
})

-- With the bait of Andrew Lyze on, the spiders come.
on.step_in({
	action_id = 23120,
	run = function(step)
		local player = step.creature
		if player:is_player() and player:quest(RELEASE .. "HasBait") == 1
			and not rests(step.position, math.random(1, 10) * MINUTE) then
			world.monster("Lucifuga Aranea", step.position)
		end
	end,
})

----------------------------------------------------------- the haunted house

-- Once the three of them are connected, the nexus opens.
local function connect(player, which)
	player:set_quest(HOUSE .. which, 1)
	for _, name in ipairs({ "Tomb", "Cellar", "Temple" }) do
		if player:quest(HOUSE .. name) < 1 then
			return
		end
	end
	if player:quest(HOUSE .. "Questline") == 1 then
		player:set_quest(HOUSE .. "Questline", 2)
	end
end

local function seeks(player, which)
	return player:quest(HOUSE .. "Questline") >= 1 and player:quest(HOUSE .. which) < 1
end

-- The cellar: a leaking bucket gets filled from the eggs.
local EMPTY, FULL, SLIME, SLIME_FOR = 29310, 29309, "Slime", 120
local FILLS = { [EMPTY] = 29307, [29307] = 29308, [29308] = FULL }
local MUTATED_EGG, PLAIN_EGG = 29305, 233

on.use({
	type = { EMPTY, 29307, 29308, FULL },
	run = function(use)
		local player, bucket, target = use.player, use.item, use.target
		if not target or player:quest(HOUSE .. "Questline") < 1 then
			return false
		elseif target == player and bucket:type() == FULL then
			bucket:become(EMPTY)
			player:disguise(SLIME, SLIME_FOR)
			world.effect(player:position(), "poff")
			player:message("You pour all of the ectoplasm over yourself. Without the bucket you cannot stabilise it, "
				.. "you need to hurry until it dissolves!")
			return
		elseif not target:is_item() or target:type() ~= MUTATED_EGG or bucket:type() == FULL then
			return false
		end
		change_for(math.random(5, 10) * MINUTE, MUTATED_EGG, PLAIN_EGG, use.at)
		if math.random(2) == 1 then
			bucket:become(FILLS[bucket:type()])
			world.effect(player:position(), "poison area")
			player:message("The ectoplasm all over this egg was already seeping inside the cocoon itself. "
				.. "You manage to fill some of it into the bucket.")
		else
			world.effect(use.at, "poff")
			player:message("There is not enough ectoplasm left to fill it in the bucket.")
		end
	end,
})

on.step_in({
	action_id = 23102,
	run = function(step)
		local player = step.creature
		if player:is_player() and seeks(player, "Cellar") and player:look() == 19 and player:carries(EMPTY) >= 1 then
			player:teleport(at(32727, 32280, 8))
			player:end_disguise()
			world.effect(player:position(), "teleport")
			connect(player, "Cellar")
		end
	end,
})

-- The tomb: two keys among the sarcophagi.
local SARCOPHAGUS, ORNAMENTED_KEY = 29349, 29351
local ROOM = 5

on.use({
	type = SARCOPHAGUS,
	run = function(use)
		local player, place = use.player, use.item:position()
		if not seeks(player, "Tomb") then
			return false
		elseif rests(place, 30 * 1000) then
			player:message("The opening of the last sarcophagus still haunts you. "
				.. "Wait some time for your spirits to return.")
			return
		end
		local luck = math.random(100)
		if luck <= 40 then
			player:hand(ORNAMENTED_KEY)
			player:message("You found a strangely ornamented key amongst heaps of dust, worthless trinkets and bandages.")
			return
		end
		world.monster("Mummy", place)
		world.effect(place, "poff")
		local trapped = luck <= 70
		player:message("The curse of disturbing this fragile, ancient peace is your price to pay!"
			.. (trapped and " You also triggered a trap!" or ""))
		for _, near in ipairs(world.around(player:position(), ROOM)) do
			if near:is_player() and trapped then
				near:sicken({ ill = "curse", total = { 200, 600 }, first = 10, every = 4 })
			elseif near:is_player() then
				near:wound({ element = "earth", from = 50, to = 600, effect = "small plants" })
			end
		end
	end,
})

on.use({
	position = { at(33069, 32317, 8), at(33070, 32317, 8) },
	run = function(use)
		local player = use.player
		if not seeks(player, "Tomb") then
			return false
		elseif not player:take(ORNAMENTED_KEY, 2) then
			player:message("You need to use the mechanism of the pillar itself to turn both keys at once.")
			return
		end
		player:message("As soon as you turn the second key a mechanism retracts the locks and swallows the keys, "
			.. "opening a small passage beyond.")
		player:teleport(at(33069, 32310, 8))
		world.effect(player:position(), "teleport")
	end,
})

on.use({
	position = at(33068, 32308, 8),
	run = function(use)
		local player = use.player
		if seeks(player, "Tomb") then
			player:message("You reach for the onyx and trigger an enormous discharge of raw energy. "
				.. "It is now possible to traverse the portal in this tomb.")
			connect(player, "Tomb")
		end
		player:teleport(at(33068, 32320, 8))
		world.effect(player:position(), "teleport")
	end,
})

-- The temple: four idols on four altars, and the vines that guard the way out.
local IDOL, IDOL_ON_ALTAR, STAYS_FOR = 29299, 29300, MINUTE
local ALTARS = { at(32591, 32629, 9), at(32591, 32621, 9), at(32602, 32629, 9), at(32602, 32621, 9) }

on.use({
	type = IDOL,
	run = function(use)
		local player, altar = use.player, use.at
		if not aims_at(use, ALTARS) or not seeks(player, "Temple") then
			return false
		elseif places.find(IDOL_ON_ALTAR, altar) then
			player:message("There is already an idol here. Try another altar.")
			return
		elseif not use.item:remove(1) then
			return false
		end
		places.put(IDOL_ON_ALTAR, altar)
		after(STAYS_FOR, function() places.take(IDOL_ON_ALTAR, altar) end)
		world.effect(altar, "poff")
		player:say("**placing idol**")
		local placed = player:quest(HOUSE .. "IdolCount") + 1
		player:set_quest(HOUSE .. "IdolCount", placed)
		if placed >= #ALTARS then
			player:message("You have placed all the idols on the altars and unlocked the temple!")
			connect(player, "Temple")
		end
	end,
})

local VINES_EVERY = 3
local vines = world.region({ areas = { { 32590, 32614, 32622, 32615, 9 } } })
local VINES = {}
for row, columns in pairs({
	[32614] = { 32595, 32598, 32599, 32601, 32603, 32604, 32606, 32608, 32609, 32610, 32611, 32617, 32618 },
	[32615] = {
		32594, 32596, 32597, 32599, 32600, 32602, 32604, 32605, 32606, 32608, 32610, 32611, 32616, 32618, 32619,
	},
}) do
	for _, column in ipairs(columns) do
		VINES[#VINES + 1] = at(column, row, 9)
	end
end
local vines_grow = false

local function grow_vines()
	if #vines:players() == 0 then
		vines_grow = false
		return
	end
	for _, place in ipairs(VINES) do
		world.effect(place, "small plants")
		for _, creature in ipairs(world.tile(place):creatures()) do
			if creature:is_player() then
				creature:wound({ element = "earth", from = math.floor(creature:max_health() / 2) })
			end
		end
	end
	after(VINES_EVERY * 1000, grow_vines)
end

vines:on_enter(function(creature)
	if creature:is_player() and not vines_grow then
		vines_grow = true
		after(VINES_EVERY * 1000, grow_vines)
	end
end)

on.step_in({
	action_id = 23106, -- cracks all over the temple
	run = function(step)
		local player = step.creature
		if player:is_player() then
			local most = player:max_health()
			player:wound({
				element = "death", from = math.floor(most / 5), to = math.floor(most / 2), effect = "death area",
			})
		end
	end,
})

------------------------------------------------------------ the buried cathedral

local WORDS = {
	[CATHEDRAL .. "BarrelWord"] = 1, [CATHEDRAL .. "EstatueWord"] = 1, [CATHEDRAL .. "BedWord"] = 1,
	[CATHEDRAL .. "LakeWord"] = 1,
}
local ARENA = at(33640, 32561, 13)

local function learn(player, word, text)
	if player:quest(CATHEDRAL .. word) >= 1 then
		return false
	end
	player:message(text)
	player:set_quest(CATHEDRAL .. word, 1)
	if tally(player, CATHEDRAL .. "WordCount", WORDS) == 4 then
		player:achieve("Tied the Knot")
	end
end

for unique, word in pairs({
	[23106] = { "BarrelWord", "The inside of this barrel's lid has a word written onto it: 'O'kteth'." },
	[23107] = { "EstatueWord", "This statue has a word written on her hand: 'N'ogalu'." },
	[23108] = {
		"BedWord",
		"This end of the bed has a stack of notes hidden under it. There is only one word on all of them: 'T'sough'.",
	},
}) do
	on.use({
		unique_id = unique,
		run = function(use) return learn(use.player, word[1], word[2]) end,
	})
end

local ACID_ROD = 29950
local LAKE = world.region({ areas = { { 33553, 32558, 33569, 32562, 15 } } })

on.use({
	type = ACID_ROD, far = true,
	run = function(use)
		if not use.at or not LAKE:contains(use.at) then
			return false
		end
		world.effect(use.at, "green rings")
		return learn(use.player, "LakeWord", "You dare not touch these remains. "
			.. "A word has been carved into these bones over and over: 'K'muuh'.")
	end,
})

local function to_the_arena(player)
	player:message("All chants have been sung in the right order, you are deemed worthy. You are transported away...")
	player:teleport(ARENA)
	world.effect(ARENA, "teleport")
end

on.use({
	type = 29954, -- the small book beside the skull
	run = function(use)
		local player, stage = use.player, use.player:quest(HOUSE .. "Questline")
		if stage == 2 and player:quest(CATHEDRAL .. "WordCount") >= 4 then
			player:set_quest(HOUSE .. "Questline", 3)
			player:message("This book tells you about a spell that draws its wielder towards the most energetic being "
				.. "next to him.")
			player:message("It consists of four parts which have been scratched out of this book. "
				.. "They need to be read in conjunction with chants.")
		elseif stage >= 4 then
			local may, reason = waits_for(player, "Faceless Bane")
			if may then
				to_the_arena(player)
			else
				player:message(reason)
			end
		else
			return false
		end
	end,
})

for order, book in ipairs({
	{ at(33613, 32515, 15), "K'muuh" }, { at(33621, 32520, 15), "N'ogalu" }, { at(33616, 32520, 15), "O'kteth" },
	{ at(33624, 32515, 15) },
}) do
	on.use({
		position = book[1],
		run = function(use)
			local player, sung = use.player, CATHEDRAL .. "SequenceBooks"
			if player:quest(HOUSE .. "Questline") ~= 3 then
				return false
			elseif player:quest(sung) ~= order - 1 then
				player:set_quest(sung, 0)
				world.effect(book[1], "red sound")
				return
			end
			world.effect(book[1], "white sound")
			if book[2] then
				player:set_quest(sung, order)
				player:message(("The chants in this book often contain the word '%s'."):format(book[2]))
			else
				player:set_quest(sung, 0)
				player:set_quest(HOUSE .. "Questline", 4)
				to_the_arena(player)
			end
		end,
	})
end

------------------------------------------------------- the seven keys: the doors

-- What opens each of the first six. The seventh takes the old lock.
local PUZZLES = {
	[KEYS .. "RoseBush"] = 2, [KEYS .. "DoorInvisible"] = 1, [KEYS .. "DoorMedusa"] = 1, [KEYS .. "Painting"] = 1,
	[KEYS .. "MushRoom"] = 2, [KEYS .. "SequenceSkulls"] = 3,
}

local function solve(player, puzzle, text)
	player:set_quest(KEYS .. puzzle, PUZZLES[KEYS .. puzzle])
	tally(player, KEYS .. "Count", PUZZLES)
	if text then
		player:message(text)
	end
end

local function solved(player, puzzle)
	return player:quest(KEYS .. puzzle) >= PUZZLES[KEYS .. puzzle]
end

-- 1. The door with roses.
on.use({
	type = 29993,
	run = function(use)
		if not aims_at(use, { at(32014, 32035, 13) }) or solved(use.player, "RoseBush") or not use.item:remove(1) then
			return false
		end
		world.effect(use.at, "small plants")
		solve(use.player, "RoseBush", "You plant the rosebush into the fresh soil. The green portal glows brighter. "
			.. "Perhaps you may pass it now.")
	end,
})

-- 2. The invisible door: a wall for whoever has no such lantern.
local GHOSTSILVER_LANTERN = 23738

local function sees_the_door(player)
	if not solved(player, "DoorInvisible") and player:carries(GHOSTSILVER_LANTERN) >= 1 then
		solve(player, "DoorInvisible", "The door opens.")
	end
	return solved(player, "DoorInvisible")
end

on.use({
	action_id = 23111,
	run = function(use)
		local player, door = use.player, use.item:position()
		if not sees_the_door(player) then
			return false
		end
		player:teleport(door:offset(door.x < player:position().x and -3 or 3, 0))
		world.effect(player:position(), "teleport")
	end,
})
on.step_in({
	action_id = 23111,
	run = function(step)
		if step.creature:is_player() and not solved(step.creature, "DoorInvisible") then
			step.creature:teleport(step.from)
		end
	end,
})

-- 3. The stone door.
local STONE_DOOR = at(31983, 31960, 14)

tools.want("ointment", {
	position = STONE_DOOR,
	run = function(use)
		if solved(use.player, "DoorMedusa") or not use.item:remove(1) then
			return false
		end
		world.effect(STONE_DOOR, "green magic")
		solve(use.player, "DoorMedusa", "As Medusa's Ointment takes effect, the door is unpetrified. "
			.. "You can use it now.")
	end,
})

-- 4. The painted door, with a paint made of three things.
local DUST, JUICE, EGG, MIXED, PAINT = 30004, 30003, 30005, 30006, 29994
local PAINTING = { at(32103, 31921, 13), at(32104, 31921, 13) }

for used, mix in pairs({ [DUST] = { JUICE, MIXED }, [EGG] = { MIXED, PAINT } }) do
	on.use({
		type = used,
		run = function(use)
			local target = use.target
			if not target or not target:is_item() or target:type() ~= mix[1] then
				return false
			elseif use.item:remove(1) and target:remove(1) then
				use.player:hand(mix[2])
			end
		end,
	})
end

on.use({
	type = PAINT,
	run = function(use)
		if not aims_at(use, PAINTING) or solved(use.player, "Painting") or not use.item:remove(1) then
			return false
		end
		solve(use.player, "Painting", "Carefully you paint over the picture. As you are doing so the flat painting "
			.. "deepens. It looks now like a room you can enter.")
	end,
})

local function through_the_painting(place, to)
	on.use({
		position = place,
		run = function(use)
			local player = use.player
			if not solved(player, "Painting") then
				return false
			elseif player:quest(KEYS .. "Painting") == 1 then
				player:set_quest(KEYS .. "Painting", 2)
				player:message("This isn't a normal painting anymore. By using magical paint you transformed it into a "
					.. "portal and can easily pass it.")
			end
			player:teleport(to)
			world.effect(to, "teleport")
		end,
	})
end

through_the_painting(PAINTING, at(32114, 32014, 13))
through_the_painting(at(32114, 32013, 13), at(32103, 31922, 13))

local BUSH, PICKED_BUSH, SUN_FRUIT = 29969, 29970, 29995

on.use({
	type = BUSH,
	run = function(use)
		local bush = use.item:position()
		if not change_for(60 * MINUTE, BUSH, PICKED_BUSH, bush) then
			return false
		end
		use.player:hand(SUN_FRUIT, 2)
		use.player:message("You have found some sun fruits.")
		world.effect(bush, "red magic")
	end,
})

-- 5. The ice bird door.
on.use({
	type = 30009,
	run = function(use)
		if solved(use.player, "MushRoom") or not use.item:remove(1) then
			return false
		end
		world.effect(use.player:position(), "green magic")
		use.player:say("Munch.")
		solve(use.player, "MushRoom")
	end,
})

-- 6. The skull door: each skull to its skeleton, as the book tells.
local ANATOMY_BOOK = 29991

for skull, coffin in pairs({
	[29988] = { at(32071, 31977, 14), "minotaur" }, [29989] = { at(32074, 31977, 14), "orc" },
	[29990] = { at(32077, 31977, 14), "troll" },
}) do
	on.use({
		type = skull,
		run = function(use)
			local player, quest = use.player, KEYS .. "SequenceSkulls"
			if not aims_at(use, { coffin[1] }) or solved(player, "SequenceSkulls") then
				return false
			elseif player:carries(ANATOMY_BOOK) < 1 then
				player:message("You don't know where this skull belongs. A book about anatomy could tell you.")
				return
			elseif not use.item:remove(1) then
				return false
			end
			world.effect(coffin[1], "green magic")
			local text = ("You put the %s skull into the coffin within the %s skeleton. One of the door's locks clicks.")
				:format(coffin[2], coffin[2])
			if player:quest(quest) == 2 then
				solve(player, "SequenceSkulls", text)
			else
				player:set_quest(quest, player:quest(quest) + 1)
				player:message(text)
			end
		end,
	})
end

-- 7. The empty door: its lock is now part of a table.
local OLD_LOCK, NAIL, EMPTY_DOOR = 29992, 953, at(32091, 31970, 14)

tools.want({ "pick", "kitchen_knife" }, {
	position = { at(32005, 32002, 14), at(32005, 32003, 14), at(32006, 32002, 14), at(32006, 32003, 14) },
	run = function(use)
		local player = use.player
		if player:quest(KEYS .. "Lock") >= 1 then
			player:message("You already removed the old lock.")
			return
		end
		player:hand(OLD_LOCK)
		player:hand(NAIL, 4)
		player:set_quest(KEYS .. "Lock", 1)
		player:message("This table is made of several old doors. One of them has a noticeable ornate lock. "
			.. "Perhaps you could lever it out with a tool.")
	end,
})

on.use({
	type = OLD_LOCK,
	run = function(use)
		local player = use.player
		if not aims_at(use, { EMPTY_DOOR }) or player:quest(KEYS .. "Questline") ~= 1 then
			return false
		elseif tally(player, KEYS .. "Count", PUZZLES) < 6 then
			player:message("The other six dream doors have to be unlocked first.")
			return
		elseif not use.item:remove(1) then
			return false
		end
		player:set_quest(KEYS .. "Count", 7)
		player:set_quest(KEYS .. "Questline", 2)
		player:message("You insert the old lock into the door. It fits perfectly.")
		player:achieve("Keeper of the 7 Keys")
		world.effect(EMPTY_DOOR, "blue magic")
	end,
})

local function least(quest, value)
	return function(player) return player:quest(quest) >= value end
end

-- { where it is, may(player), what else it says to who may not }
local DOORS = {
	{ at(32761, 32630, 7), least(RELEASE .. "Questline", 1) },
	{ at(32700, 32244, 9), least(HOUSE .. "Questline", 1) },
	{ at(32700, 32255, 9), least(HOUSE .. "Questline", 1) },
	{ at(32700, 32275, 8), least(HOUSE .. "Questline", 1) },
	{ at(32693, 32238, 8), least(HOUSE .. "Questline", 1) },
	{ at(33088, 32388, 8), least(HOUSE .. "Questline", 1) },
	{ at(32671, 32652, 7), least(HOUSE .. "Questline", 1) },
	{ at(32719, 32264, 8), least(HOUSE .. "Cellar", 1) },
	-- Whoever has placed the idols leaves by the other side.
	{ at(32606, 32629, 9), function(player) return seeks(player, "Temple") end },
	{ at(33625, 32525, 14), least(CATHEDRAL .. "WordCount", 3) },
	{ at(33640, 32551, 14), least(CATHEDRAL .. "WordCount", 3) },
	{ at(33657, 32551, 14), least(CATHEDRAL .. "WordCount", 3) },
	{ STONE_DOOR, least(KEYS .. "DoorMedusa", 1) },
	{ at(32051, 31998, 14), least(KEYS .. "MushRoom", 2) },
	{ at(32074, 31974, 14), least(KEYS .. "SequenceSkulls", 3) },
	{ at(31983, 32000, 14), least(KEYS .. "Questline", 2) },
	{
		EMPTY_DOOR, least(KEYS .. "Questline", 2),
		"The lock in this door is missing. Perhaps you can find a matching lock somewhere?",
	},
}

doorway.guard(23101, DOORS)

-- The gates between the world and the two courts.
passages.open({ action_id = 3200, to = at(33672, 32228, 7) }) -- into the Summer Court
passages.open({ action_id = 3201, to = at(33584, 32208, 7) })
passages.open({ action_id = 3202, to = at(33675, 32148, 7) }) -- into the Winter Court
passages.open({ action_id = 3203, to = at(32354, 31248, 3) })

-- The sun fruit is pressed.
tools.want("juice_squeezer", {
	type = SUN_FRUIT, carried = true,
	run = function(_, fruit)
		fruit:become(JUICE)
	end,
})
