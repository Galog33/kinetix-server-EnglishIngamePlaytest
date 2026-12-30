-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Secret Library: the six places that hold its secret and the way into it.
-- The fights are in `../fights/secret_library.lua`.
-- ASSUMED(15.40): what happens is as players tell on TibiaWiki; the words that
-- nobody tells come from Canary.
local quests, passages, places = include("tools/quests"), include("quests/passages"), include("quests/places")
local findings, hunts, doorway = include("quests/findings"), include("quests/hunts"), include("doorway")

local at = world.position
local MINUTE = 60 * 1000
local LIBRARY = "U11_80.TheSecretLibrary."
local ISLES, FISHMEN, ASURI = LIBRARY .. "SmallIslands.", LIBRARY .. "LiquidDeath.", LIBRARY .. "Asuras."
local FALCONS, DESERT, MUSEUM = LIBRARY .. "FalconBastion.", LIBRARY .. "Darashia.", LIBRARY .. "MoTA."

-- A rule that asks for a quest to have come this far.
local function least(quest, value)
	return function(player) return player:quest(quest) >= value end
end

-- Takes a quest this far, and never back.
local function reach(player, quest, value)
	if player:quest(quest) < value then
		player:set_quest(quest, value)
	end
end

-- Places that lead to others: { from, to, may, refusal, passed, effect }.
local function ways(list)
	for _, way in ipairs(list) do
		passages.open({
			position = way[1], to = way[2], passed = way.passed, effect = way.effect,
			may = way.may and function(player) return way.may(player), way.refusal end,
		})
	end
end

-------------------------------------------------------------------- the library

local POFF, TELEPORT = 3, 11

-- The monument on the Isle of the Kings opens to who has the permission.
quests.want("scythe", {
	position = at(32177, 31925, 7),
	run = function(use, _, tile)
		if use.player:quest(LIBRARY .. "LibraryPermission") ~= 7 then
			world.effect(tile.position, POFF)
			return
		end
		local library = at(32515, 32535, 12)
		if use.player:teleport(library) then
			world.effect(library, TELEPORT)
		end
	end,
})

local function rested(boss)
	return function(player) return player:boss_wait_left(boss) <= 0 end
end
local TIRED = "You are still exhausted from your last battle."

ways({
	{ at(32616, 32529, 13), at(32720, 32770, 10), may = rested("Mazzinor"), refusal = TIRED },
	{ at(32464, 32654, 12), at(32720, 32746, 10), may = rested("Lokathmor"), refusal = TIRED },
	{ at(32662, 32713, 13), at(32746, 32770, 10), may = rested("Ghulosh"), refusal = TIRED },
	{ at(32660, 32736, 12), at(32746, 32746, 10), may = rested("Gorzindel"), refusal = TIRED },
	{ at(32750, 32696, 10), at(32466, 32652, 12) }, { at(32755, 32729, 10), at(32664, 32711, 13) },
	{ at(32687, 32726, 10), at(32662, 32734, 12) }, { at(32724, 32728, 10), at(32618, 32527, 13) },
	-- The hall of the invasion.
	{ at(32480, 32601, 15), at(32674, 32738, 11) }, { at(32672, 32736, 11), at(32480, 32597, 15) },
	{ at(32726, 32748, 11), at(32480, 32597, 15) },
})

------------------------------------------------------------------ High and Dry

local HAWSER, STAGE = 28707, ISLES .. "BoatStages"
local WRECK = "You see the scattered parts of a wrecked ship. Miraculously the ship telescope survived the wreck; "
	.. "it seems still to be intact."

on.step_in({
	action_id = 4936,
	run = function(step)
		local player = step.creature
		if player:is_player() and player:quest(STAGE) < 1 then
			player:set_quest(STAGE, 1)
			player:message(WRECK)
		end
	end,
})

local function mend_raft(player)
	if player:quest(STAGE) >= 2 or player:quest(ISLES .. "Hawser") ~= 1 or not player:take(HAWSER, 1) then
		return false
	end
	player:set_quest(STAGE, 2)
	player:message("You use the hawser to lash up the loose planks. The raft should be seaworthy now.")
end

on.use({
	type = HAWSER,
	run = function(use)
		if not use.target or not use.target:is_item() or use.target:action_id() ~= 4937 then
			return false
		end
		return mend_raft(use.player)
	end,
})

on.use({
	action_id = 4935, -- the ship's telescope
	run = function(use)
		local player = use.player
		if player:quest(STAGE) >= 3 then
			player:message("You already have all information you need from observing the stellar constellations.")
		elseif not world.is_night() then
			player:message("The telescope provides a perfect view over the endless ocean - no land in sight.")
		elseif player:quest(STAGE) == 2 then
			player:set_quest(STAGE, 3)
			player:message("By using the telescope you observate the stellar constellations. This should help you to "
				.. "navigate your way back to mainland.")
		else
			player:message("The stars would show you the way, but the raft would sink for sure.")
		end
	end,
})

on.step_in({
	action_id = 4937, -- the raft
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		end
		local stage = player:quest(STAGE)
		if stage >= 3 then
			player:teleport(at(32187, 32473, 7))
			reach(player, ISLES .. "Questline", 3)
			player:message("The raft was not that solid in the end, its parts are floating in the ocean now. But at "
				.. "least you reached dry land.")
		elseif stage == 2 then
			player:message("Without any points of orientation you will never find your way back. Try to find a way to "
				.. "improve your navigation.")
		elseif mend_raft(player) == false then
			player:message("There are still some loose planks and hawsers. You can't use the raft like this, it will "
				.. "sink for sure.")
		end
	end,
})

-- The other isles of the wrecks: a turtle that wants a fish, and an ice portal.
local FISH = 3578
ways({
	{
		at(32460, 32928, 7), at(32316, 32701, 7), refusal = "The turtle is hungry... You must feed it.",
		may = function(player) return player:quest(ISLES .. "Turtle") == 1 or player:take(FISH, 1) end,
	},
	{ at(32119, 31734, 7), at(32127, 31665, 7) },
})

------------------------------------------------------------------ Liquid Death

local SQUEEZE = "You squeeze through an ancient small passage. There are small symbols carved deep into the "
	.. "coral you cannot read."
local IDOLS, STAYS_FIXED = { [15895] = 15894, [15896] = 15897 }, 10 * 1000
local STATUES = {
	at(33598, 31398, 14), at(33602, 31439, 13), at(33587, 31461, 14), at(33588, 31461, 14), at(33549, 31459, 14),
	at(33577, 31475, 15), at(33612, 31465, 15), at(33565, 31423, 13), at(33574, 31441, 15),
}

ways({
	{
		at(32871, 32510, 7), at(32881, 32471, 9), effect = "water splash", may = least(FISHMEN .. "Questline", 1),
		refusal = "You are not ready to pass yet.",
		passed = function(player)
			player:achieve("Spectulation")
			reach(player, FISHMEN .. "Questline", 2)
		end,
	},
	{ at(32881, 32473, 9), at(32871, 32513, 7), effect = "water splash" },
	{
		at(33584, 31388, 13), at(33584, 31391, 13), may = least(FISHMEN .. "Questline", 4),
		refusal = "You are not ready to pass yet.",
		passed = function(player)
			player:message(SQUEEZE)
			reach(player, FISHMEN .. "Questline", 5)
		end,
	},
	{ at(33560, 31395, 13), at(33561, 31391, 13) },
	{
		at(33525, 31464, 14), at(33525, 31464, 15),
		may = function(player) return player:quest(FISHMEN .. "Questline") >= 6 and rested("Brokul")(player) end,
		refusal = "Without the help of other Njey you will probably not make enough of a difference in this battle.",
	},
})

on.use({
	position = at(32881, 32435, 8),
	run = function(use)
		if use.item:type() ~= 14072 or use.player:quest(FISHMEN .. "Questline") ~= 2 then
			return false
		end
		use.player:set_quest(FISHMEN .. "Questline", 3)
		use.player:message("The descriptions in this book look like plans detailing the launch of a large-scale assault.")
	end,
})

for number, place in ipairs(STATUES) do
	on.use({
		position = place,
		run = function(use)
			local player, broken = use.player, use.item:type()
			local fixed, mine = IDOLS[broken], FISHMEN .. "Statue" .. number
			if not fixed then
				return false
			elseif player:quest(mine) == 1 then
				player:message("You recently fixed that idol.")
				return
			end
			player:set_quest(mine, 1)
			local done = 0
			for other = 1, #STATUES do
				done = done + player:quest(FISHMEN .. "Statue" .. other)
			end
			player:set_quest(FISHMEN .. "StatueCount", done)
			if done == #STATUES then
				reach(player, FISHMEN .. "Questline", 6)
			end
			player:message("The Njey will appreciate your help.")
			use.item:become(fixed)
			world.effect(place, "thunder")
			after(STAYS_FIXED, function() places.change(fixed, broken, place) end)
		end,
	})
end

--------------------------------------------------------------------- The Lament

local EBONY, SKULL, UNSTRUNG, HAIR, FIDDLE = 28491, 28489, 28492, 28490, 28493
local LOCKED, UNLOCKED, STAYS_UNLOCKED = 23873, 23877, 10 * 1000
local PERFUME, SCENT_LASTS, SECRET_MAP, STORY = 28495, 10 * 60, 28908, ASURI .. "Questline"
local BEFORE_PORTAL = world.region({ areas = { { 32807, 32762, 32809, 32768, 10 } } })
local LEVEL = 250

local function invited(player)
	if player:quest(ASURI .. "FlammingOrchid") < 1 or player:quest(STORY) < 1 then
		return false, "You do not have permission."
	end
	return player:level() >= LEVEL, "You do not have enough level."
end

on.use({
	action_id = 4910, -- the wall mirror
	run = function(use)
		local may, reason = invited(use.player)
		if not may then
			use.player:message(reason)
			return
		end
		use.player:teleport(at(32814, 32754, 9))
		world.effect(use.player:position(), "teleport")
	end,
})

-- The other door with this mark, that of the Flaming Orchid: asura_palace.lua.
doorway.guard(4911, { { at(32962, 32674, 2), invited } })

for key, door in pairs({ [28476] = at(32813, 32813, 9), [28477] = at(32864, 32810, 9) }) do
	on.use({
		type = key,
		run = function(use)
			if use.at ~= door or not places.change(LOCKED, UNLOCKED, door) then
				return false
			end
			after(STAYS_UNLOCKED, function() doorway.close(places.find(UNLOCKED, door), LOCKED) end)
		end,
	})
end

on.use({
	type = PERFUME,
	run = function(use)
		if use.item:remove(1) then
			use.player:set_quest(ASURI .. "Fragrance", time() + SCENT_LASTS)
			use.player:message("Hmmmm, what an infatuating fragrance!")
		end
	end,
})

-- Puts a part of the fiddle on another one.
local function assembles(part, other, into, text)
	on.use({
		type = part,
		run = function(use)
			local player, target = use.player, use.target
			if not target or not target:is_item() or target:type() ~= other then
				return false
			elseif target:remove(1) then
				use.item:become(into)
				player:message(text)
				if into == FIDDLE then
					reach(player, STORY, 2)
				end
			end
		end,
	})
end
assembles(EBONY, SKULL, UNSTRUNG,
	"You attach the ebony wood to the skull. This should meet the requirements of a fingerboard.")
assembles(UNSTRUNG, HAIR, FIDDLE,
	"You tack the hair to the ebony fingerboard. The strands should be adequate to serve as strings.")

on.use({
	type = FIDDLE,
	run = function(use)
		local player = use.player
		local stage, there = player:quest(STORY), BEFORE_PORTAL:contains(player:position())
		if stage == 2 then
			player:message("*There was once a maiden fair, with dark eyes and silken hair. Far away from home she died. "
				.. "No grave, no wake, no mourning.*")
			world.effect(player:position(), "purple sound")
			if there then
				player:set_quest(STORY, 3)
			end
			return
		elseif stage == 4 and there then
			player:set_quest(STORY, 5)
			player:message("You are playing the Peacock Ballad and the portal opens.")
		else
			player:message("You are playing the bone fiddle.")
		end
		world.effect(player:position(), "white sound")
	end,
})

ways({
	{ at(32860, 32798, 11), at(32887, 32772, 9) }, { at(32886, 32772, 9), at(32860, 32799, 11) },
	{
		at(32808, 32765, 10), at(32881, 32828, 11), may = least(STORY, 5),
		refusal = "You can not use this portal yet.",
	},
	{ at(32881, 32829, 11), at(32809, 32765, 10) },
})

on.step_in({
	position = { at(32881, 32820, 11), at(32882, 32820, 11) }, -- before the writing desk
	run = function(step)
		local player = step.creature
		if player:is_player() and player:quest(STORY) == 5 and player:give(SECRET_MAP, 1) then
			player:set_quest(STORY, 6)
			player:message("You have discovered an old writing desk that contains an ancient map.")
		end
	end,
})

hunts.each({
	monster = "The Flaming Orchid",
	run = function(player) reach(player, ASURI .. "FlammingOrchid", 1) end,
})

--------------------------------------------------------- The Order of the Falcon

local KILLED = FALCONS .. "KillingBosses"
local CHALK, BUCKET, SYMBOL = 28468, 2873, at(33201, 31763, 1)

-- Whoever brings them down one after the other gets further.
for number, boss in ipairs({
	"Grand Commander Soeren", "Preceptor Lazare", "Grand Chaplain Gaunder", "Grand Canon Dominus", "Dazed Leaf Golem",
}) do
	hunts.advance({ monster = boss, quest = KILLED, from = number - 1, to = number })
end

doorway.guard(4920, {
	{ at(33376, 31335, 3), least(KILLED, 1) }, { at(33371, 31349, 4), least(KILLED, 2) },
	{ at(33376, 31349, 4), least(KILLED, 2) }, { at(33375, 31346, 5), least(KILLED, 2) },
	{ at(33363, 31346, 7), least(KILLED, 4) }, { at(33366, 31343, 7), least(KILLED, 4) },
})

for _, boat in ipairs({
	{
		at(33373, 31309, 7), at(33382, 31292, 7),
		"A small island emerges out of the mist as you row towards a tiny light inside a dark, foreboding chapel.",
	},
	{ at(33382, 31294, 7), at(33374, 31310, 7), "Your heart lightens as you return from the gloomy isle." },
	{ at(33344, 31348, 7), at(33326, 31352, 7) }, { at(33328, 31352, 7), at(33346, 31348, 7) },
}) do
	on.use({
		position = boat[1],
		run = function(use)
			local player = use.player
			if player:quest(KILLED) < 3 then
				player:message("You can not use this boat yet.")
				return
			end
			player:teleport(boat[2])
			world.effect(boat[2], "teleport")
			if boat[3] then
				player:message(boat[3])
			end
		end,
	})
end

on.use({
	type = CHALK,
	run = function(use)
		local player = use.player
		if use.at ~= SYMBOL then
			return false
		elseif not world.is_night() then
			player:message("You can only use this entrance during the night.")
			return
		end
		use.item:become(BUCKET, 0)
		player:teleport(at(33356, 31309, 4))
		world.effect(player:position(), "teleport")
		player:message("Once more you mix the chalk with a drop of your blood and a bit of water and renew the symbol on "
			.. "the floor...")
	end,
})

ways({
	{ at(33310, 31325, 8), at(33329, 31331, 9), may = least(KILLED, 5) }, { at(33329, 31333, 9), at(33308, 31325, 8) },
})

for _, eye in ipairs({
	at(33298, 31287, 9), at(33297, 31287, 9), at(33296, 31287, 9), at(33296, 31288, 9), at(33298, 31288, 9),
	at(33298, 31289, 9), at(33297, 31289, 9),
}) do
	passages.open({
		position = eye, to = at(33363, 31341, 9),
		may = function(player) return rested("Grand Master Oberon")(player), TIRED end,
	})
end

--------------------------------------------------------- The Path of Defiances

local PATH, STEPS, EATEN, COLOURS = DESERT .. "Questline", DESERT .. "PuzzleSqm", DESERT .. "EatenFood", DESERT .. "ColorPuzzle"
local GRANTED = "Access granted!"

ways({
	{
		at(33110, 32385, 7), at(32958, 32320, 8), may = least(PATH, 1),
		passed = function(player) reach(player, PATH, 2) end,
	},
	{ at(32958, 32322, 8), at(33110, 32387, 7) },
	{ at(32955, 32288, 10), at(32955, 32284, 10), may = least(COLOURS, 1), refusal = "You have to master the challenge first!" },
	{ at(32942, 32283, 10), at(32942, 32288, 10) }, { at(32945, 32313, 8), at(33101, 32381, 7) },
})

-- The first: an unseen path from the carpet to the door. A wrong step and it
-- begins again.
local UNSEEN = {
	at(32965, 32310, 9), at(32965, 32309, 9), at(32964, 32309, 9), at(32963, 32309, 9), at(32962, 32309, 9),
	at(32961, 32309, 9), at(32960, 32309, 9), at(32959, 32309, 9), at(32959, 32310, 9), at(32959, 32311, 9),
	at(32958, 32311, 9), at(32957, 32311, 9), at(32956, 32311, 9), at(32956, 32310, 9), at(32955, 32310, 9),
	at(32954, 32310, 9), at(32953, 32310, 9), at(32953, 32311, 9), at(32953, 32312, 9), at(32953, 32313, 9),
	at(32953, 32314, 9), at(32954, 32314, 9), at(32955, 32314, 9), at(32956, 32314, 9), at(32956, 32315, 9),
	at(32956, 32316, 9), at(32956, 32317, 9), at(32957, 32317, 9), at(32957, 32318, 9), at(32957, 32319, 9),
	at(32958, 32319, 9), at(32959, 32319, 9), at(32960, 32319, 9), at(32960, 32318, 9), at(32960, 32317, 9),
	at(32961, 32317, 9), at(32962, 32317, 9), at(32962, 32318, 9), at(32962, 32319, 9),
}

on.step_in({
	action_id = 4931,
	run = function(step)
		local player = step.creature
		local done = player:is_player() and player:quest(STEPS) or #UNSEEN
		if done >= #UNSEEN then
			return
		end
		local right = step.position == UNSEEN[done + 1]
		-- The carpet is where it begins, whatever was done before.
		done = right and done + 1 or step.position == UNSEEN[1] and 1 or 0
		player:set_quest(STEPS, done)
		world.effect(step.position, done > 0 and "white sound" or "red sound")
		if done == #UNSEEN then
			player:say(GRANTED)
		end
	end,
})

-- The second: a corridor full of the dead.
on.step_in({
	position = at(32967, 32319, 9),
	run = function(step)
		if step.creature:is_player() then
			reach(step.creature, PATH, 4)
		end
	end,
})

-- The third: each carpet as many times as the wall shows, and in this order.
local CARPETS = { at(32948, 32288, 10), at(32945, 32288, 10), at(32951, 32288, 10) } -- green, red and blue
local ORDER = { 1, 2, 2, 3, 3, 3 }
local trodden = {} -- by name of the player

for carpet, place in ipairs(CARPETS) do
	on.step_in({
		position = place,
		run = function(step)
			local player = step.creature
			if not player:is_player() or player:quest(COLOURS) == 1 then
				return
			end
			local done = trodden[player:name()] or 0
			done = ORDER[done + 1] == carpet and done + 1 or carpet == ORDER[1] and 1 or 0
			trodden[player:name()] = done
			if done == #ORDER then
				trodden[player:name()] = nil
				player:set_quest(COLOURS, 1)
				player:say(GRANTED)
			elseif done == 0 then
				world.effect(place, "red sound")
			end
		end,
	})
end

-- The fourth: food for three statues, and to the door while their eyes shine.
local DARK, SHINING, SHINES_FOR = 27987, 27989, MINUTE
local STONES = { at(32963, 32282, 10), at(32963, 32284, 10), at(32963, 32286, 10) }

on.startup(function() places.change(DARK, SHINING, at(32961, 32280, 10)) end)
on.laid({
	action_id = 4932,
	run = function(event)
		local eye = event.position:offset(-2, 0)
		local rows = 0
		for _, stone in ipairs(STONES) do
			rows = rows + (stone == event.position and 1 or 0)
		end
		if rows == 0 or not world.is_food(event.moved:type()) or not places.find(DARK, eye) or not event.moved:remove(1) then
			return
		end
		places.change(DARK, SHINING, eye)
		world.effect(eye, "yellow energy")
		after(SHINES_FOR, function() places.change(SHINING, DARK, eye) end)
	end,
})

local function statues_pleased(player)
	if player:quest(EATEN) >= 3 then
		return true
	end
	for _, stone in ipairs(STONES) do
		if not places.find(SHINING, stone:offset(-2, 0)) then
			return false
		end
	end
	player:set_quest(EATEN, 4)
	reach(player, PATH, 6)
	return true
end

doorway.guard(4930, {
	{ at(32963, 32319, 9), least(STEPS, #UNSEEN) }, { at(32955, 32304, 9), least(DESERT .. "SecondChest", 1) },
	{ at(32984, 32314, 9), least(DESERT .. "FirstChest", 1) }, { at(32968, 32324, 9), least(DESERT .. "SecondChest", 1) },
	{ at(32978, 32290, 10), statues_pleased }, { at(32963, 32297, 8), least(PATH, 7) },
	{ at(32963, 32299, 8), least(PATH, 7) }, { at(32963, 32301, 8), least(PATH, 7) },
	{ at(32963, 32303, 8), least(PATH, 7) },
})

for _, chest in ipairs({
	-- { where, what remembers it, what is in it, how far it takes }
	{ at(32970, 32314, 9), "FirstChest", 28538, 3 }, { at(32980, 32308, 9), "SecondChest", 28536, 5 },
	{ at(32955, 32282, 10), "ThirdChest", 28537 }, { at(32983, 32289, 10), "FourthChest", 28535 },
	{ at(32944, 32309, 8), "FifthChest", 28818, 8 },
}) do
	findings.add({
		position = chest[1], quest = DESERT .. chest[2], gives = { { chest[3], 1 } },
		found = ("You have found a %s."):format(kind(chest[3], "name")), empty = "It is empty.",
		taken = function(player)
			if chest[4] then
				reach(player, PATH, chest[4])
			end
		end,
	})
end

-- The ritual, with what the four held.
local TOTEMS = {
	-- { what is used, where, the altar without it and with it }
	{ 28535, at(32945, 32292, 8), 28531, 28532, "FirstTotem" }, { 28537, at(32947, 32292, 8), 28527, 28528, "SecondTotem" },
	{ 28538, at(32949, 32292, 8), 28533, 28534, "ThirdTotem" }, { 28536, at(32951, 32292, 8), 28529, 28530, "FourthTotem" },
}

for _, totem in ipairs(TOTEMS) do
	local item, place, bare, full, mine = unpack(totem)
	on.use({
		type = item,
		run = function(use)
			local player = use.player
			if use.at ~= place or player:quest(DESERT .. mine) == 1 or not places.find(bare, place)
				or not use.item:remove(1) then
				return false
			end
			places.change(bare, full, place)
			world.effect(place, "hit area")
			after(15 * 1000, function() places.change(full, bare, place) end)
			player:set_quest(DESERT .. mine, 1)
			for _, other in ipairs(TOTEMS) do
				if player:quest(DESERT .. other[5]) ~= 1 then
					return
				end
			end
			reach(player, PATH, 7)
			player:say(GRANTED)
		end,
	})
end

--------------------------------------------------------- Bursting at the Seams

local SEAMS = MUSEUM .. "Questline"
local function burns(place)
	return function()
		for x = -1, 1 do
			world.effect(place:offset(x, 0), "fire attack")
		end
	end
end

ways({
	{
		at(33246, 32107, 8), at(33246, 32096, 8), may = least(SEAMS, 2), effect = false,
		passed = function(player)
			reach(player, SEAMS, 3)
			burns(at(33246, 32096, 8))()
		end,
	},
	{ at(33246, 32098, 8), at(33246, 32109, 8), effect = false, passed = burns(at(33246, 32109, 8)) },
})

doorway.guard(4905, {
	{ at(33246, 32122, 8), least(SEAMS, 2) }, { at(33208, 32071, 8), least(MUSEUM .. "LeverPermission", 1) },
	{ at(33208, 32074, 8), least(MUSEUM .. "LeverPermission", 1) }, { at(33341, 32117, 10), least(MUSEUM .. "FinalBasin", 1) },
	{ at(33344, 32120, 10), least(MUSEUM .. "SkullSample", 1) },
})

-- The first seal: from a lever that ticks to another, in time.
local LEVER, PULLED, TICKS_FOR = 9110, 9111, 2 * 60

on.use({
	position = at(33251, 32039, 8),
	run = function(use)
		local player = use.player
		if use.item:type() ~= LEVER or player:quest(SEAMS) ~= 5 then
			return false
		end
		player:set_quest(MUSEUM .. "MuseumTimer", time() + TICKS_FOR)
		player:say("As you turn the lever you can hear it ticking. Maybe you should hurry up!")
		use.item:become(PULLED)
		after(5 * 1000, function() places.change(PULLED, LEVER, at(33251, 32039, 8)) end)
	end,
})
on.use({
	position = at(33204, 32069, 8), -- the bone lever
	run = function(use)
		local player = use.player
		if player:quest(SEAMS) == 3 then
			player:set_quest(SEAMS, 4)
			player:say("You don't know what to do.")
		elseif player:quest(SEAMS) == 5 and player:quest(MUSEUM .. "LeverPermission") ~= 1 then
			if player:quest(MUSEUM .. "MuseumTimer") > time() then
				player:set_quest(MUSEUM .. "LeverPermission", 1)
				player:say("back, back, up, right, left")
			else
				player:say("You're too late.")
			end
		else
			return false
		end
	end,
})

-- The second seal: a ball of energy out of the crystals for each basin.
local CRYSTAL = 15846
local energy_balls = { 27867, 27868, 27869 }
-- ASSUMED(15.40): two minutes, from Canary. Players tell of "a few".
local READY_AT, REST = "quests.secret_library.crystal_at", 2 * 60

quests.want("pick", {
	type = CRYSTAL,
	run = function(use)
		local player = use.player
		if (player:data(READY_AT) or 0) > time() then
			player:say("Digging crystal is exhausting. You're still weary from your last prospect.")
			return
		end
		local ball = energy_balls[math.random(#energy_balls)]
		player:set_data(READY_AT, time() + REST)
		player:hand(ball)
		player:say(("You have found a %s."):format(kind(ball, "name")))
	end,
})

local BASINS = {
	[27868] = { at(33219, 32100, 9), "YellowGem" }, [27867] = { at(33260, 32084, 9), "GreenGem" },
	[27869] = { at(33318, 32090, 9), "RedGem" },
}

for ball, basin in pairs(BASINS) do
	on.use({
		type = ball,
		run = function(use)
			local quest = MUSEUM .. basin[2]
			if use.at ~= basin[1] or use.player:quest(quest) == 1 or not use.item:remove(1) then
				return false
			end
			use.player:set_quest(quest, 1)
			world.effect(basin[1], "purple sound")
		end,
	})
end

for x = 33286, 33288 do
	for y = 32106, 32107 do
		on.step_in({
			position = at(x, y, 9),
			run = function(step)
				local player = step.creature
				for _, basin in pairs(player:is_player() and BASINS or {}) do
					if player:quest(MUSEUM .. basin[2]) ~= 1 then
						player:teleport(at(33226, 32084, 9))
						world.effect(player:position(), "teleport")
						return
					end
				end
			end,
		})
	end
end

-- The third seal: a rod whose fire only lasts from one basin to the next.
local ROD, FIRE_STONE, FIRE_ROD, FIRE_LASTS = 27847, 28709, 28708, 14
local COAL_BASIN, LAST_BASIN, STONE_BACK = 2113, at(33339, 32117, 10), 2 * 60
local STONE_LEVER = at(33218, 32096, 10)
local burning = {} -- by name of the player, until when

local function burn(player, kind)
	local name = player:name()
	local till = {}
	burning[name] = till
	after(FIRE_LASTS * 1000, function()
		if burning[name] ~= till then
			return
		end
		burning[name] = nil
		if player:exists() and player:take(kind, 1) then
			world.effect(player:position(), "poff")
			if kind == FIRE_ROD then
				player:hand(ROD, 1)
			end
		end
	end)
end

on.use({
	position = STONE_LEVER,
	run = function(use)
		local player, ready = use.player, MUSEUM .. "TakenRod"
		if player:quest(MUSEUM .. "FinalBasin") == 1 or player:quest(ready) > time() then
			player:message("It is empty.")
		elseif player:give(FIRE_STONE, 1) then
			player:set_quest(ready, time() + STONE_BACK)
			burn(player, FIRE_STONE)
		end
	end,
})

on.use({
	type = FIRE_STONE,
	run = function(use)
		local rod = use.target
		if not rod or not rod:is_item() or rod:type() ~= ROD or not use.item:remove(1) then
			return false
		end
		rod:become(FIRE_ROD)
		burn(use.player, FIRE_ROD)
	end,
})

on.use({
	type = FIRE_ROD,
	run = function(use)
		local player, basin = use.player, use.target
		if not basin or not basin:is_item() then
			return false
		elseif basin:type() == COAL_BASIN then
			burn(player, FIRE_ROD)
			player:say("Recharging...")
		elseif use.at == LAST_BASIN and player:quest(MUSEUM .. "FinalBasin") ~= 1 then
			player:set_quest(MUSEUM .. "FinalBasin", 1)
			world.effect(LAST_BASIN, "fire area")
		else
			return false
		end
	end,
})

on.use({
	type = 27874, -- a sample of monster blood
	run = function(use)
		local quest = MUSEUM .. "SkullSample"
		if use.at ~= at(33348, 32117, 10) or use.player:quest(quest) == 1 or not use.item:remove(1) then
			return false
		end
		use.player:set_quest(quest, 1)
		world.effect(use.at, "blood")
	end,
})

-- The fourth seal: three minutes among the lava golems, from the inscriptions on.
local TRIAL_LASTS = 3 * 60
ways({
	{ at(33344, 32117, 10), at(33363, 32146, 10), may = least(MUSEUM .. "FinalBasin", 1) },
	{
		at(33365, 32147, 10), at(33336, 32117, 10),
		may = function(player) return player:quest(MUSEUM .. "TrialTimer") <= time() end,
	},
})
on.step_in({
	action_id = 4907,
	run = function(step)
		local player = step.creature
		if player:is_player() and player:quest(SEAMS) == 5 then
			player:set_quest(SEAMS, 6)
			player:set_quest(MUSEUM .. "TrialTimer", time() + TRIAL_LASTS)
			player:say("rkawdmawfjawkjnfjkawnkjnawkdjawkfmalkwmflkmawkfnzxc")
		end
	end,
})

-- The falcon shield is forged on one anvil only, with the mould and a patch of
-- fine cloth.
local PLAIN_SHIELD, FALCON_SHIELD, MOULD, FINE_CLOTH = 28721, 28722, 28824, 28821
local ANVIL, SMOKES = world.position(33363, 31342, 7), world.position(33361, 31341, 7)

quests.use_on(PLAIN_SHIELD, {
	position = ANVIL,
	run = function(use)
		local player = use.player
		if player:carries(MOULD) < 1 or player:carries(FINE_CLOTH) < 1 then
			return false
		end
		local where = player:exchange({
			item = use.item, carried = { { FINE_CLOTH, 1 } }, gives = { { FALCON_SHIELD, 1 } },
		})
		if where then
			world.effect(ANVIL, "poff")
			world.effect(ANVIL, "hit area")
			world.effect(SMOKES, "smoke")
		end
	end,
})
