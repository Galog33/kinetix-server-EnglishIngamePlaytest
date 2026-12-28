-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The lich knights of Grave Danger. King Zelos and Scarlett Etzel have files of
-- their own, and the way to them all is in `scripts/quests/grave_danger.lua`.
-- ASSUMED(15.40): the marks, times and numbers of every fight, as players tell
-- them or as Canary has them.
local bosses = include("bosses")
local places = include("quests/places")
local at = world.position

-- How many percent of its health a monster has.
local function percent(monster)
	return monster:health() * 100 / monster:max_health()
end

---------------------------------------------------------- Nictros and Baeloc

-- Nictros fights first, then Baeloc, and then both. The one who is worse off
-- heals until they are about the same again, so they have to fall together.
local BROTHERS_AT = 60 -- percent of health where the other one takes over
local APART, SHARED_LIFE, SHARED_EVERY = 5, 18000, 5

local function help_each_other(room, one, other)
	local function weaker()
		local gap = percent(one) - percent(other)
		if math.abs(gap) > APART then
			return gap < 0 and one or other
		end
	end
	-- The first of them that falls does not, unless the other one is as weak.
	for brother, its in pairs({ [one] = other, [other] = one }) do
		brother:when("dying", function()
			if its:exists() and percent(its) > APART then
				brother:set_health(SHARED_LIFE)
				world.effect(brother:position(), "red magic")
				return false
			end
		end)
	end
	local function share()
		room:later(SHARED_EVERY, function()
			if one:exists() and other:exists() and one:health() > 0 and other:health() > 0 then
				local brother = weaker()
				if brother then
					brother:recover(SHARED_LIFE)
					world.effect(brother:position(), "red magic")
				end
				share()
			end
		end)
	end
	share()
end

world.boss_room({
	boss = "Sir Nictros", at = at(33427, 31428, 13),
	ends_with = "Sir Baeloc",
	lever = at(33423, 31413, 13),
	places = world.between(at(33424, 31413, 13), at(33428, 31413, 13)),
	arrives = at(33423, 31448, 13),
	area = { 33414, 31426, 33433, 31449, 13 }, exit = at(33290, 32474, 9),
	level = 250,
	began = function(room, fight)
		local nictros, baeloc = fight.boss, room:bring("Sir Baeloc", at(33424, 31428, 13))
		if not baeloc then
			return
		end
		nictros:hold(true)
		baeloc:hold(true)
		room:later(4, function()
			baeloc:say("Ah look my Brother! Challengers! After all this time finally a chance to prove our skills!")
		end)
		room:later(10, function()
			nictros:say("Indeed! It has been a while! As the elder one I request the right of the first battle!")
		end)
		room:later(16, function()
			baeloc:say("Oh, man! You always get the fun!")
			nictros:teleport(at(33426, 31437, 13))
			nictros:hold(false)
		end)
		nictros:when("hurt", bosses.marks({ BROTHERS_AT }, function()
			nictros:say("I'll step back now. Let's see how you handle my brother!")
			nictros:teleport(at(33427, 31428, 13))
			nictros:hold(true)
			baeloc:teleport(at(33426, 31435, 13))
			baeloc:hold(false)
			baeloc:say("My turn! Let me show you my skills!")
		end))
		baeloc:when("hurt", bosses.marks({ BROTHERS_AT }, function()
			baeloc:say("Join me in battle, my brother. Let's share the fun!")
			nictros:teleport(at(33424, 31435, 13))
			nictros:hold(false)
			nictros:say("Now we fight together, brother!")
			help_each_other(room, nictros, baeloc)
		end))
	end,
})

------------------------------------------------------------ Count Vlarkorth

-- Twice he hides behind the darkness of everyone in the room. What is left of
-- each, used on him by one of its vocation, breaks it.
local HIDES_AT, HIDES_FOR = { 70, 35 }, 180
local DARKNESS = {
	{ "Dark Sorcerer", 31206 }, { "Dark Druid", 31205 }, { "Dark Paladin", 31204 }, { "Dark Knight", 31203 },
	{ "Dark Merudri", 50311 },
}
local shields, hidden = 0, 0 -- how many are left, and how often he hid

local function kind_of(player)
	local vocation = player:vocation()
	return vocation > 8 and 5 or (vocation - 1) % 4 + 1
end

local function open_up(count)
	shields = 0
	count:set_immune(false)
end

local function face_darkness(room, count)
	hidden = hidden + 1
	for _, player in ipairs(room.region:players()) do
		local dark = DARKNESS[kind_of(player)]
		local place = dark and count:free_place(count:position(), 3)
		if place and room:bring(dark[1], place) then
			shields = shields + 1
		end
	end
	if shields == 0 then
		return
	end
	count:say("Face your own darkness!")
	count:set_immune(true)
	-- Even if what is left of one is gone, or who could use it.
	local time = hidden
	room:later(HIDES_FOR, function()
		if shields > 0 and time == hidden and count:exists() then
			open_up(count)
		end
	end)
end

world.boss_room({
	boss = "Count Vlarkorth", at = at(33456, 31434, 13),
	monsters = { { "Soulless Minion", at = {
		at(33452, 31433, 13), at(33460, 31433, 13), at(33452, 31440, 13), at(33460, 31440, 13), at(33456, 31430, 13),
	} } },
	lever = at(33454, 31413, 13),
	places = world.between(at(33455, 31413, 13), at(33459, 31413, 13)),
	arrives = at(33454, 31445, 13),
	area = { 33448, 31428, 33464, 31446, 13 }, exit = at(33195, 31690, 8),
	level = 250,
	began = function(room, fight)
		shields, hidden = 0, 0
		fight.boss:when("hurt", bosses.marks(HIDES_AT, function(count) face_darkness(room, count) end))
	end,
})

for vocation, dark in ipairs(DARKNESS) do
	on.use({
		type = dark[2],
		run = function(use)
			local count = use.target
			if not count or count:is_item() or count:is_player() or count:name() ~= "Count Vlarkorth" then
				return false
			elseif shields == 0 or kind_of(use.player) ~= vocation or not use.item:remove(1) then
				return false
			end
			shields = shields - 1
			count:say("The magic shield of protection is weakened!")
			world.effect(count:position(), "holy area")
			if shields == 0 then
				open_up(count)
			end
		end,
	})
end

------------------------------------------------------------------ Duke Krule

-- Everyone burns or drips. Those who differ hurt each other when they are near.
local LOOKS = { { "fire elemental", "burning", "fire" }, { "water elemental", "water splash", "ice" } }
local LOOKS_FROM, LOOKS_CHANGE, TURN = 10, 12, 2
local REACH, CLASH_DOES = 2, { 1900, 2100 }

local function clash(room, looks)
	local players = room.region:players()
	for _, player in ipairs(players) do
		local look, place = looks[player:number()], player:position()
		if look then
			local near = false
			for _, other in ipairs(players) do
				local its = looks[other:number()]
				near = near or its ~= nil and its ~= look and place:distance(other:position()) <= REACH
			end
			for _, corner in ipairs(world.between(place:offset(-1, -1), place:offset(1, 1))) do
				world.effect(corner, look[2])
			end
			if near then
				local other = look == LOOKS[1] and LOOKS[2] or LOOKS[1]
				player:wound({ element = other[3], from = CLASH_DOES[1], to = CLASH_DOES[2], effect = other[2] })
			end
		end
	end
end

-- `turns` counts down to the next change.
local function burn_and_drip(room, looks, turns)
	if turns == 0 then
		looks, turns = {}, LOOKS_CHANGE / TURN
		for _, player in ipairs(room.region:players()) do
			local look = LOOKS[math.random(#LOOKS)]
			looks[player:number()] = look
			player:disguise(look[1], LOOKS_CHANGE + 1)
		end
	else
		clash(room, looks)
	end
	room:later(TURN, function()
		if not room.fight.won then
			burn_and_drip(room, looks, turns - 1)
		end
	end)
end

local krule = world.boss_room({
	boss = "Duke Krule", at = at(33456, 31473, 13),
	lever = at(33454, 31493, 13),
	places = world.between(at(33455, 31493, 13), at(33459, 31493, 13)),
	arrives = at(33455, 31464, 13),
	area = { 33447, 31464, 33464, 31481, 13 }, exit = at(32347, 32167, 12),
	level = 250,
	began = function(room)
		room:later(LOOKS_FROM, function() burn_and_drip(room, {}, 0) end)
	end,
	fell = function(_, players)
		for _, player in ipairs(players) do
			player:end_disguise()
		end
	end,
})

krule.region:on_leave(function(creature)
	if creature:is_player() then
		creature:end_disguise()
	end
end)

------------------------------------------------------------------- Earl Osam

-- He channels from the center, where nothing hurts him, while four spheres go
-- to him: those that get there heal him.
local CHANNELS_AT = { 70, 35 }
local CENTER = at(33488, 31438, 13)
local SPHERES = { at(33480, 31438, 13), at(33488, 31430, 13), at(33496, 31438, 13), at(33488, 31446, 13) }
local SPHERE_MOVES, SPHERE_HEALS = 4, 80000
local MOST_SOULS, SOUL_CHANCE = 10, 5

-- One step closer, past whoever stands in the way.
local function closer(place)
	local across, down = CENTER.x - place.x, CENTER.y - place.y
	repeat
		across = across - (across > 0 and 1 or across < 0 and -1 or 0)
		down = down - (down > 0 and 1 or down < 0 and -1 or 0)
		place = CENTER:offset(-across, -down)
		local tile = world.tile(place)
	until place == CENTER or tile and tile:is_free()
	return place
end

local function channel(room, earl)
	local spheres = {}
	local tile = world.tile(CENTER)
	for _, creature in ipairs(tile and tile:creatures() or {}) do
		if creature:number() ~= earl:number() then
			creature:teleport(creature:free_place(CENTER:offset(0, 2), 3) or CENTER:offset(0, 2))
		end
	end
	earl:teleport(CENTER)
	earl:become("Channeling Earl Osam", true)
	earl:set_immune(true)
	for _, place in ipairs(SPHERES) do
		spheres[#spheres + 1] = room:bring("Magical Sphere", place)
	end
	local function stop()
		for _, side in ipairs({ { 0, -1 }, { 1, 0 }, { 0, 1 }, { -1, 0 } }) do
			local beside = world.tile(CENTER:offset(side[1], side[2]))
			for _, creature in ipairs(beside and beside:creatures() or {}) do
				local place = creature:is_player() and creature:free_place(CENTER:offset(side[1] * 5, side[2] * 5), 3)
				if place then
					creature:teleport(place)
					world.effect(place, "teleport")
				end
			end
		end
		earl:set_immune(false)
		earl:become("Earl Osam", true)
	end
	local function go()
		room:later(SPHERE_MOVES, function()
			local left = false
			for _, sphere in ipairs(spheres) do
				if sphere:exists() and sphere:health() > 0 then
					local place = closer(sphere:position())
					if place == CENTER then
						sphere:vanish()
						earl:recover(SPHERE_HEALS)
						world.effect(CENTER, "blue magic")
					else
						sphere:teleport(place)
						left = true
					end
				end
			end
			if left then
				go()
			else
				stop()
			end
		end)
	end
	go()
end

world.boss_room({
	boss = "Earl Osam", at = at(33488, 31441, 13),
	lever = at(33515, 31444, 13),
	places = world.between(at(33516, 31444, 13), at(33520, 31444, 13)),
	arrives = at(33488, 31430, 13),
	area = { 33479, 31429, 33497, 31446, 13 }, exit = at(33261, 31986, 8),
	level = 250,
	began = function(room, fight)
		local marks = bosses.marks(CHANNELS_AT, function(earl) channel(room, earl) end)
		fight.boss:when("hurt", function(event)
			if math.random(100) <= SOUL_CHANCE and #room.region:monsters("Frozen Soul") < MOST_SOULS then
				local place = CENTER:offset(math.random(-7, 7), math.random(-6, 6))
				local tile = world.tile(place)
				if tile and tile:is_free() then
					room:bring("Frozen Soul", place)
				end
			end
			return marks(event)
		end)
	end,
})

----------------------------------------------------------------- Lord Azaram

-- He becomes his soul until it got stronger three times: by the healing of
-- players while it can be healed, or as it goes over what is left of a tainted
-- splinter.
local SOUL_AT = { 75, 50, 25 }
local TIMES, STEP = 3, 15 -- how often, and how many percent each time takes
local CLEANSED = 31160
local SPLINTERS = { at(33422, 31470, 13), at(33427, 31470, 13), at(33422, 31476, 13), at(33427, 31476, 13) }
local MOST_SINS, SIN_CHANCE = 10, 10
local azaram

local function clean_up(region)
	for _, splinter in ipairs(region:monsters("Tainted Soul Splinter")) do
		splinter:vanish()
	end
	for _, place in ipairs(region:tiles()) do
		while places.take(CLEANSED, place) do end
	end
end

-- `soul.health` is what the soul had the last time.
local function become_soul(room, lord, soul)
	local back = bosses.turn(lord, "Azaram's Soul")
	lord:set_health(soul.health)
	lord:teleport(at(33424, 31473, 13))
	for _, place in ipairs(SPLINTERS) do
		room:bring("Tainted Soul Splinter", place)
	end
	local cured, times, step = 0, 0, math.floor(lord:max_health() * STEP / 100)
	-- Once more. The splinter it goes over heals it too.
	function soul.strengthen(heals)
		times = times + 1
		lord:say("The broken Soul absorbs the power of the soul splinter and gains strength!")
		world.effect(lord:position(), "holy area")
		if heals then
			lord:recover(math.min(step, lord:max_health() - lord:health()))
		end
		if times == TIMES then
			soul.health, soul.strengthen = lord:health(), nil
			clean_up(room.region)
			-- Not in the middle of a blow or a step.
			room:later(0, back)
		end
	end
	lord:when("healed", function(event)
		if soul.strengthen and event.by and event.by:is_player() then
			cured = cured + math.min(event.amount, lord:max_health() - lord:health())
			if cured >= step then
				cured = cured - step
				soul.strengthen(false)
			end
		end
	end)
end

azaram = world.boss_room({
	boss = "Lord Azaram", at = at(33424, 31473, 13),
	lever = at(33421, 31493, 13),
	places = world.between(at(33422, 31493, 13), at(33426, 31493, 13)),
	arrives = at(33423, 31465, 13),
	area = { 33416, 31463, 33432, 31481, 13 }, exit = at(32192, 31819, 8),
	level = 250,
	began = function(room, fight)
		local soul = { health = 1 }
		fight.soul = soul
		clean_up(room.region)
		local marks = bosses.marks(SOUL_AT, function(lord) become_soul(room, lord, soul) end)
		fight.boss:when("hurt", function(event)
			if soul.strengthen then
				return 0
			elseif math.random(100) <= SIN_CHANCE and #room.region:monsters("Condensed Sin") < MOST_SINS then
				local place = event.creature:free_place(event.creature:position(), 5)
				if place then
					room:bring("Condensed Sin", place)
				end
			end
			return marks(event)
		end)
	end,
})

on.step_in({
	type = CLEANSED,
	run = function(step)
		local fight = azaram.fight
		local soul = fight and fight.soul
		if soul and soul.strengthen and step.creature:number() == fight.number and step.item:remove() then
			soul.strengthen(true)
		end
	end,
})
