-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Bigfoot's Burden: the ways of the gnomes, the tests of a recruit and the
-- tasks of every day. Ranks and rewards are in `lib/quests/bigfoots.lua`, the
-- warzones in `scripts/fights/warzones.lua` and what is said in the files of
-- the NPCs.
-- ASSUMED(15.40): how often a sniffer finds truffles and a stone has a
-- whetstone, how far the hall of the endurance test takes back, and that the
-- way back out of a place asks for no rank.
local bigfoots, hunts = include("quests/bigfoots"), include("quests/hunts")
local passages = include("quests/passages")
local at = world.position

------------------------------------------------------------------- the ways

local CRYSTAL = 16167
local ALPHA_RENOWN, HOT_SPOT_RENOWN = 120, 480

-- What a way asks for: `renown` or `step`, how far in the story, and whether it
-- takes a teleport crystal.
local function way(from, to, asks)
	asks = asks or {}
	passages.open({
		position = from,
		to = to,
		may = function(player)
			if asks.leaves then
				return true
			elseif bigfoots.at(player) < 1 then
				return false, "You have no idea on how to use this device. Xelvar in Kazordoon might tell you more about it."
			elseif bigfoots.renown(player) < (asks.renown or 0) or bigfoots.at(player) < (asks.step or 0) then
				return false, "Your rank among the Gnomes is too low."
			elseif asks.crystal and player:carries(CRYSTAL) < 1 then
				return false, "You need a teleport crystal in order to use this device."
			end
			return true
		end,
		passed = asks.crystal and function(player)
			player:take(CRYSTAL, 1)
		end or nil,
	})
end

-- The cities and the hall where all of them meet: the device there, the one of
-- the gnomes and where that leads.
local GNOMEGATE = at(32801, 31766, 9)
for _, city in ipairs({
	{ at(32628, 31863, 11), at(32803, 31798, 9), at(32627, 31864, 11) },
	{ at(32330, 32173, 9), at(32805, 31743, 9), at(32329, 32172, 9) },
	{ at(32403, 32818, 6), at(32772, 31776, 9), at(32402, 32816, 6) },
	{ at(33187, 32384, 8), at(32827, 31757, 9), at(33186, 32385, 8) },
	{ at(32196, 31183, 8), at(32786, 31754, 9), at(32195, 31182, 8) },
	{ at(33154, 31834, 10), at(32831, 31797, 9), at(33153, 31833, 10) },
}) do
	way(city[1], GNOMEGATE, { crystal = true })
	way(city[2], city[3], { crystal = true })
end

local LEAVES = { leaves = true }
-- The crystal grounds and the truffles.
way(at(32795, 31761, 10), at(33000, 31870, 13))
way(at(33000, 31871, 13), at(32795, 31762, 10), LEAVES)
way(at(32803, 31745, 10), at(32864, 31844, 11))
way(at(32864, 31845, 11), at(32803, 31746, 10), LEAVES)
-- Only for members.
way(at(32789, 31796, 10), at(32771, 31800, 10), { step = bigfoots.MEMBER })
way(at(32772, 31799, 10), at(32790, 31795, 10), LEAVES)
-- Gnomebase Alpha, its golems and the hot spot.
way(at(32796, 31780, 10), at(32988, 31862, 9), { renown = ALPHA_RENOWN })
way(at(32986, 31861, 9), at(32798, 31783, 10), LEAVES)
way(at(33001, 31916, 9), at(32959, 31953, 9), { renown = ALPHA_RENOWN })
way(at(32959, 31952, 9), at(33001, 31915, 9), LEAVES)
way(at(32980, 31907, 9), at(32904, 31894, 13), { renown = HOT_SPOT_RENOWN })
way(at(32904, 31893, 13), at(32979, 31907, 9), LEAVES)

-------------------------------------------------------- the beer of Gnominus

on.use({
	type = 15794, -- while it is fresh
	run = function(use)
		if not use.item:remove(1) then
			return
		end
		if bigfoots.get(use.player, "NeedsBeer") == 1 then
			bigfoots.set(use.player, { NeedsBeer = 0 })
			use.player:message("Your mind feels refreshed!")
		end
		use.player:say("Gulp!")
	end,
})

------------------------------------------------------------- the examinations

local RAYS, LAST_RAYS = world.between(at(32764, 31758, 10), at(32766, 31762, 10)), world.between(at(32764, 31763, 10), at(32767, 31763, 10))

local function shines_through(done)
	return function(step)
		local player = step.creature
		if not player:is_player() or bigfoots.at(player) ~= 8 then
			return
		end
		player:disguise("Skeleton", 2)
		world.effect(step.position, "blue magic")
		if done then
			bigfoots.set(player, { QuestLine = 10 })
			player:message("You have been successfully g-rayed. Now let Doctor Gnomedix inspect your ears!")
		end
	end
end

for _, place in ipairs(RAYS) do
	on.step_in({ position = place, run = shines_through(false) })
end
for _, place in ipairs(LAST_RAYS) do
	on.step_in({ position = place, run = shines_through(true) })
end

local PLATFORM, BETWEEN_WORDS = at(32767, 31771, 10), 4
local EXAMINATION = {
	{ "So let the examination begin! Now don't move. Don't be afraid. The good doctor gnome won't hurt you - hopefully!", "energy loss" },
	{ "Now! Now! Don't panic! It's all over soon!" },
	{ "Let me try a bigger chisel!", "poff" },
	{ "We're almost don... holy gnome! What's THIS???" },
	{ "I need a drill! Gnomenursey, quick!" },
	{ "Hold still now! This might tickle a little..", "stun" },
	{ "Take this, you evil ... whatever you are!" },
	{ "I got it! Yikes! What was that? Uhm, well ... you passed the ear examination. Talk to Gnomaticus for your next test.", "blocked hit" },
}
local examined = 0 -- how many were begun, so that whoever steps away begins again

local function examine(player, number, line)
	if number ~= examined or not player:exists() or player:position() ~= PLATFORM then
		return
	end
	local words, effect = unpack(EXAMINATION[line])
	player:message("Gnomedix: " .. words)
	if effect then
		world.effect(PLATFORM, effect)
	end
	if line < #EXAMINATION then
		return after(BETWEEN_WORDS * 1000, function() examine(player, number, line + 1) end)
	end
	bigfoots.set(player, { QuestLine = 11 })
	world.monster("Strange Slime", PLATFORM:offset(0, 1))
end

on.step_in({
	position = PLATFORM,
	run = function(step)
		if step.creature:is_player() and bigfoots.at(step.creature) == 10 then
			examined = examined + 1
			examine(step.creature, examined, 1)
		end
	end,
})

----------------------------------------------------------- the shooting range

local CANNON, FIRED_CANNON = 15709, 15831 -- it is ready again by itself
local VILLAIN, INNOCENT = 15710, 15711
local HITS, SHOWN_FOR = 5, 4

local function clear(target)
	local tile = world.tile(target)
	for _, kind in ipairs({ VILLAIN, INNOCENT }) do
		local dummy = tile:item(kind)
		if dummy then
			dummy:remove()
		end
	end
end

for _, x in ipairs({ 32751, 32753, 32755 }) do
	local stand, cannon, target = at(x, 31789, 10), at(x, 31788, 10), at(x, 31784, 10)
	local turn = 0 -- changes as someone comes or goes

	local function show(player, number)
		if number ~= turn then
			return
		end
		clear(target)
		if not player:exists() or player:position() ~= stand or bigfoots.at(player) ~= 13 then
			return
		end
		world.effect(target, "poff")
		world.create(math.random(2) == 1 and VILLAIN or INNOCENT, 1, target)
		after(SHOWN_FOR * 1000, function() show(player, number) end)
	end

	on.step_in({
		position = stand,
		run = function(step)
			local player = step.creature
			if not player:is_player() then
				return
			elseif bigfoots.at(player) ~= 13 then
				return player:teleport(step.from)
			end
			turn = turn + 1
			show(player, turn)
		end,
	})
	on.step_out({
		position = stand,
		run = function(step)
			if step.creature:is_player() then
				turn = turn + 1
				clear(target)
			end
		end,
	})

	on.use({
		position = cannon,
		run = function(use)
			local player = use.player
			if bigfoots.at(player) == 14 then
				return player:message("You have hit enough targets. Report back!")
			elseif use.item:type() ~= CANNON or bigfoots.at(player) ~= 13 or player:position() ~= stand then
				return
			end
			use.item:become(FIRED_CANNON)
			for y = 1, 3 do
				world.effect(cannon:offset(0, -y), "teleport")
			end
			world.effect(target, "fire attack")
			local tile = world.tile(target)
			local villain, innocent = tile:item(VILLAIN), tile:item(INNOCENT)
			if villain then
				local hits = bigfoots.get(player, "Shooting") + 1
				bigfoots.set(player, { Shooting = hits })
				player:message("Hit!")
				if hits >= HITS then
					bigfoots.set(player, { QuestLine = 14 })
				end
			elseif innocent then
				bigfoots.set(player, { Shooting = 0 })
				player:message("You've hit the wrong target and have to start all over!")
			end
			clear(target)
		end,
	})
end

------------------------------------------------------------ the endurance test

-- The last part of the hall takes whoever runs there some steps back, but only
-- so many times.
local TAKES_BACK, STEPS, GASPS_AT = 20, 3, 10
local BEFORE_THE_HALL = at(32760, 31811, 10)
local taken = {} -- how many times it took each character back

passages.open({
	action_id = 7818,
	to = function(player)
		return bigfoots.at(player) == 17 and at(32759, 31812, 11) or BEFORE_THE_HALL
	end,
	passed = function(player)
		if bigfoots.at(player) == 17 then
			taken[player:name()] = 0
		else
			player:message("Luckily you do not have to take the endurance at this time.")
		end
	end,
})

on.step_in({
	action_id = 7816,
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		end
		local who = player:name()
		local times = (taken[who] or 0) + 1
		if times > TAKES_BACK then
			return
		end
		taken[who] = times
		local back = step.position:offset(0, STEPS)
		local tile = world.tile(back)
		player:teleport(tile and tile:is_free() and back or step.from)
		if times == GASPS_AT then
			world.effect(player:position(), "stun")
			player:say("<gasp>")
		end
	end,
})

passages.open({
	action_id = 7817,
	to = BEFORE_THE_HALL,
	passed = function(player)
		taken[player:name()] = nil
		if bigfoots.at(player) == 17 then
			bigfoots.set(player, { QuestLine = 18 })
		end
	end,
})

--------------------------------------------------------------- the soul melody

local TONES = 7

for tone, place in ipairs({ at(32776, 31804, 10), at(32781, 31807, 10), at(32777, 31812, 10), at(32771, 31810, 10) }) do
	on.use({
		position = place,
		run = function(use)
			local player = use.player
			if bigfoots.at(player) ~= 21 then
				return
			end
			local number = math.max(1, bigfoots.get(player, "MelodyStatus"))
			if bigfoots.get(player, "MelodyTone" .. number) ~= tone then
				bigfoots.set(player, { MelodyStatus = 1 })
				return world.effect(place, "red sound")
			end
			bigfoots.set(player, { MelodyStatus = number + 1 })
			if number < TONES then
				world.effect(place, "green sound")
				return world.effect(player:position(), "yellow fireworks")
			end
			world.effect(place, "hearts")
			bigfoots.set(player, { QuestLine = 22 })
			player:message("That was the correct note! Now you know your soul melody!")
		end,
	})
end

---------------------------------------------------------------- crystal keeper

local REPAIR_CRYSTAL, REPAIRED, BREAKS_AFTER = 15703, 15800, 60
local DAMAGED = { [15712] = true, [15796] = true }

on.use({
	type = REPAIR_CRYSTAL,
	run = function(use)
		local player, crystal = use.player, use.target
		if not crystal or not crystal:is_item() then
			return
		elseif not DAMAGED[crystal:type()] then
			return player:message("This is no damaged crystal!")
		elseif not bigfoots.advance(player, "keeper") then
			return
		end
		local before, place = crystal:type(), use.at
		crystal:become(REPAIRED)
		world.effect(place, "energy area")
		player:message("You have repaired a damaged crystal!")
		-- It breaks again by itself, but always into the same kind.
		after((BREAKS_AFTER + 1) * 1000, function()
			local broken = before ~= 15796 and world.tile(place):item(15796)
			if broken then
				broken:become(before)
			end
		end)
	end,
})

---------------------------------------------------- raiders of the lost spark

local EXTRACTOR, FRESH, CHARGED, EMPTY = 15696, 16197, 16194, 16195

on.use({
	type = EXTRACTOR,
	run = function(use)
		local player, body = use.player, use.target
		if not body or not body:is_item() then
			return
		elseif body:type() == FRESH then
			player:message("This body is not ready yet.")
		elseif body:type() == CHARGED and bigfoots.advance(player, "spark") then
			body:become(EMPTY)
			world.effect(use.at, "energy hit")
			player:message("You gathered a spark.")
		end
	end,
})

----------------------------------------------------------------- exterminators

hunts.each({
	monster = "Wiggler",
	party = true,
	run = function(player)
		bigfoots.advance(player, "extermination")
	end,
})

--------------------------------------------------------------- mushroom digger

local MOLD, CHURNED, TRUFFLES, PIG = 15829, 15701, 15830, 15828
local FINDS_TRUFFLES = 3 -- one time in so many

on.step_in({
	type = MOLD,
	run = function(step)
		if step.creature:is_player() or step.creature:name():lower() ~= "mushroom sniffer" then
			return
		elseif math.random(FINDS_TRUFFLES) == 1 then
			step.item:become(TRUFFLES)
			world.effect(step.position, "groundshaker")
		else
			step.item:become(CHURNED)
			world.effect(step.position, "poff")
		end
	end,
})

on.use({
	type = PIG,
	run = function(use)
		local player, food = use.player, use.target
		if not food or not food:is_item() or food:type() ~= TRUFFLES or not bigfoots.progress(player, "digging") then
			return
		elseif not bigfoots.advance(player, "digging") then
			return player:message("The little pig is stuffed and you better return it home.")
		end
		food:become(CHURNED)
		world.effect(use.at, "groundshaker")
		player:message("The little pig happily eats the truffles.")
	end,
})

-------------------------------------------------------------------- matchmaker

local MATCHES = { -- the big red crystal for each lonely one
	[15801] = 15809, [15803] = 15810, [15804] = 15811, [15805] = 15812, [15806] = 15813, [15807] = 15814, [15808] = 15815,
}
local lonely, matches = {}, {}
for kind, match in pairs(MATCHES) do
	lonely[#lonely + 1], matches[match] = kind, true
end
table.sort(lonely)

on.use({
	type = 15802,
	run = function(use)
		use.item:become(lonely[math.random(#lonely)])
	end,
})

on.use({
	type = lonely,
	run = function(use)
		local player, crystal = use.player, use.target
		if not crystal or not crystal:is_item() or not matches[crystal:type()] or bigfoots.progress(player, "matchmaker") ~= 0 then
			return
		elseif MATCHES[use.item:type()] ~= crystal:type() then
			return player:message("This is not the crystal you're looking for!")
		elseif use.item:remove(1) then
			bigfoots.advance(player, "matchmaker")
			world.effect(use.at, "hearts")
			player:message("Congratulations! The crystals seem to have fallen in love and your mission is done!")
		end
	end,
})

-------------------------------------------------------------- the tinker's bell

on.use({
	type = 15832,
	run = function(use)
		local player, golem = use.player, use.target
		if not golem or golem:is_item() or golem:is_player() or golem:name():lower() ~= "damaged crystal golem" then
			return
		elseif not bigfoots.progress(player, "repair") then
			return
		elseif not bigfoots.advance(player, "repair") then
			return player:message("You have returned enough golems for now. Give the gnomes some time for their repairs. Report back now.")
		end
		world.effect(golem:position(), "energy hit")
		golem:vanish()
		player:message("The golem has been returned to the gnomish workshop.")
	end,
})

------------------------------------------------------------------------ spores

local PUFFBALL, RESTING_PUFFBALL = 15704, 15816 -- it grows back by itself
local SPORES = { 15705, 15706, 15707, 15708 } -- red, green, blue and yellow, as they are asked for
local KITS = { 15817, 15818, 15819, 15820, 15821 } -- empty, with one of them, and so on
local stage = {}
for number, kind in ipairs(KITS) do
	stage[kind] = number - 1
end

on.use({
	type = { PUFFBALL, RESTING_PUFFBALL },
	run = function(use)
		if use.item:type() == RESTING_PUFFBALL then
			return use.player:message("You have to wait to extract spores from this mushroom.")
		end
		local place = use.item:position()
		use.item:become(RESTING_PUFFBALL)
		world.create(SPORES[math.random(#SPORES)], 1, place)
	end,
})

local is_spore = {}
for _, kind in ipairs(SPORES) do
	is_spore[kind] = true
end

on.use({
	type = { KITS[1], KITS[2], KITS[3], KITS[4] },
	run = function(use)
		local player, spores, filled = use.player, use.target, stage[use.item:type()]
		local done = bigfoots.progress(player, "spore")
		if not done or not spores or not spores:is_item() or not is_spore[spores:type()] then
			return
		-- Only an empty kit may take the place of one that was lost.
		elseif spores:type() ~= SPORES[filled + 1] or filled > 0 and filled ~= done then
			use.item:become(KITS[1])
			bigfoots.set_progress(player, "spore", 0)
			world.effect(use.at, "poff")
			return player:message("You have gathered the wrong spores. You ruined your collection.")
		end
		use.item:become(KITS[filled + 2])
		bigfoots.set_progress(player, "spore", filled + 1)
		world.effect(use.at, "green rings")
		player:message("You have gathered the correct spores.")
	end,
})

------------------------------------------------------------------- grindstones

local WHETSTONE, SUNK = 15826, 15824
local HAS_ONE = 5 -- one time in so many

on.use({
	type = 15825, -- while it is above the lava
	run = function(use)
		local player = use.player
		-- One that crumbled may be replaced.
		if not bigfoots.progress(player, "grindstone") or player:carries(WHETSTONE) > 0 then
			return
		end
		world.effect(use.item:position(), "burning")
		use.item:become(SUNK)
		if math.random(HAS_ONE) > 1 then
			return player:message("You had no luck this time.")
		elseif player:give(WHETSTONE, 1) then
			bigfoots.set_progress(player, "grindstone", 1)
			player:message("Your skill allowed you to grab a whetstone before the stone sinks into lava.")
		else
			player:message("You found a whetstone, but cannot carry it.")
		end
	end,
})
