-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The fights of The Dream Courts: the Faceless Bane, the arena of the Dream
-- Scar, with another champion each day, and The Nightmare Beast. The quest is
-- in `../quests/dream_courts.lua`.
-- ASSUMED(15.40): what happens is as players tell on TibiaWiki; the numbers
-- that nobody tells, such as how often each thing comes, are ours.
local bosses, places, hunts = include("bosses"), include("quests/places"), include("quests/hunts")

local at = world.position
local MINUTE = 60
local COURTS = "U12_00.TheDreamCourts."

----------------------------------------------------------------- Faceless Bane

-- Nothing hurts it until all the iron floors were stepped on, and then only for
-- a minute. Twice, as it is about to fall, it begins anew.
local OPEN_FOR, NEW_LIVES, NEW_LIFE_AT = MINUTE, 2, 20
local SPECTRES = { "Burster Spectre", "Gazer Spectre", "Ripper Spectre" }
local FLOORS = 13

local function close_bane(room)
	room.fight.stepped, room.fight.steps, room.fight.open = {}, 0, false
end

local function renew_bane(room, bane)
	close_bane(room)
	bane:set_health(bane:max_health())
	world.effect(bane:position(), "blue magic")
end

local bane_room = world.boss_room({
	boss = "Faceless Bane", at = at(33617, 32561, 13),
	lever = at(33637, 32562, 13),
	places = world.between(at(33638, 32562, 13), at(33642, 32562, 13)),
	arrives = at(33617, 32567, 13),
	area = { 33607, 32553, 33627, 32570, 13 }, exit = at(33618, 32523, 15),
	level = 250, time = 10 * MINUTE,
	began = function(room, fight)
		close_bane(room)
		local lives = NEW_LIVES
		fight.boss:when("hurt", function(event)
			local bane = event.creature
			if not fight.open then
				-- Hitting it too late is worse than not hitting it at all.
				if bane:health() < bane:max_health() then
					renew_bane(room, bane)
				end
				world.effect(bane:position(), "blocked hit")
				return 0
			elseif lives > 0 and bane:health() - event.damage <= bane:max_health() * NEW_LIFE_AT / 100 then
				lives = lives - 1
				renew_bane(room, bane)
				for _, spectre in ipairs(SPECTRES) do
					room:bring(spectre, bane:position())
				end
				return 0
			end
		end)
	end,
})

on.step_in({
	action_id = 23108,
	run = function(step)
		local fight, key = bane_room.fight, step.position.x * 100000 + step.position.y
		if not step.creature:is_player() or not fight or not fight.stepped or fight.stepped[key] or fight.open then
			return
		end
		fight.stepped[key], fight.steps = true, fight.steps + 1
		world.effect(step.position, "yellow energy")
		if fight.steps < FLOORS then
			return
		end
		fight.stepped, fight.steps, fight.open = {}, 0, true
		world.effect(fight.boss:position(), "holy area")
		bane_room:later(OPEN_FOR, function() fight.open = false end)
	end,
})

hunts.advance({ monster = "Faceless Bane", quest = COURTS .. "HauntedHouse.Questline", from = 4, to = 5 })

---------------------------------------------------------- Alptramun, of dreams

-- Each dream that is killed gives way to a worse one, and all feed him.
local DREAMS = { "Unpleasant Dream", "Horrible Dream", "Nightmarish Dream", "Mind-Wrecking Dream" }
local DREAMS_AT = { at(32205, 32047, 14), at(32211, 32047, 14), at(32206, 32050, 14), at(32210, 32050, 14) }
local FEEDS_EVERY, FEEDS = 6, 400 -- times how bad the dream is

local function dream(room, kind, place)
	local one = room:bring(DREAMS[kind], place)
	if one then
		one:when("death", function(event)
			local fell_at = event.creature:position()
			room:later(1, function()
				if not room.fight.won then
					dream(room, kind % #DREAMS + 1, fell_at)
				end
			end)
		end)
	end
end

local function begin_alptramun(room, boss)
	for _, place in ipairs(DREAMS_AT) do
		dream(room, 1, place)
	end
	room:every(FEEDS_EVERY, function()
		for kind, name in ipairs(DREAMS) do
			for _, one in ipairs(room.region:monsters(name)) do
				world.effect(one:position(), "red magic")
				boss:heal(FEEDS * kind)
			end
		end
	end)
end

------------------------------------------------- Izcandar, of summer and winter

-- West of the brook it is summer, and winter to the east of it.
local NEUTRAL, SUMMER, WINTER = "Izcandar the Banished", "Izcandar Champion of Summer", "Izcandar Champion of Winter"
local BROOK = 32208
local HEAT, COLD = "The Heat of Summer", "The Cold of Winter"
local HELPERS = {
	[HEAT] = { at(32204, 32053, 14), at(32201, 32047, 14), at(32204, 32043, 14) },
	[COLD] = { at(32211, 32042, 14), at(32214, 32048, 14), at(32210, 32053, 14) },
}
local LOOKS_EVERY, HELPERS_EVERY = 2, 15

local function begin_izcandar(room, boss)
	local form, neutral_for, changes_after = NEUTRAL, 0, math.random(10, 20)
	room:every(LOOKS_EVERY, function()
		if not bosses.lives(boss) then
			return
		end
		local column = boss:position().x
		local side = column < BROOK and SUMMER or column > BROOK and WINTER or nil
		if form ~= NEUTRAL and side ~= form then
			form, neutral_for, changes_after = NEUTRAL, 0, math.random(10, 20)
		elseif form == NEUTRAL then
			neutral_for = neutral_for + LOOKS_EVERY
			if neutral_for < changes_after or not side then
				return
			end
			form = side
		else
			return
		end
		boss:become(form, true)
		world.effect(boss:position(), form == SUMMER and "fire area" or form == WINTER and "ice area" or "poff")
	end)
	room:every(HELPERS_EVERY, function()
		for name, spots in pairs(HELPERS) do
			for _ = #room.region:monsters(name) + 1, #spots do
				room:bring(name, spots[math.random(#spots)])
			end
		end
	end)
end

------------------------------------------------------------ Malofur Mangrinder

local BLADES = {
	at(32200, 32046, 14), at(32200, 32050, 14), at(32202, 32049, 14), at(32202, 32051, 14),
	at(32205, 32043, 14), at(32205, 32048, 14), at(32205, 32055, 14),
	at(32206, 32051, 14), at(32206, 32040, 14), at(32207, 32043, 14), at(32207, 32048, 14),
	at(32208, 32051, 14), at(32209, 32048, 14), at(32209, 32055, 14), at(32210, 32051, 14),
	at(32211, 32042, 14), at(32211, 32044, 14), at(32211, 32046, 14), at(32214, 32043, 14),
	at(32214, 32049, 14), at(32213, 32052, 14),
}
local BOOM_EVERY, BOOMS, BOOM_STEP, SLOW = 35, 5, 2, 40

local function begin_malofur(room, boss)
	for _, place in ipairs(BLADES) do
		room:bring("Whirling Blades", place)
	end
	room:every(BOOM_EVERY, function()
		if not bosses.lives(boss) then
			return
		end
		local speed = boss:speed()
		boss:set_speed(SLOW)
		boss:say("I'M MASHING YE TO DUST BOOM!")
		for step = 1, BOOMS do
			room:later(step * BOOM_STEP, function()
				if not bosses.lives(boss) then
					return
				end
				-- Each one goes farther and hits harder than the one before.
				local tiles = bosses.circle(boss:position(), step)
				bosses.strike(tiles, step == BOOMS and "green rings" or "groundshaker", {
					element = "physical", from = 800 * step, to = 1000 * step,
				})
				if step == BOOMS then
					boss:set_speed(speed)
				end
			end)
		end
	end)
end

---------------------------------------------------------- Maxxenius, of energy

local GENERATORS = { at(32205, 32048, 14), at(32210, 32045, 14), at(32210, 32051, 14) }
-- The floor that glows around the arena, as his map has it.
local LIVE_FLOOR = 31730
local PULSES_EVERY, CHARGES_EVERY, CHARGED_FOR = 3, 25, 10

-- Gives energy to whoever is there: it hurts players and heals him.
local function shock(place, boss, wound, heals)
	world.effect(place, "energy hit")
	for _, creature in ipairs(world.tile(place):creatures()) do
		if creature:is_player() then
			creature:wound(wound)
		elseif creature == boss then
			boss:heal(math.random(heals, heals * 3))
		end
	end
end

local function begin_maxxenius(room, boss)
	local live = {}
	for _, place in ipairs(room.region:tiles()) do
		local tile = world.tile(place)
		if tile and tile:is_free() and tile:item(LIVE_FLOOR) then
			live[#live + 1] = place
		end
	end
	for _, place in ipairs(GENERATORS) do
		room:bring("Generator", place)
		for _, near in ipairs(world.between(place:offset(-1, -1), place:offset(1, 1))) do
			if near ~= place then
				live[#live + 1] = near
			end
		end
	end
	room:every(PULSES_EVERY, function()
		for _, place in ipairs(live) do
			shock(place, boss, { element = "energy", from = 200, to = 600 }, 1111)
		end
	end)
	room:every(CHARGES_EVERY, function()
		local player = bosses.lives(boss) and boss:foe()
		if not player or not player:is_player() then
			return
		end
		player:disguise("Energy Elemental", CHARGED_FOR)
		room:later(CHARGED_FOR, function()
			if not player:exists() or not room.region:contains(player:position()) then
				return
			end
			local middle = player:position()
			for _, place in ipairs(world.between(middle:offset(-2, -2), middle:offset(2, 2))) do
				local tile = world.tile(place)
				if tile and tile:is_free() then
					shock(place, boss, { element = "energy", from = 1000, to = 1500 }, 3000)
				end
			end
		end)
	end)
end

------------------------------------------------------------ Plagueroot, of earth

local ATTENDANT, ABOMINATION = "Plant Attendant", "Plant Abomination"
local ATTENDANTS_AT = { at(32204, 32047, 14), at(32212, 32043, 14), at(32212, 32050, 14) }
local CORRUPTED = 28951
local MOVES_EVERY, BLOWS_UP_AFTER = 25, 30
local arena

local function attend(room, place)
	local one = room:bring(ATTENDANT, place)
	if one then
		-- Attendant or abomination, it grows again as an attendant.
		one:when("death", function()
			room:later(1, function()
				if not room.fight.won then
					attend(room, ATTENDANTS_AT[math.random(#ATTENDANTS_AT)])
				end
			end)
		end)
	end
end

on.step_in({
	type = CORRUPTED,
	run = function(step)
		local creature, fight = step.creature, arena.fight
		if not fight or not creature:is_monster() then
			return
		elseif creature == fight.boss then
			creature:heal(math.random(7000, 10000))
			world.effect(step.position, "blue magic")
		elseif creature:name() == ATTENDANT then
			creature:become(ABOMINATION)
			creature:say("The vile energy changes the attendant horribly!")
			arena:later(BLOWS_UP_AFTER, function()
				if bosses.lives(creature) and creature:name() == ABOMINATION then
					local middle = creature:position()
					bosses.strike(world.between(middle:offset(-3, -3), middle:offset(3, 3)), "small plants", {
						element = "earth", from = 1000, to = 1500,
					})
					if bosses.lives(fight.boss) and fight.boss:position():distance(middle) <= 3 then
						fight.boss:heal(5000)
					end
					creature:become(ATTENDANT)
				end
			end)
		end
	end,
})

local function begin_plagueroot(room, boss)
	for _, place in ipairs(ATTENDANTS_AT) do
		attend(room, place)
	end
	room:every(MOVES_EVERY, function()
		local to = bosses.lives(boss) and room.region:places(1)[1]
		if not to then
			return
		end
		world.effect(boss:position(), "small plants")
		boss:teleport(to)
		room:later(1, function()
			if not bosses.lives(boss) then
				return
			end
			local middle, tiles = boss:position(), {}
			for step = 1, 8 do
				for side = -1, 1 do
					tiles[#tiles + 1], tiles[#tiles + 2] = middle:offset(step, side), middle:offset(-step, side)
					if side ~= 0 then
						tiles[#tiles + 1], tiles[#tiles + 2] = middle:offset(side, step), middle:offset(side, -step)
					else
						tiles[#tiles + 1], tiles[#tiles + 2] = middle:offset(0, step), middle:offset(0, -step)
					end
				end
			end
			local once, seen = {}, {}
			for _, place in ipairs(tiles) do
				local key = place.x * 100000 + place.y
				if not seen[key] then
					seen[key], once[#once + 1] = true, place
				end
			end
			bosses.strike(once, "green rings", { element = "earth", from = 2000, to = 3000 })
		end)
	end)
end

--------------------------------------------------------------- the Dream Scar

-- One after the other, a day each. The arena has a map for each of them.
local CHAMPIONS = { "Plagueroot", "Malofur Mangrinder", "Maxxenius", "Alptramun", NEUTRAL }
local BEGINS = {
	Plagueroot = begin_plagueroot, ["Malofur Mangrinder"] = begin_malofur, Maxxenius = begin_maxxenius,
	Alptramun = begin_alptramun, [NEUTRAL] = begin_izcandar,
}
local MAPS = "world/quest/the_dream_courts/"
local DAY = 24 * 60 * 60

-- Days since some day long ago, which begin with the save of the server.
local function day()
	local now = date("*t")
	local since_midnight = now.hour * 3600 + now.min * 60 + now.sec
	local hour, minute = tostring(setting("globalServerSaveTime")):match("^(%d+):(%d+)")
	local days = math.floor((time() - since_midnight) / DAY + 0.5)
	return since_midnight < tonumber(hour or 0) * 3600 + tonumber(minute or 0) * 60 and days - 1 or days
end

local champion = CHAMPIONS[1] -- until the server is up

local function call_champion()
	champion = CHAMPIONS[day() % #CHAMPIONS + 1]
	world.lay_map(MAPS .. champion:lower():gsub(" ", "_") .. ".otbm")
end

arena = world.boss_room({
	boss = function() return champion end, at = at(32208, 32048, 14),
	lever = at(32208, 32020, 13),
	places = world.between(at(32208, 32021, 13), at(32208, 32025, 13)),
	arrives = at(32207, 32041, 14),
	area = { 32199, 32039, 32216, 32055, 14 }, exit = at(32210, 32035, 13),
	level = 250, time = 20 * MINUTE,
	began = function(room, fight)
		BEGINS[room:name()](room, fight.boss)
	end,
	fell = function(_, players)
		for _, player in ipairs(players) do
			local quest = COURTS .. "DreamScar.BossCount"
			player:set_quest(quest, math.min(5, player:quest(quest) + 1))
			player:end_disguise()
		end
	end,
})

on.startup(call_champion)

-- If the server goes on after the save, nobody loses the fight they are in.
local function change_champion()
	if arena.fight then
		after(MINUTE * 1000, change_champion)
	else
		call_champion()
	end
end

on.daily("globalServerSaveTime", function()
	after(1000, change_champion)
end)

----------------------------------------------------------- The Nightmare Beast

-- One of the team is cursed: whoever takes the dream catcher to them gets the
-- curse, and nobody can do it twice in a row.
local POLE, BARE_POLE, CATCHER, TOTEM = 29274, 29275, 29276, 2300
local POLE_AT, CATCHER_AT = at(32203, 32045, 15), at(32203, 32046, 15)
local POLE_RESTS, CURE_RESTS, NEXT_CURSE = 10, 60, 10
local STAGES = { { "Spectre", 15 }, { "Phantasm", 10 } }
local TENDRILS_AT = { at(32203, 32042, 15), at(32214, 32041, 15), at(32202, 32050, 15), at(32214, 32050, 15) }
local TENDRIL_BACK = 10

on.startup(function()
	places.change(TOTEM, POLE, POLE_AT)
end)

local beast_room
local curse_someone

local function put_curse(room, player, stage)
	local curse = { player = player }
	room.fight.curse = curse
	player:end_disguise()
	player:disguise(STAGES[stage][1], STAGES[stage][2])
	world.effect(player:position(), "sleep")
	room:later(STAGES[stage][2], function()
		if room.fight.curse ~= curse or room.fight.won then
			return
		elseif STAGES[stage + 1] and player:exists() and room.region:contains(player:position()) then
			return put_curse(room, player, stage + 1)
		elseif player:exists() and room.region:contains(player:position()) then
			player:end_disguise()
			player:teleport(room.exit)
			world.effect(room.exit, "teleport")
		end
		room.fight.curse = nil
		room:later(NEXT_CURSE, function() curse_someone(room) end)
	end)
end

function curse_someone(room)
	local players = room.region:players()
	if #players > 0 and not room.fight.won then
		put_curse(room, players[math.random(#players)], 1)
	end
end

local function grow_tendril(room, place)
	local tendril = room:bring("Nightmare Tendril", place)
	if tendril then
		tendril:when("death", function()
			room:later(TENDRIL_BACK, function()
				if not room.fight.won then
					grow_tendril(room, place)
				end
			end)
		end)
	end
end

beast_room = world.boss_room({
	boss = "The Nightmare Beast", at = at(32208, 32046, 15),
	lever = at(32212, 32069, 15),
	places = world.between(at(32210, 32070, 15), at(32214, 32071, 15)),
	arrives = at(32208, 32052, 15),
	area = { 32195, 32035, 32220, 32055, 15 }, exit = at(32211, 32084, 15),
	level = 250,
	began = function(room, fight)
		fight.cures = {}
		for _, place in ipairs(TENDRILS_AT) do
			grow_tendril(room, place)
		end
		room:later(NEXT_CURSE, function() curse_someone(room) end)
	end,
	fell = function(_, players)
		local quest = COURTS .. "WardStones.Questline"
		for _, player in ipairs(players) do
			player:end_disguise()
			if player:quest(quest) == 2 then
				player:set_quest(quest, 3)
			end
		end
	end,
	ended = function(room)
		for _, player in ipairs(room.region:players()) do
			player:end_disguise()
		end
	end,
})

on.use({
	type = POLE,
	run = function(use)
		if not beast_room.fight or not places.change(POLE, BARE_POLE, POLE_AT) then
			return false
		end
		use.player:message("You can rip off a dream catcher!")
		places.put(CATCHER, CATCHER_AT)
		world.effect(CATCHER_AT, "blocked hit")
		after(POLE_RESTS * 1000, function() places.change(BARE_POLE, POLE, POLE_AT) end)
	end,
})

on.use({
	type = CATCHER,
	run = function(use)
		local player, target, fight = use.player, use.target, beast_room.fight
		local curse = fight and fight.curse
		if not curse or not target or target ~= curse.player or not beast_room.region:contains(player:position()) then
			return false
		elseif target == player then
			player:refuse("You cannot take the curse off yourself.")
			return
		elseif fight.cures[player:name()] then
			player:refuse("You are still exhausted from the last curse.")
			return
		elseif not use.item:remove(1) then
			return false
		end
		target:end_disguise()
		target:message("You have a feeling of dread.")
		player:message("You take the dreamcurse on yourself!")
		fight.cures[player:name()] = true
		beast_room:later(CURE_RESTS, function() fight.cures[player:name()] = nil end)
		put_curse(beast_room, player, 1)
	end,
})
