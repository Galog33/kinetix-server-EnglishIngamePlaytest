-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The six fights of the Soul War: the five shards of Goshnar and then his
-- Megalomania. Each grows stronger for as long as the team leaves something
-- undone. How to get to them is in `quests/soul_war.lua`.
--
-- ASSUMED(15.40): what happens and when is told by the guides of the official
-- game; how much stronger a shard gets each time, how soon its servants come
-- back and the damage they do not tell were chosen by us.
local bosses = include("bosses")
local goshnar = include("quests/goshnar")
local at = world.position

local EXIT, LEVEL = at(33621, 31427, 10), 250
local HARVESTER = "Dreadful Harvester"

------------------------------------------------------- what they have in common

-- How much stronger a shard has grown, in percent: it takes that much less
-- damage and deals that much more.
local STRENGTH_SLOT, STRONGEST = 9150, 80

local function strength_of(boss, on_hurt)
	local strength = { percent = 0 }
	function strength.add(percent)
		strength.percent = math.max(0, math.min(STRONGEST, strength.percent + percent))
		if bosses.lives(boss) then
			boss:strengthen({ slot = STRENGTH_SLOT, times = { dealt = 1 + strength.percent / 100 } })
		end
	end
	boss:when("hurt", function(event)
		local times = on_hurt and on_hurt(event) or 1
		return times * (1 - strength.percent / 100)
	end)
	return strength
end

local function owner(creature)
	return creature and (creature:master() or creature)
end

-- Brings one of these to each of the places, and another in its stead some
-- seconds after it dies. fallen(monster) runs as one does, born(monster) as
-- one comes.
local function keeps(room, name, places, given)
	given = given or {}
	local function come(place)
		if given.warns then
			for second = 1, given.warns do
				room:later(second, function() world.effect(place, "teleport") end)
			end
			return room:later(given.warns + 1, function() room.comes[name](place) end)
		end
		room.comes[name](place)
	end
	room.comes = room.comes or {}
	room.comes[name] = function(place)
		local monster = room:bring(name, place)
		if not monster then
			return
		end
		monster:when("death", function(event)
			if given.fallen then
				given.fallen(event.creature)
			end
			if room.fight then
				room:later(given.again or 20, function() come(place) end)
			end
		end)
		if given.born then
			given.born(monster, place)
		end
	end
	for _, place in ipairs(places) do
		room:later(given.first or 0, function() room.comes[name](place) end)
	end
end

local function harvesters(room, places)
	keeps(room, HARVESTER, places, { first = 5, again = 30 })
end

-- Tiles that turn white: whoever does not stand on one as the time is over is
-- hurt. They are back to what they were afterwards, whatever becomes of the
-- fight.
local WHITE, GROUPS, IN_A_GROUP = 409, 4, 3

local function white_tiles(room, middle, seconds, wound)
	local free, grounds = {}, {}
	for _, place in ipairs(bosses.square(middle, 7)) do
		local tile = world.tile(place)
		if tile and tile:is_free() and room.region:contains(place) then
			free[#free + 1] = place
		end
	end
	local function whiten(place)
		local ground = world.tile(place):items()[1]
		if ground and ground:type() ~= WHITE then
			grounds[#grounds + 1] = { ground, ground:type() }
			ground:become(WHITE)
		end
	end
	for _ = 1, GROUPS do
		local place = free[math.random(#free)]
		for _ = 1, IN_A_GROUP do
			whiten(place)
			local beside = {}
			for _, other in ipairs(bosses.ring(place, 1)) do
				local tile = world.tile(other)
				if tile and tile:is_free() and tile:types()[1] ~= WHITE and room.region:contains(other) then
					beside[#beside + 1] = other
				end
			end
			place = #beside > 0 and beside[math.random(#beside)] or place
		end
	end
	room:later(seconds, function()
		local others = {}
		for _, place in ipairs(free) do
			if world.tile(place):types()[1] ~= WHITE then
				others[#others + 1] = place
			end
		end
		bosses.strike(others, "red smoke")
		for _, player in ipairs(room.region:players()) do
			if world.tile(player:position()):types()[1] ~= WHITE then
				player:wound(wound)
			end
		end
	end)
	after(seconds * 1000 + 500, function()
		for _, row in ipairs(grounds) do
			if row[1]:exists() then
				row[1]:become(row[2])
			end
		end
	end)
end

-- One of the team burns for some seconds, and then so does everyone near.
local BURNS_EVERY, BURNS_FOR, BURNS_AROUND = 30, 6, 6
local BURNS = { element = "fire", from = 2300, to = 3500, effect = "fire area" }

local function burning_players(room)
	room:every(BURNS_EVERY, function()
		local players = room.region:players()
		local player = players[math.random(math.max(1, #players))]
		if not player then
			return
		end
		player:disguise("Massive Fire Elemental", BURNS_FOR)
		room:later(BURNS_FOR, function()
			if player:exists() and room.region:contains(player:position()) then
				bosses.strike(bosses.circle(player:position(), BURNS_AROUND), "fire area", BURNS)
			end
		end)
	end)
end

-- Everyone hurts whoever stands beside, but not itself.
local function painful_energies(room, seconds, wound, text)
	room:every(seconds, function()
		local players = room.region:players()
		for _, player in ipairs(players) do
			local here = player:position()
			for _, place in ipairs(bosses.square(here, 1)) do
				world.effect(place, "purple energy")
			end
			if text then
				player:message(text)
			end
			for _, other in ipairs(players) do
				if other ~= player and other:exists() and here:distance(other:position()) <= 1 then
					other:wound(wound)
				end
			end
		end
	end)
end

-- The dread of each player, counted beside its name. At the most of it each
-- further step hurts.
local DREAD, DREAD_PICTURE = "soul_war.dread", "exclamation mark"

local function dread(room, given)
	local levels = {} -- by name of the player
	local function set(player, level)
		levels[player:name()] = level
		player:set_icon(DREAD, level > 0 and DREAD_PICTURE or nil, level)
	end
	room:every(given.every, function()
		for _, player in ipairs(room.region:players()) do
			local level = math.min(given.most, (levels[player:name()] or 0) + 1)
			set(player, level)
			if given.tells[level] and (level < given.most or not given.told_once) then
				player:message(given.tells[level])
			end
			if level == given.most then
				player:wound(given.wound)
			end
		end
	end)
	room.dread = {
		of = function(player) return levels[player:name()] or 0 end,
		set = set,
	}
end

local function forget_dread(room)
	room.region:on_leave(function(creature)
		if creature:is_player() then
			creature:set_icon(DREAD, nil)
			if room.dread then
				room.dread.set(creature, 0)
			end
		end
	end)
end

-- What a shard leaves on whoever defeated it.
local function shard(given)
	given.exit, given.level = EXIT, LEVEL
	given.fell = function(room)
		local name, fighters = room:name(), goshnar:fighters(room)
		-- What it leaves still goes by the taints of before.
		after(0, function()
			for fighter in pairs(fighters) do
				local player = world.player_named(fighter)
				if player then
					goshnar:give(player, name)
				end
			end
		end)
	end
	return world.boss_room(given)
end

------------------------------------------------------------ Goshnar's Malice

local CAGE, CAGE_COMES, CAGE_LASTS = at(33709, 31596, 14), 23, 14
local CAGE_HEALS, CAGE_HEALS_EVERY, CAGE_REACH = { 14000, 20000 }, 4, 2
local DEVOURED = { stronger = 10, reflects = 0.2 }
local MOST_REFLECTED = 2
local FLOOD_EVERY, FLOOD_WARNS = 40, 3

local function soul_cage(room, malice)
	room:later(CAGE_COMES, function()
		local cage, boss = room:bring("Soul Cage", CAGE), room.fight.boss
		if not cage then
			return
		end
		boss:say("GOSHNAR'S MALICE PREPARES TO DEVOUR A TRAPPED SOUL!")
		cage:when("hurt", function(event)
			local by = owner(event.by)
			if by and by:is_player() then
				by:hurt(math.floor(event.damage * 0.1))
			end
		end)
		cage:when("death", function() soul_cage(room, malice) end)
		for second = CAGE_HEALS_EVERY, CAGE_LASTS - 1, CAGE_HEALS_EVERY do
			room:later(second, function()
				if bosses.lives(cage) and bosses.lives(boss) and cage:position():distance(boss:position()) <= CAGE_REACH then
					boss:heal(math.random(CAGE_HEALS[1], CAGE_HEALS[2]))
				end
			end)
		end
		room:later(CAGE_LASTS, function()
			if bosses.lives(cage) then
				cage:vanish()
				malice.add(DEVOURED.stronger)
				malice.reflects = math.min(MOST_REFLECTED, malice.reflects + DEVOURED.reflects)
				boss:say("GOSHNAR'S MALICE DEVOURS THE SOUL AND BECAME HARDER TO DEFEAT!")
				soul_cage(room, malice)
			end
		end)
	end)
end

local malice_room
malice_room = shard({
	boss = "Goshnar's Malice", at = at(33709, 31599, 14),
	lever = at(33678, 31599, 14),
	places = world.between(at(33679, 31599, 14), at(33683, 31599, 14)),
	arrives = at(33710, 31605, 14),
	area = { 33699, 31590, 33718, 31607, 14 },
	began = function(room, fight)
		local malice
		malice = strength_of(fight.boss, function(event)
			local by = owner(event.by)
			if by and by:is_player() and event.damage > 0 then
				by:hurt(math.floor(event.damage * malice.reflects))
			end
		end)
		malice.reflects = 1
		room.malice = malice
		-- What it does to a player heals it.
		for _, player in ipairs(room.region:players()) do
			player:when("hurt", function(event)
				if event.by == fight.boss and bosses.lives(fight.boss) and event.damage > 0 then
					fight.boss:heal(math.floor(event.damage))
				end
			end)
		end
		soul_cage(room, malice)
		harvesters(room, { at(33703, 31595, 14), at(33715, 31595, 14) })
		keeps(room, "Malicious Soul", { at(33703, 31603, 14), at(33715, 31603, 14) }, { first = 10, again = 30 })
		room:every(FLOOD_EVERY, function()
			fight.boss:say("A MALICIOUS SOUL FLOOD IS IMMINENT!")
			white_tiles(room, at(33709, 31599, 14), FLOOD_WARNS, { element = "death", from = 7000, to = 9000 })
		end)
	end,
})
malice_room.region:on_leave(function(creature)
	if creature:is_player() then
		creature:when("hurt", nil)
	end
end)

------------------------------------------------------------- Goshnar's Spite

local FIRES = { at(33743, 31628, 14), at(33736, 31632, 14), at(33750, 31632, 14), at(33742, 31637, 14) }
local FIRE, FIRE_EVERY, FIRE_LASTS, RECOVERS_IN = 33877, 14, 5, 60
local TEARS, SOAKED_FOR = 33876, 14
local SPARKS_EVERY = 6
local DRY = { element = "energy", from = 150, to = 350, effect = "energy hit" }
local SOAKED = { element = "energy", from = 2500, to = 4000, effect = "energy area" }

local spite_room = shard({
	boss = "Goshnar's Spite", at = at(33743, 31632, 14),
	lever = at(33773, 31634, 14),
	places = world.between(at(33774, 31634, 14), at(33778, 31634, 14)),
	arrives = at(33742, 31639, 14),
	area = { 33734, 31624, 33751, 31640, 14 },
	began = function(room, fight)
		local spite = strength_of(fight.boss)
		room.spite, room.soaked, room.tired = spite, {}, {}
		room:every(FIRE_EVERY, function()
			local place = FIRES[math.random(#FIRES)]
			local fire = world.create(FIRE, 1, place)
			room.region:message("A soulfire is blazing! Stomp it out in time!")
			-- It goes out even if the fight is over by then.
			after(FIRE_LASTS * 1000, function()
				if fire and fire:exists() then
					fire:remove()
					if room.fight == fight and bosses.lives(fight.boss) then
						spite.add(10)
						fight.boss:say("Goshnar's Spite absorbs the soulfire!")
					end
				end
			end)
		end)
		room:every(SPARKS_EVERY, function()
			for _, player in ipairs(room.region:players()) do
				player:wound(room.soaked[player:name()] and SOAKED or DRY)
			end
		end)
		harvesters(room, { at(33738, 31627, 14), at(33748, 31637, 14) })
		keeps(room, "Weeping Soul", { at(33748, 31628, 14), at(33738, 31636, 14) }, { first = 8, again = 20 })
		keeps(room, "Spiteful Spitter", { at(33739, 31632, 14), at(33747, 31632, 14) }, { first = 10, again = 30 })
	end,
})

on.step_in({
	type = FIRE,
	run = function(step)
		local player, room = step.creature, spite_room
		if not player:is_player() or not room.fight then
			return
		end
		local name = player:name()
		if room.tired[name] then
			return player:message("Your soul has to recover before you can do this again.")
		end
		room.tired[name] = true
		step.item:remove()
		player:message("The soul fire was stomped out in time! Your soul will now have to recover before you can do this again.")
		room:later(RECOVERS_IN, function()
			room.tired[name] = nil
			if player:exists() then
				player:message("Your soul has recovered!")
			end
		end)
	end,
})

on.step_in({
	type = TEARS,
	run = function(step)
		local player, room = step.creature, spite_room
		if not player:is_player() or not room.fight or not room.region:contains(step.position) then
			return
		end
		step.item:remove()
		local name = player:name()
		if room.soaked[name] then
			return
		end
		room.soaked[name] = true
		player:disguise("Massive Water Elemental", SOAKED_FOR)
		player:message("You are soaked by tears of the weeping soul!")
		room:later(SOAKED_FOR, function() room.soaked[name] = nil end)
	end,
})

------------------------------------------------------------- Goshnar's Greed

local BEASTS, FEEDS_FOR = 5, 40
local CORNER, SPHERE, SPHERE_EVERY = at(33741, 31659, 14), at(33752, 31659, 14), 3
local GROWS_EVERY, RETURNS_WARNS = 8, 9
local VORTEX, STILL_VORTEX, VORTEX_ON, VORTEX_OFF = 33791, 33790, 15, 25
local SOULS = { "Weak Soul", "Strong Soul", "Powerful Soul" }
local ABSORBED = { stronger = 10, health = 10000 }
local greed_speed

-- A weak soul grows into a strong and then a powerful one, which Greed takes.
local function hungry_soul(room, greed, place)
	local soul = room:bring(SOULS[1], place)
	if not soul then
		return
	end
	local stage = 1
	local function again()
		for second = RETURNS_WARNS - 2, RETURNS_WARNS do
			room:later(second, function() world.effect(place, "teleport") end)
		end
		room:later(RETURNS_WARNS + 1, function() hungry_soul(room, greed, place) end)
	end
	soul:when("death", again)
	room.taken[soul:number()] = again
	local function grow()
		if not bosses.lives(soul) then
			return
		end
		stage = stage + 1
		if SOULS[stage] then
			soul:become(SOULS[stage])
			return room:later(GROWS_EVERY, grow)
		end
		room.taken[soul:number()] = nil
		local boss = room.fight.boss
		if not bosses.lives(boss) then
			return
		end
		world.effect(soul:position(), "death area")
		world.effect(boss:position(), "red magic")
		soul:vanish()
		greed.add(ABSORBED.stronger)
		greed.reflects = greed.reflects + 0.1
		boss:set_max_health(boss:max_health() + ABSORBED.health)
		again()
	end
	room:later(GROWS_EVERY, grow)
end

local function soulsnatcher(room, place)
	local snatcher = room:bring("Soulsnatcher", place)
	if not snatcher then
		return
	end
	local function again()
		room:later(RETURNS_WARNS + 1, function() soulsnatcher(room, place) end)
	end
	snatcher:when("death", again)
	room.taken[snatcher:number()] = again
	room:later(GROWS_EVERY, function()
		if bosses.lives(snatcher) then
			room.taken[snatcher:number()] = nil
			snatcher:vanish()
			for _, player in ipairs(room.region:players()) do
				player:wound({ element = "life drain", from = 500, to = 1000, effect = "red magic" })
			end
			again()
		end
	end)
end

-- Fed, it can be hurt for a while, bound to its corner, as a sphere drifts
-- there to heal it.
local function feeds(room)
	local boss = room.fight.boss
	room.fed = true
	boss:teleport(CORNER)
	greed_speed = boss:speed()
	boss:set_speed(0)
	world.effect(CORNER, "teleport")
	local sphere = room:bring("Soul Sphere", SPHERE)
	local function drift()
		if not bosses.lives(sphere) or not bosses.lives(boss) then
			return
		end
		local following = sphere:position():offset(-1, 0)
		if following.x <= CORNER.x then
			boss:heal(boss:max_health() - boss:health())
			world.effect(CORNER, "blue magic")
			return sphere:vanish()
		end
		sphere:teleport(following)
		room:later(SPHERE_EVERY, drift)
	end
	room:later(SPHERE_EVERY, drift)
	room:later(FEEDS_FOR, function()
		if bosses.lives(sphere) then
			sphere:vanish()
		end
		if bosses.lives(boss) then
			boss:set_speed(greed_speed)
			room.fed, room.beasts = false, 0
		end
	end)
end

local greed_vortices = {
	at(33749, 31661, 14), at(33743, 31662, 14), at(33751, 31663, 14), at(33754, 31665, 14),
	at(33739, 31666, 14), at(33747, 31666, 14), at(33751, 31670, 14), at(33745, 31671, 14),
}

local function turn_vortices(from, to)
	for _, place in ipairs(greed_vortices) do
		local vortex = world.tile(place):item(from)
		if vortex then
			vortex:become(to)
		end
	end
end

local function vortices(room)
	turn_vortices(STILL_VORTEX, VORTEX)
	room:later(VORTEX_ON, function()
		turn_vortices(VORTEX, STILL_VORTEX)
		room:later(VORTEX_OFF, function() vortices(room) end)
	end)
end

local greed_room = shard({
	boss = "Goshnar's Greed", at = at(33746, 31666, 14),
	lever = at(33775, 31665, 14),
	places = world.between(at(33776, 31665, 14), at(33780, 31665, 14)),
	arrives = at(33747, 31671, 14),
	area = { 33737, 31658, 33755, 31673, 14 },
	began = function(room, fight)
		room.fed, room.beasts, room.taken = false, 0, {}
		local greed
		greed = strength_of(fight.boss, function(event)
			if not room.fed then
				return 0
			end
			local by = owner(event.by)
			if by and by:is_player() and greed.reflects > 0 then
				by:hurt(math.floor(event.damage * greed.reflects))
			end
		end)
		greed.reflects = 0
		vortices(room)
		harvesters(room, { at(33741, 31670, 14), at(33753, 31668, 14) })
		keeps(room, "Greedbeast", { at(33744, 31666, 14) }, {
			again = 1, warns = RETURNS_WARNS,
			fallen = function()
				if room.fed then
					return
				end
				room.beasts = room.beasts + 1
				fight.boss:say("The death of the greedbeast increases the need of Goshnar's Greed to feed!")
				if room.beasts == BEASTS then
					feeds(room)
				end
			end,
		})
		hungry_soul(room, greed, at(33752, 31666, 14))
		hungry_soul(room, greed, at(33741, 31667, 14))
		soulsnatcher(room, at(33747, 31668, 14))
	end,
	ended = function() turn_vortices(STILL_VORTEX, VORTEX) end,
})

on.step_in({
	type = VORTEX,
	run = function(step)
		local again = greed_room.fight and greed_room.taken[step.creature:number()]
		if again then
			greed_room.taken[step.creature:number()] = nil
			world.effect(step.position, "hit area")
			step.creature:vanish()
			again()
		end
	end,
})

------------------------------------------------------------ Goshnar's Hatred

-- What the flame is with this many seconds left, from the last on.
local FLAME = {
	{ "Blaze of Burning Hatred", 45 }, { "Flame of Burning Hatred", 90 }, { "Spark of Burning Hatred", 135 },
	{ "Ashes of Burning Hatred", 180 },
}
local FULL, SORROW, DOUSES = 180, 33793, 10
local REMORSE, SYMBOL = 33792, "Symbol of Hatred"

local function burn(room)
	local flame = room.flame
	if not bosses.lives(flame) then
		return
	end
	room.burns = room.burns - 1
	if room.burns <= 0 then
		room.burns = FULL
		room.hatred.add(10)
		flame:say("The fire of hatred fuels and empowers Goshnar's Hate!")
	end
	for _, row in ipairs(FLAME) do
		if room.burns <= row[2] then
			if room.flame_is ~= row[1] then
				room.flame_is = row[1]
				flame:become(row[1])
			end
			return
		end
	end
end

local hatred_room = shard({
	boss = "Goshnar's Hatred", at = at(33744, 31599, 14),
	lever = at(33772, 31601, 14),
	places = world.between(at(33773, 31601, 14), at(33777, 31601, 14)),
	arrives = at(33743, 31604, 14),
	area = { 33735, 31592, 33751, 31606, 14 },
	began = function(room, fight)
		room.hatred = strength_of(fight.boss)
		room.flame, room.flame_is, room.burns = room:bring("Ashes of Burning Hatred", at(33743, 31599, 14)), nil, FULL
		room:every(1, function() burn(room) end)
		dread(room, {
			every = 3, most = 30,
			tells = {
				[5] = "The dread starts to torment you! Don't let dread level reach critical value!",
				[15] = "The dread's torment becomes unbearable!",
				[24] = "The Dread's torment begins to tear you apart!",
				[30] = "The dread's torment is killing you!",
			},
			wound = { element = "death", from = 2500, to = 3500, effect = "pink spark" },
		})
		painful_energies(room, 8, { element = "life drain", from = 600, to = 1000 })
		keeps(room, SYMBOL, { at(33737, 31599, 14), at(33749, 31599, 14) }, { first = 5, again = 15 })
		keeps(room, "Hateful Soul", { at(33740, 31595, 14), at(33746, 31595, 14), at(33743, 31602, 14) }, { first = 5, again = 15 })
	end,
})
forget_dread(hatred_room)

on.use({
	type = SORROW, far = true,
	run = function(use)
		local flame, room = use.target, hatred_room
		if not room.fight or not flame or flame:is_item() or flame ~= room.flame then
			return false
		end
		use.item:remove(1)
		room.burns = math.min(FULL, room.burns + DOUSES)
		flame:say("The flame of hatred is doused!")
	end,
})

on.step_in({
	type = REMORSE,
	run = function(step)
		local player, room = step.creature, hatred_room
		if player:is_player() and room.fight and room.region:contains(step.position) then
			step.item:remove()
			room.dread.set(player, 0)
			player:say("The remorse calms your dread!")
			world.effect(step.position, "holy area")
		end
	end,
})

----------------------------------------------------------- Goshnar's Cruelty

local EYE, SOUL_COMES = at(33856, 31859, 7), at(33850, 31870, 7)
local ESSENCE, MAW, MAW_WAIT = 33891, 33890, 30
local HUNGER_EVERY, HUNGER, FED = 15, 2, 4
local GAZE = { element = "drown", from = 2800, to = 3000, effect = "small clouds" }

local cruelty_room = shard({
	boss = "Goshnar's Cruelty", at = at(33856, 31866, 7),
	lever = at(33853, 31854, 6),
	places = world.between(at(33854, 31854, 6), at(33858, 31854, 6)),
	arrives = at(33856, 31872, 7),
	area = { 33847, 31858, 33864, 31874, 7 },
	began = function(room, fight)
		room.cruelty, room.tired = strength_of(fight.boss), {}
		room:every(HUNGER_EVERY, function() room.cruelty.add(HUNGER) end)
		local eye = room:bring("A Greedy Eye", EYE)
		room:every(4, function()
			if not bosses.lives(eye) then
				return
			end
			for step = 1, 2 do
				local place = eye:position():offset(0, step)
				bosses.strike({ place }, "small clouds", GAZE)
				for _, creature in ipairs(world.tile(place):creatures()) do
					if creature:is_monster() and creature:name() == "Poor Soul" then
						creature:hurt(creature:health())
					end
				end
			end
		end)
		keeps(room, "Poor Soul", { SOUL_COMES }, { first = 5, again = 10 })
		keeps(room, "Mean Maw", { at(33856, 31872, 7) }, { first = 30, again = 45 })
		harvesters(room, { at(33851, 31862, 7), at(33861, 31870, 7) })
		burning_players(room)
		-- Every sixty to seventy seconds.
		local function bursts()
			room:later(math.random(60, 70), function()
				if fight.won then
					return
				end
				fight.boss:say("Goshnar's Cruelty begins to channel its energy! Prepare!")
				room:later(6, function()
					if bosses.lives(fight.boss) then
						for _, player in ipairs(room.region:players()) do
							player:wound({ element = "physical", from = 2000, to = 3000, effect = "groundshaker" })
						end
					end
				end)
				bursts()
			end)
		end
		bursts()
	end,
})

------------------------------------------------------- Goshnar's Megalomania

local PURPLE, GREEN, BLUE = "Goshnar's Megalomania Purple", "Goshnar's Megalomania Green", "Goshnar's Megalomania Blue"
local MIDDLE = at(33710, 31634, 14)
local ASPECTS, VULNERABLE_FOR, ASPECT_LOOKS = 4, 70, { 1303, 1307 }
local ANNIHILATES_AT, ANNIHILATES_IN, ANNIHILATES_WITHIN = 62, 7, 6
local OOZE, SANITY, REMAINS = 33949, 33950, 33984
local OOZED_FOR, REMAINS_STAY = 10, 60
local SPLINTERS = { "Lesser Splinter of Madness", "Greater Splinter of Madness", "Mighty Splinter of Madness" }
local SPLINTER_EVERY, SPLINTER_GROWS, MOST_SPLINTERS = 45, 60, 3
local WRATHS, WRATH_EVERY, WRATH_WARNS = 3, 240, 8
local GHOSTS_EVERY = 12
local MINOR = { element = "life drain", from = 300, to = 600, effect = "ghost smoke" }
local MASSIVE = { element = "life drain", from = 3000, to = 4500, effect = "ghost smoke" }
local madness = { grows = 2, every = 20, absorbs = 10, remains = 5, sanity = 10 }

local function turn_to(room, form)
	local boss = room.fight.boss
	if bosses.lives(boss) and room.form ~= form then
		room.form = form
		boss:become(form, true)
		world.effect(boss:position(), "purple energy")
	end
end

local function invulnerable(room)
	turn_to(room, PURPLE)
	room.aspects, room.turn = 0, (room.turn or 0) + 1
end

local function vulnerable(room)
	local boss, turn = room.fight.boss, room.turn
	turn_to(room, GREEN)
	boss:say("THE DEATH OF ASPECTS DIMINISHES GOSHNAR'S POWER AND HE TURNS VULNERABLE!")
	room:later(VULNERABLE_FOR, function()
		if room.turn == turn and bosses.lives(boss) then
			invulnerable(room)
			boss:say("GOSHNAR REGAINED ENOUGH POWER TO TURN INVULNERABLE AGAIN!")
		end
	end)
end

-- Once in the fight, from where it stands. The room has that long to run.
local function annihilates(room)
	local boss = room.fight.boss
	room.turn = room.turn + 1 -- the green form is over
	turn_to(room, BLUE)
	boss:say("ENOUGH! I WILL MAKE YOU SUFFER FOR YOUR INSOLENCE!")
	room:later(math.floor(ANNIHILATES_IN / 2), function() boss:say("NOW - I - WILL - ANNIHILATE - YOU!") end)
	room:later(ANNIHILATES_IN, function()
		if bosses.lives(boss) then
			bosses.strike(bosses.circle(boss:position(), ANNIHILATES_WITHIN), "black smoke",
				{ element = "death", from = 8000, to = 10000 })
			invulnerable(room)
		end
	end)
end

local function aspect(room, place)
	local monster = room:bring("Aspect of Power", place)
	if not monster then
		return
	end
	monster:disguise_as(math.random(ASPECT_LOOKS[1], ASPECT_LOOKS[2]))
	monster:when("death", function()
		if not room.fight then
			return
		end
		-- Those that fall while it can be hurt do not count for the next time.
		if room.form == PURPLE then
			room.aspects = room.aspects + 1
			if room.aspects >= ASPECTS then
				vulnerable(room)
			end
		end
		room:later(5, function()
			local boss = room.fight.boss
			aspect(room, bosses.lives(boss) and boss:position() or MIDDLE)
		end)
	end)
end

local function splinter(room)
	local alive = 0
	for _, name in ipairs(SPLINTERS) do
		alive = alive + #room.region:monsters(name)
	end
	local places = room.region:places(1)
	local monster = alive < MOST_SPLINTERS and places[1] and room:bring(SPLINTERS[1], places[1])
	if not monster then
		return
	end
	room.splinters[monster:number()] = true
	local stage = 1
	local function grow()
		if not bosses.lives(monster) then
			return
		end
		stage = stage + 1
		if SPLINTERS[stage] then
			monster:become(SPLINTERS[stage])
			return room:later(SPLINTER_GROWS, grow)
		end
		room.splinters[monster:number()] = nil
		monster:vanish()
		room.madness.add(madness.absorbs)
		room.fight.boss:say("Goshnar's Megalomania feeds on its own madness and becomes stronger!")
	end
	room:later(SPLINTER_GROWS, grow)
end

local function remains_of(room)
	local all = {}
	for _, place in ipairs(world.between(at(33701, 31626, 14), at(33719, 31642, 14))) do
		local tile = world.tile(place)
		all[#all + 1] = tile and tile:item(REMAINS)
	end
	return all
end

local megalomania_room = world.boss_room({
	boss = PURPLE, at = MIDDLE, ends_with = { PURPLE, GREEN, BLUE },
	lever = at(33675, 31634, 14),
	places = world.between(at(33676, 31634, 14), at(33680, 31634, 14)),
	arrives = at(33710, 31639, 14),
	area = { 33701, 31626, 33719, 31642, 14 }, exit = EXIT,
	level = LEVEL, wait = 68 * 3600,
	may = goshnar.may_face_the_last,
	began = function(room, fight)
		local boss = fight.boss
		-- By the end of the fight the room has forgotten who was in it. It is
		-- lost once nobody is left there.
		room.last_team = fight.team
		room:every(3, function()
			if #room.region:players() == 0 then
				room:empty()
			end
		end)
		room.form, room.aspects, room.turn, room.splinters, room.oozed, room.tired = PURPLE, 0, 0, {}, {}, {}
		room.madness = strength_of(boss, bosses.marks({ ANNIHILATES_AT }, function() annihilates(room) end))
		room:every(madness.every, function() room.madness.add(madness.grows) end)
		aspect(room, at(33710, 31637, 14))
		room:every(SPLINTER_EVERY, function() splinter(room) end)
		keeps(room, "Necromantic Focus", { at(33704, 31634, 14), at(33716, 31634, 14) }, {
			first = 10, again = 60,
			fallen = function(focus)
				local place = focus:position()
				room:later(REMAINS_STAY, function()
					local remains = world.tile(place):item(REMAINS)
					if remains then
						remains:remove()
						room.madness.add(madness.remains)
					end
				end)
			end,
		})
		harvesters(room, { at(33705, 31629, 14), at(33715, 31639, 14) })
		dread(room, {
			every = 10, most = 36,
			tells = {
				[5] = "The dread starts to torment you! Don't let dread level reach critical value!",
				[15] = "The dread's torment becomes unbearable!",
				[24] = "The Dread's torment begins to tear you apart!",
				[30] = "The dread's torment is killing you!",
				[36] = "The dread's torment is now lethal!",
			},
			wound = { element = "death", from = 5000, to = 5600, effect = "pink spark" },
		})
		painful_energies(room, 30, { element = "life drain", from = 1000, to = 1800 }, "You emit painful energies!")
		burning_players(room)
		room:every(GHOSTS_EVERY, function()
			for _, player in ipairs(room.region:players()) do
				local oozed = room.oozed[player:name()]
				player:wound(oozed and MASSIVE or MINOR)
				player:message(oozed and "You took massive phantasmal damage." or "You took minor phantasmal damage.")
			end
		end)
		for number = 1, WRATHS do
			room:later(number * WRATH_EVERY, function()
				if fight.won then
					return
				end
				boss:say("FEEL THE POWER OF MY WRATH!!")
				for _, remains in ipairs(remains_of(room)) do
					remains:remove()
				end
				white_tiles(room, MIDDLE, WRATH_WARNS, { element = "death", from = 10000 })
			end)
		end
	end,
	fell = function(room)
		local fighters, others, any = goshnar:fighters(room), {}, false
		for name in pairs(room.fight.team) do
			if not fighters[name] then
				others[name], any = true, true
			end
		end
		after(0, function()
			goshnar:finish(fighters, { won = true })
			if any then
				goshnar:fail(others)
			end
		end)
	end,
	ended = function(room, won)
		if not won then
			goshnar:fail(room.last_team)
		end
	end,
})
forget_dread(megalomania_room)

on.step_in({
	type = OOZE,
	run = function(step)
		local creature, room = step.creature, megalomania_room
		if not room.fight or not room.region:contains(step.position) then
			return
		elseif creature:is_player() then
			if room.dread.of(creature) == 0 then
				return
			end
			step.item:remove()
			room.dread.set(creature, 0)
			local name = creature:name()
			room.oozed[name] = true
			room:later(OOZED_FOR, function() room.oozed[name] = nil end)
			world.effect(step.position, "holy area")
			creature:message("The ooze calms your dread but leaves you vulnerable to phantasmal attacks!")
		elseif room.splinters[creature:number()] then
			room.splinters[creature:number()] = nil
			step.item:remove()
			creature:vanish()
			world.effect(step.position, "holy area")
			world.create(SANITY, 1, step.position)
		end
	end,
})

on.step_in({
	type = REMAINS,
	run = function(step)
		local player, room = step.creature, megalomania_room
		if player:is_player() and room.fight and room.region:contains(step.position) then
			step.item:remove()
			room.madness.add(-madness.remains)
			world.effect(step.position, "holy area")
			player:message("Your soul is weakened by the destruction of the remains but the intensity of madness is lessened!")
		end
	end,
})

-------------------------------------------------------------- the two maws

-- What is thrown into the maw of a room makes who fights there weaker.
local function feed_maw(kind, room, run)
	on.use({
		type = kind, far = true,
		run = function(use)
			local target, player = use.target, use.player
			if not room.fight or not target or not target:is_item() or target:type() ~= MAW then
				return false
			end
			local name = player:name()
			if room.tired[name] then
				return player:message("You have to wait a little before you use the greedy maw again.")
			end
			room.tired[name] = true
			room:later(MAW_WAIT, function() room.tired[name] = nil end)
			use.item:remove(1)
			world.effect(target:position(), "blood")
			run(player)
		end,
	})
end

feed_maw(ESSENCE, cruelty_room, function(player)
	cruelty_room.cruelty.add(-FED)
	player:say("The hunger for cruelty has lessened!")
end)
feed_maw(SANITY, megalomania_room, function()
	megalomania_room.madness.add(-madness.sanity)
end)

------------------------------------------------------- once all is over

function goshnar.won(player)
	if player:data("soul_war.won") then
		return
	end
	player:set_data("soul_war.won", true)
	player:message("You have defeated Goshnar's Megalomania. Report the 'task' to Flickering Soul and earn your outfit.")
end
