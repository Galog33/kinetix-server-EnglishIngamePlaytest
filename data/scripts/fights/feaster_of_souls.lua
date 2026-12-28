-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The fights of Feaster of Souls: three small ones for one player, those of The
-- Unwelcome, The Dread Maiden and The Fear Feaster, and The Pale Worm. Brain
-- Head has a file of its own. The quest is in `../quests/feaster_of_souls.lua`.
-- ASSUMED(15.40): what happens is as players tell on TibiaWiki; the numbers
-- that nobody tells, such as how often each thing comes, are ours.
local bosses, places = include("bosses"), include("quests/places")

local at = world.position
local MINUTE = 60
local LEVEL = 250

-- Runs every so many seconds for as long as this fight goes on.
local function every(room, seconds, run)
	room:later(seconds, function()
		if not room.fight.won then
			run()
			every(room, seconds, run)
		end
	end)
end

-- Fills up to `most` of a kind, one at a time and somewhere in the room.
-- With `clear_of`, never on something with one of those types.
local function one_more(room, kind, most, clear_of)
	if #room.region:monsters(kind) >= most then
		return
	end
	for _, place in ipairs(room.region:places(5)) do
		local taken = false
		for type in pairs(clear_of or {}) do
			taken = taken or places.find(type, place) ~= nil
		end
		if not taken then
			return room:bring(kind, place)
		end
	end
end

-- Hurts every player so near, and shows it on each tile.
local function burst(place, reach, effect, wound)
	for _, shown in ipairs(world.between(place:offset(-reach, -reach), place:offset(reach, reach))) do
		local tile = world.tile(shown)
		if tile and tile:is_free() then
			world.effect(shown, effect)
		end
	end
	for _, creature in ipairs(world.around(place, reach)) do
		if creature:is_player() then
			creature:wound(wound)
		end
	end
end

-- Hurts more and more those who stay where the worm or the fear is: gives a
-- function to run every so often, with the players who are there.
local function growing_fear()
	local FIRST, MOST = 125, 2000
	local suffered = {}
	return function(players)
		local still = {}
		for _, player in ipairs(players) do
			local damage = math.min((suffered[player:number()] or FIRST / 2) * 2, MOST)
			still[player:number()] = damage
			player:wound({ element = "death", from = damage, effect = "small clouds" })
		end
		suffered = still
	end
end

------------------------------------------------------------- one player alone

for _, solo in ipairs({
	{
		boss = "Irgix the Flimsy", at = at(33467, 31399, 8),
		alone = at(33491, 31398, 8), arrives = at(33467, 31405, 8),
		area = { 33460, 31393, 33474, 31408, 8 }, portal = at(33467, 31396, 8), exit = at(33493, 31400, 8),
	},
	{
		boss = "Unaz the Mean", at = at(33565, 31496, 8),
		alone = at(33566, 31475, 8), arrives = at(33576, 31494, 8),
		area = { 33558, 31487, 33582, 31499, 8 }, portal = at(33562, 31492, 8), exit = at(33563, 31477, 8),
	},
	{
		boss = "Vok the Freakish", at = at(33508, 31486, 9),
		alone = at(33509, 31450, 9), arrives = at(33508, 31494, 9),
		area = { 33501, 31483, 33515, 31496, 9 }, portal = at(33505, 31485, 9), exit = at(33509, 31451, 9),
	},
}) do
	solo.level, solo.time = LEVEL, 10 * MINUTE
	world.boss_room(solo)
end

--------------------------------------------------------------- The Unwelcome

-- It can hardly be hurt, but has one life with Brother Worm, who hides and
-- comes back in the middle of the room.
local BROTHER_AFTER, BROTHER_HIDES, MIDDLE = 20, 25, at(33705, 31539, 14)
local WORMLINGS, WORMLING_EVERY = 5, 6

world.boss_room({
	boss = "The Unwelcome", at = at(33708, 31539, 14),
	lever = at(33735, 31537, 14),
	places = world.between(at(33736, 31537, 14), at(33740, 31537, 14)),
	arrives = at(33707, 31545, 14),
	area = { 33695, 31529, 33719, 31547, 14 }, exit = at(33611, 31528, 10),
	level = LEVEL,
	began = function(room, fight)
		every(room, WORMLING_EVERY, function() one_more(room, "Wormling", WORMLINGS) end)
		room:later(BROTHER_AFTER, function()
			local brother = room:bring("Brother Worm", MIDDLE)
			if not brother then
				return
			end
			world.effect(brother:position(), "teleport")
			brother:set_health(fight.boss:health())
			bosses.share_life({ fight.boss, brother })
			every(room, BROTHER_HIDES, function()
				world.effect(brother:position(), "poff")
				brother:teleport(brother:free_place(MIDDLE, 2) or MIDDLE)
				world.effect(brother:position(), "teleport")
			end)
		end)
	end,
})

------------------------------------------------------------- The Dread Maiden

-- Nothing hurts her until the souls she stole go into the vortices of their
-- colour. Each one makes her weaker; a wrong one heals her or bursts.
local VORTICES = { [32414] = "Blue Soul Stealer", [32415] = "Green Soul Stealer", [32416] = "Red Soul Stealer" }
local EACH_SOUL, SOUL_BACK = 0.2, 8 -- of the damage, and seconds
local HEALS_HER, SOUL_BURST = 15000, { 1000, 1500 }
local stolen = {} -- how much of a blow hurts her, for now

local maiden = world.boss_room({
	boss = "The Dread Maiden", at = at(33712, 31503, 14),
	lever = at(33738, 31506, 14),
	places = world.between(at(33739, 31506, 14), at(33743, 31506, 14)),
	arrives = at(33712, 31509, 14),
	area = { 33703, 31494, 33722, 31512, 14 }, exit = at(33557, 31524, 10),
	level = LEVEL,
	began = function(room, fight)
		stolen.share = 0
		fight.boss:when("hurt", function() return stolen.share end)
		for _, kind in pairs(VORTICES) do
			one_more(room, kind, 1, VORTICES)
		end
	end,
})

for vortex, kind in pairs(VORTICES) do
	on.step_in({
		type = vortex,
		run = function(step)
			local soul, name = step.creature, step.creature:name()
			if not (maiden.fight and maiden.region:contains(step.position)) or not soul:is_monster()
				or not name:find("Soul Stealer", 1, true) then
				return
			end
			soul:vanish()
			maiden:later(SOUL_BACK, function() one_more(maiden, name, 1, VORTICES) end)
			local lady = maiden.fight.boss
			if name == kind then
				stolen.share = math.min(1, stolen.share + EACH_SOUL)
				world.effect(step.position, "holy area")
			elseif math.random(2) == 1 and lady:exists() then
				lady:heal(HEALS_HER)
				world.effect(lady:position(), "blue magic")
			else
				burst(step.position, 3, "small clouds", { element = "death", from = SOUL_BURST[1], to = SOUL_BURST[2] })
			end
		end,
	})
end

------------------------------------------------------------- The Fear Feaster

-- Every now and then the whole team faces its fear in a small room, where
-- death grows until the symbol falls.
local FEAR_AFTER, FEAR_EVERY, FEAR_HURTS = 30, 45, 2
local PILLAR, SYMBOL_AT, FACES_IT = 7059, at(33780, 31471, 14), at(33780, 31473, 14)
local BACK_AT = at(33711, 31473, 14)
local kept = world.region({ areas = { { 33705, 31463, 33719, 31477, 14 } } })
local fear_room = world.region({ areas = { { 33777, 31468, 33783, 31474, 14 } } })
local KEPT = { Horror = 3, Phobia = 4, Fear = 1 } -- in the main room, all the time

local function face_the_fear(room)
	local symbol
	local function over()
		if places.find(PILLAR, SYMBOL_AT) == nil then
			places.put(PILLAR, SYMBOL_AT)
		end
	end
	places.take(PILLAR, SYMBOL_AT)
	symbol = room:bring("Symbol of Fear", SYMBOL_AT)
	if not symbol then
		return over()
	end
	for _, player in ipairs(room.region:players()) do
		player:teleport(player:free_place(FACES_IT, 2) or FACES_IT)
		world.effect(player:position(), "teleport")
	end
	symbol:say("Face your fear!")
	local hurts = growing_fear()
	local function suffer()
		if symbol:exists() and symbol:health() > 0 then
			hurts(fear_room:players())
			room:later(FEAR_HURTS, suffer)
		end
	end
	room:later(FEAR_HURTS, suffer)
	symbol:when("death", function()
		for _, player in ipairs(fear_room:players()) do
			player:teleport(player:free_place(BACK_AT, 3) or BACK_AT)
			world.effect(player:position(), "teleport")
		end
		room:later(0, over)
		room:later(FEAR_EVERY, function()
			if not room.fight.won then
				face_the_fear(room)
			end
		end)
	end)
end

world.boss_room({
	boss = "The Fear Feaster", at = at(33711, 31469, 14),
	lever = at(33733, 31471, 14),
	places = world.between(at(33734, 31471, 14), at(33738, 31471, 14)),
	arrives = at(33711, 31474, 14),
	areas = { { 33705, 31463, 33719, 31477, 14 }, { 33777, 31468, 33783, 31474, 14 } }, exit = at(33609, 31495, 10),
	level = LEVEL,
	monsters = {
		{ "Horror", at = { at(33707, 31467, 14), at(33716, 31467, 14), at(33711, 31465, 14) } },
		{ "Phobia", at = { at(33709, 31469, 14), at(33713, 31469, 14), at(33709, 31472, 14), at(33713, 31472, 14) } },
		{ "Fear", at = at(33711, 31471, 14) },
	},
	began = function(room)
		every(room, 12, function()
			for kind, most in pairs(KEPT) do
				local place = #kept:monsters(kind) < most and kept:places(1)[1]
				if place then
					room:bring(kind, place)
				end
			end
		end)
		room:later(FEAR_AFTER, function() face_the_fear(room) end)
	end,
	ended = function()
		if places.find(PILLAR, SYMBOL_AT) == nil then
			places.put(PILLAR, SYMBOL_AT)
		end
	end,
})

--------------------------------------------------------------- The Pale Worm

-- Everyone is under a hex, which a lantern takes away. Where a Hunger Worm
-- falls there is a hole for a while, down to a spot where the worm is weak.
local WORM_ROOM = { 33795, 31497, 33818, 31515, 14 }
local BELOW = { 33795, 31497, 33818, 31515, 15 }
local HEX, FIGHT_LASTS = "greater", 25 * MINUTE
local LANTERN, BURNS_OUT = 32591, 20 -- percent. ASSUMED(15.40)
local GREED, GREED_EVERY, HUNGER_EVERY = 8, 5, 40
local HOLE, HOLE_LASTS, BELOW_HURTS = 385, 10, 2
local WEAK_AT = at(33806, 31507, 15)

local upstairs, downstairs = world.region({ areas = { WORM_ROOM } }), world.region({ areas = { BELOW } })

local function open_hole(room, place)
	if places.find(HOLE, place) == nil then
		places.put(HOLE, place)
		after(HOLE_LASTS, function() places.take(HOLE, place) end)
	end
end

local function hunger_comes(room)
	room:later(HUNGER_EVERY, function()
		local place = not room.fight.won and upstairs:places(1)[1]
		local worm = place and room:bring("Hunger Worm", place)
		if worm then
			worm:when("death", function(event)
				local fell_at = event.creature:position()
				room:later(0, function() open_hole(room, fell_at) end)
				hunger_comes(room)
			end)
		end
	end)
end

local pale_worm = world.boss_room({
	boss = "The Pale Worm", at = at(33805, 31504, 14),
	lever = at(33771, 31504, 14),
	places = {
		at(33772, 31504, 14), at(33773, 31504, 14), at(33774, 31504, 14), at(33775, 31504, 14),
		at(33773, 31503, 14), at(33774, 31503, 14), at(33775, 31503, 14), at(33773, 31505, 14),
		at(33774, 31505, 14), at(33775, 31505, 14),
	},
	arrives = at(33808, 31513, 14),
	areas = { WORM_ROOM, BELOW }, exit = at(33572, 31451, 10),
	level = LEVEL, time = FIGHT_LASTS,
	began = function(room, fight, team)
		for _, player in ipairs(team) do
			player:put_hex(HEX, FIGHT_LASTS)
		end
		local spot = room:bring("A Weak Spot", WEAK_AT)
		if spot then
			bosses.share_life({ fight.boss, spot })
		end
		every(room, GREED_EVERY, function()
			for _, floor in ipairs({ { upstairs, GREED }, { downstairs, GREED / 2 } }) do
				local place = #floor[1]:monsters("Greed Worm") < floor[2] and floor[1]:places(1)[1]
				if place then
					room:bring("Greed Worm", place)
				end
			end
		end)
		local hurts = growing_fear()
		every(room, BELOW_HURTS, function() hurts(downstairs:players()) end)
		hunger_comes(room)
	end,
})

pale_worm.region:on_leave(function(creature)
	if creature:is_player() then
		creature:cure("greater hex")
	end
end)

on.use({
	type = LANTERN,
	run = function(use)
		local player = use.player
		if not pale_worm.region:contains(player:position()) or not player:is_ill("greater hex") then
			return false
		end
		player:cure("greater hex")
		world.effect(player:position(), "holy area")
		if math.random(100) <= BURNS_OUT then
			use.item:remove(1)
		end
	end,
})

------------------------------------------------------------- worms that burst

local BURST, BURST_REACH = 750, 2
for _, kind in ipairs({ "Wormling", "Greed Worm" }) do
	on.death({
		monster = kind,
		run = function(event)
			burst(event.position, BURST_REACH, "poison hit", { element = "earth", from = BURST })
		end,
	})
end
