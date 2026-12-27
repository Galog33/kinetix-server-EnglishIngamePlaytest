-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The fights of the Tibiadrome: wave after wave of monsters, each stronger
-- than the one before, until the group falls, leaves or runs out of time.
-- What a wave is worth is in lib/tibiadrome.lua.
local drome, words = include("tibiadrome"), include("words")

local LEAST_LEVEL, MOST_PLAYERS = 50, 5
local SECONDS_EACH_WAVE, SECONDS_TO_PREPARE = 120, 8
local WAIT = 60 * 60 -- seconds before the next fight
local MONSTERS = { 4, 8, 11, 14, 17 } -- by number of players
local SECONDS_BETWEEN_SEEDS = { 20, 17, 14, 11, 8 } -- the same
local SHARED_RANGE = 2 / 3 -- of the highest level, as for shared experience
local MOST_ON_BOARD = 20

-- With the health of wave zero. Each wave has 3.9% more (TibiaWiki).
local KINDS = {
	{ name = "Domestikion", health = 750, melee = true },
	{ name = "Hoodinion", health = 800 },
	{ name = "Mearidion", health = 850 },
	{ name = "Murmillion", health = 1100, melee = true },
	{ name = "Scissorion", health = 950, melee = true },
}
local GROWTH = 1.039
-- ASSUMED(15.40): damage grows as health does, and each Domestikion alive adds
-- 10% to that of all of them. The game only tells that both happen.
local DAMAGE_GROWTH, EACH_DOMESTIKION = GROWTH, 0.1

local SEED, LEVERS, BOARD, FLAME = 647, { 2772, 2773 }, 23548, 1959
local SOMERSAULT_CHANCE = 0.15
local ESCALATES_BELOW, ESCALATED_WAVES = 0.25, 5 -- share of its health
local EXPLOSION, GOING_DOWN = 0.25, 0.4 -- of the health a player has then
local BLAST_REACH = 1 -- ASSUMED(15.40): tiles around

local SECONDS_BETWEEN_FIELDS, SECONDS_MARKED, FIELDS = 15, 3, 100
local LAVA = 0.6 -- of the health a player has then
local SECONDS_TO_STEP_ON_SEED = 6
-- What holds a player for some seconds and makes it take more damage.
local ILLS = {
	drunkenness = { lasts = 10, takes = 1.1 },
	fear = { lasts = 2, takes = 1.15 },
	roots = { lasts = 3, takes = 1.25 },
}

-- Only the one of Thais is whole in the map; the others have just an entrance.
-- To open another one, copy this and change the places.
local DROMES = {
	{
		name = "Thais",
		hall = { 32249, 32201, 32261, 32208, 11 },
		middle = world.position(32256, 32204, 11),
		arena = { 32240, 32168, 32271, 32196, 11 },
		start = world.position(32255, 32187, 11),
		lever = world.position(32257, 32202, 11),
		board = world.position(32260, 32202, 11),
		keeper = { "Lorenzo", world.position(32251, 32207, 11) },
		-- They burn between hall and arena, where only the lever leads.
		flames = { world.position(32255, 32198, 11), world.position(32256, 32198, 11) },
		before_flames = world.position(32255, 32201, 11),
	},
}

local fighting = {} -- fight, by character

local function tell(fight, text)
	for _, fighter in pairs(fight.fighters) do
		fighter.player:message(text)
	end
end

------------------------------------------------------------ leaving the fight

local ENDINGS = {
	fell = "You have been defeated in the Tibiadrome.",
	left = "You have left the Tibiadrome fight.",
	late = "The wave was not beaten in time. The fight is over.",
}

local function finish(fight)
	fight.place.fight = nil
	cancel(fight.timer)
	fight.place.arena:remove_monsters()
	for _, seed in ipairs(fight.seeds) do
		seed.item:remove()
	end
	log.info(("the fight in the Tibiadrome of %s ended in wave %d"):format(fight.place.name, fight.wave))
end

-- It goes back to the hall as it was when it came in.
local function leave(player, ending)
	local who = player:character()
	local fight = fighting[who]
	if not fight then
		return
	end
	local fighter = fight.fighters[who]
	fighting[who], fight.fighters[who] = nil, nil
	player:when("hurt", nil)
	player:when("dying", nil)
	player:practise(false)
	player:cure("drunkenness", "fear", "roots")
	drome.set_fighting(player, false)
	drome.start_wait(player, WAIT)
	drome.lower_start_level(player)
	player:set_health(math.max(1, math.min(fighter.health, player:max_health())))
	player:set_mana(math.min(fighter.mana, player:max_mana()))
	player:teleport(fight.place.middle)
	world.effect(fight.place.middle, "teleport")
	player:message(("%s Your drome level is %d and your starting level is %d. You can enter again in %s."):format(
		ENDINGS[ending], drome.level(player), drome.start_level(player), words.time(WAIT)
	))
	if not next(fight.fighters) then
		finish(fight)
	end
end

------------------------------------------------------------------ the monsters

local function lose_share(player, share, effect)
	player:hurt(math.floor(player:health() * share))
	world.effect(player:position(), effect)
end

local function blast(fight, at, share, effect)
	for _, fighter in pairs(fight.fighters) do
		local distance = fighter.player:position():distance(at)
		if distance and distance <= BLAST_REACH then
			lose_share(fighter.player, share, effect)
		end
	end
end

local function monster_dies(fight, event)
	local at = event.creature:position()
	if event.corpse then
		event.corpse:remove()
	end
	if fight.has.corpses then
		world.effect(at, "explosion")
		blast(fight, at, EXPLOSION, "explosion hit")
	end
	local killer = event.killer and (event.killer:master() or event.killer)
	if fight.has.goingdown and killer and killer:is_player() and fighting[killer:character()] == fight then
		blast(fight, killer:position(), GOING_DOWN, "death area")
	end
end

local function somersault(fight, monster)
	local from, furthest, most = monster:position(), nil, 1
	for _, fighter in pairs(fight.fighters) do
		local distance = from:distance(fighter.player:position())
		if distance and distance > most then
			furthest, most = fighter.player, distance
		end
	end
	local to = furthest and monster:free_place(furthest:position(), 1)
	if to and monster:teleport(to) then
		world.effect(from, "teleport")
		world.effect(to, "teleport")
	end
end

-- How many times more a blow does to one of them.
local function blow(fight, event)
	local monster, times = event.by, 1
	if monster and (monster:is_player() or monster:master()) then
		-- Nobody hurts another player in there.
		return 0
	elseif monster and monster:is_monster() then
		local wave = fight.wave
		if fight.has.escalated and monster:health() < monster:max_health() * ESCALATES_BELOW then
			wave = wave + ESCALATED_WAVES
		end
		times = DAMAGE_GROWTH ^ wave * (1 + EACH_DOMESTIKION * #fight.place.arena:monsters("Domestikion"))
		if fight.has.somersault and event.melee and fight.melee[monster:name()] and math.random() < SOMERSAULT_CHANCE then
			after(0, function()
				if monster:exists() then
					somersault(fight, monster)
				end
			end)
		end
	end
	for name, until_when in pairs(fight.fighters[event.creature:character()].ills) do
		if until_when > time() then
			times = times * ILLS[name].takes
		end
	end
	return times
end

local function bring_wave(fight)
	for _, at in ipairs(fight.place.arena:places(MONSTERS[fight.size])) do
		local kind = KINDS[math.random(#KINDS)]
		local monster = world.monster(kind.name, at)
		if monster then
			local health = math.floor(kind.health * GROWTH ^ fight.wave)
			monster:set_max_health(health)
			monster:set_health(health)
			monster:when("death", function(event) monster_dies(fight, event) end)
			fight.melee[monster:name()] = kind.melee
			world.effect(at, "teleport")
		end
	end
end

----------------------------------------------------------------- the modifiers

local function fall_ill(fight, player, name)
	local fighter = fight.fighters[player:character()]
	fighter.ills[name] = time() + ILLS[name].lasts
	player:afflict(name, ILLS[name].lasts)
end

-- What each one shows on marked fields, and does to who stands on them.
local MARKS = {
	lava = { shows = "burning", run = function(_, player) lose_share(player, LAVA, "fire area") end },
	beam = {
		shows = "energy area",
		run = function(fight, player)
			local to = fight.place.arena:places(1)[1]
			if to then
				world.effect(player:position(), "teleport")
				player:teleport(to)
				world.effect(to, "teleport")
			end
		end,
	},
	tanked = {
		shows = "bubbles",
		run = function(fight, player)
			fall_ill(fight, player, "drunkenness")
			world.effect(player:position(), "bubbles")
		end,
	},
}
local SEEDS = { sorrow = { "fear", "blue ghost" }, roots = { "roots", "roots" } }

-- The fields of an arena where one can stand.
local function fields_of(place)
	if not place.fields then
		place.fields = {}
		for _, at in ipairs(place.arena:tiles()) do
			local tile = world.tile(at)
			if tile and tile:is_free() and not tile:changes_floor() then
				place.fields[#place.fields + 1] = at
			end
		end
	end
	return place.fields
end

local function draw_fields(fight)
	local all, drawn = fields_of(fight.place), {}
	for index = 1, math.min(FIELDS, #all) do
		local other = math.random(index, #all)
		all[index], all[other] = all[other], all[index]
		drawn[index] = all[index]
	end
	return drawn
end

local function tick_fields(fight, name)
	local mark, second = MARKS[name], fight.second % SECONDS_BETWEEN_FIELDS
	if second == 0 then
		fight.marked[name] = draw_fields(fight)
	end
	local fields = fight.marked[name]
	if not fields then
		return
	elseif second < SECONDS_MARKED then
		for _, at in ipairs(fields) do
			world.effect(at, mark.shows)
		end
		return
	end
	fight.marked[name] = nil
	local caught = {}
	for _, fighter in pairs(fight.fighters) do
		local here = fighter.player:position()
		for _, at in ipairs(fields) do
			if at == here then
				caught[#caught + 1] = fighter.player
				break
			end
		end
	end
	for _, player in ipairs(caught) do
		mark.run(fight, player)
	end
end

local function lay_seed(fight, name)
	local at = fight.place.arena:places(1)[1]
	local item = at and world.create(SEED, 1, at)
	if item then
		table.insert(fight.seeds, { name = name, item = item, at = at, bursts = fight.second + SECONDS_TO_STEP_ON_SEED })
		world.effect(at, "small plants")
	end
end

local function burst_seeds(fight)
	for index = #fight.seeds, 1, -1 do
		local seed = fight.seeds[index]
		if fight.second >= seed.bursts then
			table.remove(fight.seeds, index)
			seed.item:remove()
			world.effect(seed.at, "groundshaker")
			local ill, effect = unpack(SEEDS[seed.name])
			for _, fighter in pairs(fight.fighters) do
				fall_ill(fight, fighter.player, ill)
				world.effect(fighter.player:position(), effect)
			end
		end
	end
end

on.step_in({
	type = SEED,
	run = function(event)
		local fight = event.creature:is_player() and fighting[event.creature:character()]
		for index, seed in ipairs(fight and fight.seeds or {}) do
			if seed.at == event.position then
				table.remove(fight.seeds, index)
				seed.item:remove()
				world.effect(seed.at, "poff")
				return
			end
		end
	end,
})

--------------------------------------------------------------------- the waves

local function prepare(fight)
	fight.is_preparing, fight.second = true, 0
	tell(fight, ("Wave %d starts in %d seconds."):format(fight.wave, SECONDS_TO_PREPARE))
end

local function wave_is_beaten(fight)
	for _, seed in ipairs(fight.seeds) do
		seed.item:remove()
	end
	fight.seeds, fight.marked = {}, {}
	for _, fighter in pairs(fight.fighters) do
		drome.beat(fighter.player, fight.wave)
	end
	tell(fight, ("Wave %d beaten!"):format(fight.wave))
	fight.wave = fight.wave + 1
	prepare(fight)
end

local function time_is_up(fight)
	local players = {}
	for _, fighter in pairs(fight.fighters) do
		players[#players + 1] = fighter.player
	end
	for _, player in ipairs(players) do
		leave(player, "late")
	end
end

-- Every second of a fight.
local function tick(fight)
	fight.timer = after(1000, tick, fight)
	fight.second = fight.second + 1
	if fight.is_preparing then
		if fight.second >= SECONDS_TO_PREPARE then
			fight.is_preparing, fight.second = false, 0
			bring_wave(fight)
			tell(fight, ("Wave %d! Defeat all creatures within %d seconds."):format(fight.wave, SECONDS_EACH_WAVE))
		end
	elseif #fight.place.arena:monsters() == 0 then
		wave_is_beaten(fight)
	elseif fight.second >= SECONDS_EACH_WAVE then
		time_is_up(fight)
	else
		for name in pairs(MARKS) do
			if fight.has[name] then
				tick_fields(fight, name)
			end
		end
		for name in pairs(SEEDS) do
			if fight.has[name] and fight.second % SECONDS_BETWEEN_SEEDS[fight.size] == 0 then
				lay_seed(fight, name)
			end
		end
		burst_seeds(fight)
	end
end

--------------------------------------------------------------------- coming in

-- The player alone, or everyone of its party who is in the hall. Nothing and
-- the reason if it may not lead them.
local function group_of(player, place)
	local leader = player:party_leader()
	if not leader then
		return { player }
	elseif leader ~= player then
		return nil, "Only the leader of your party can start a Tibiadrome fight."
	end
	local group = {}
	for _, member in ipairs(player:party(math.huge)) do
		if place.hall:contains(member:position()) then
			group[#group + 1] = member
		end
	end
	return group
end

-- Why they may not fight, or nothing.
local function refusal(group)
	if #group > MOST_PLAYERS then
		return ("At most %d players can fight in the Tibiadrome at the same time."):format(MOST_PLAYERS)
	end
	local lowest, highest = math.huge, 0
	for _, player in ipairs(group) do
		local left = drome.wait_left(player)
		if player:level() < LEAST_LEVEL then
			return ("%s needs at least level %d to fight in the Tibiadrome."):format(player:name(), LEAST_LEVEL)
		elseif not player:is_premium() then
			return ("%s needs a Premium account to fight in the Tibiadrome."):format(player:name())
		elseif left > 0 then
			return ("%s has to wait %s before entering the Tibiadrome again."):format(player:name(), words.time(left))
		end
		lowest, highest = math.min(lowest, player:level()), math.max(highest, player:level())
	end
	if lowest < math.ceil(highest * SHARED_RANGE) then
		return "All participants must be within the level range of a shared experience party."
	end
end

local function come_in(fight, player, modifiers)
	fight.fighters[player:character()] = { player = player, health = player:health(), mana = player:mana(), ills = {} }
	fighting[player:character()] = fight
	player:practise(true)
	player:when("hurt", function(event) return blow(fight, event) end)
	player:when("dying", function()
		player:set_health(1)
		after(0, function()
			if player:exists() then
				leave(player, "fell")
			end
		end)
		return false
	end)
	drome.set_fighting(player, true)
	world.effect(player:position(), "teleport")
	player:teleport(player:free_place(fight.place.start, 3) or fight.place.start)
	world.effect(player:position(), "teleport")
	player:message(("Welcome to the Tibiadrome! Starting at wave %d. Active modifiers: %s."):format(fight.wave, modifiers))
end

-- Whether a fight began.
local function start(player, place)
	if place.fight then
		return player:refuse("There is already a group fighting in this Tibiadrome.")
	end
	local group, reason = group_of(player, place)
	reason = reason or refusal(group)
	if reason then
		return player:refuse(reason)
	end
	-- All of them begin where the one with the lowest starting level does.
	local level = math.huge
	for _, member in ipairs(group) do
		level = math.min(level, drome.start_level(member))
	end
	local fight = {
		place = place, size = #group, wave = level + 1, second = 0,
		fighters = {}, has = {}, marked = {}, seeds = {}, melee = {},
	}
	local names = {}
	for index, modifier in ipairs(drome.active()) do
		fight.has[modifier.key], names[index] = true, modifier.name
	end
	fields_of(place)
	place.arena:remove_monsters()
	place.fight = fight
	for _, member in ipairs(group) do
		come_in(fight, member, table.concat(names, ", "))
	end
	log.info(("%s in the Tibiadrome of %s from wave %d"):format(words.amount(#group, "player"), place.name, fight.wave))
	prepare(fight)
	fight.timer = after(1000, tick, fight)
	return true
end

------------------------------------------------------------------ the building

local function show_board(player)
	local rotation, left = drome.rotation(), drome.time_left()
	local lines = {
		("Tibiadrome - rotation #%d"):format(rotation),
		("Next rotation in %s, %s."):format(words.amount(math.floor(left / 86400), "day"), words.amount(math.floor(left % 86400 / 3600), "hour")),
		"\nModifiers:",
	}
	for _, modifier in ipairs(drome.active()) do
		lines[#lines + 1] = modifier.name .. ": " .. modifier.about
	end
	lines[#lines + 1] = "\nLeaderboard:"
	local scores = drome.scores(rotation)
	if #scores == 0 then
		lines[#lines + 1] = "Nobody has beaten a wave yet."
	end
	for rank = 1, math.min(MOST_ON_BOARD, #scores) do
		lines[#lines + 1] = ("%d. %s - drome level %d"):format(rank, scores[rank].name, scores[rank].level)
	end
	lines[#lines + 1] = ("\nYour drome level: %d. Your starting level: %d."):format(drome.level(player), drome.start_level(player))
	player:show_notice(table.concat(lines, "\n"))
end

local function find(at, kinds)
	local tile = world.tile(at)
	for _, kind in ipairs(kinds) do
		local item = tile and tile:item(kind)
		if item then
			return item
		end
	end
end

for _, place in ipairs(DROMES) do
	place.hall = world.region({ areas = { place.hall } })
	place.arena = world.region({ areas = { place.arena }, keeps_monsters = true })

	place.arena:on_leave(function(creature)
		local who = creature:is_player() and creature:character()
		if who and fighting[who] then
			after(0, function()
				if creature:exists() and fighting[who] and not place.arena:contains(creature:position()) then
					leave(creature, "left")
				end
			end)
		end
	end)

	on.use({
		position = place.lever,
		run = function(use)
			if use.item:type() ~= LEVERS[1] and use.item:type() ~= LEVERS[2] then
				return false
			elseif start(use.player, place) then
				use.item:become(use.item:type() == LEVERS[1] and LEVERS[2] or LEVERS[1])
			end
		end,
	})

	on.use({
		position = place.board,
		run = function(use)
			if use.item:type() ~= BOARD then
				return false
			end
			show_board(use.player)
		end,
	})

	on.step_in({
		position = place.flames,
		run = function(event)
			local player = event.creature
			if player:is_player() then
				player:teleport(place.before_flames)
				world.effect(place.before_flames, "teleport")
				player:message(("Use the lever to start a Tibiadrome fight. The leader of a party takes the whole party (up to %d players) that is in this room."):format(MOST_PLAYERS))
			end
		end,
	})
end

on.startup(function()
	for _, place in ipairs(DROMES) do
		-- The map has no lever, and its flames would lead into the arena.
		if not find(place.lever, LEVERS) and not world.create(LEVERS[1], 1, place.lever) then
			log.warn(("the Tibiadrome of %s has no lever"):format(place.name))
		end
		for _, at in ipairs(place.flames) do
			local flame = find(at, { FLAME })
			if flame then
				flame:lead_to(world.position(0, 0, 0))
			end
		end
		if not world.npc(unpack(place.keeper)) then
			log.warn(("the Tibiadrome of %s has no keeper"):format(place.name))
		end
	end
	drome.check()
end)

on.every(60, function() drome.check() end)

on.logout(function(player)
	leave(player, "left")
end)

on.login(function(player)
	-- The server went down in the middle of its fight.
	if drome.was_fighting(player) and not fighting[player:character()] then
		drome.set_fighting(player, false)
		for _, place in ipairs(DROMES) do
			if place.arena:contains(player:position()) then
				player:teleport(place.middle)
			end
		end
	end
	drome.settle(player)
end)

------------------------------------------------------------------ for the staff

local actions = {}

function actions.info(player)
	local names = {}
	for index, modifier in ipairs(drome.active()) do
		names[index] = modifier.key
	end
	return ("Rotation #%d, modifiers %s. Drome level %d, starting level %d, points %d, wait %d s."):format(
		drome.rotation(), table.concat(names, ", "), drome.level(player), drome.start_level(player), drome.points(player), drome.wait_left(player)
	)
end

function actions.close()
	return ("Tibiadrome rotation #%d closed. Current rotation: #%d."):format(drome.end_rotation(), drome.rotation())
end

function actions.reset(player)
	drome.start_wait(player, 0)
	return "You can enter the Tibiadrome again."
end

function actions.start(player, value)
	drome.set_start_level(player, math.floor(math.min(1000, tonumber(value) or 0)))
	return ("Starting level set to %d."):format(drome.start_level(player))
end

function actions.points(player, value)
	drome.add_points(player, math.floor(math.min(1000000, tonumber(value) or 0)))
	return ("You have %d drome points."):format(drome.points(player))
end

function actions.mods(player, value)
	local keys = {}
	for key in value:gmatch("[^%s]+") do
		keys[#keys + 1] = key:lower()
	end
	drome.choose_modifiers(keys)
	return actions.info(player)
end

on.say({
	words = "/drome",
	access = "god",
	about = "Tests the Tibiadrome: info, close, reset, start <level>, points <amount> or mods <names>.",
	run = function(player, given)
		local action, value = (given.text or ""):match("^%s*(%a*)%s*(.-)%s*$")
		local run = actions[action:lower()]
		if not run and action ~= "" then
			return player:refuse("Use info, close, reset, start <level>, points <amount> or mods <names>.")
		end
		player:message((run or actions.info)(player, value))
	end,
})
