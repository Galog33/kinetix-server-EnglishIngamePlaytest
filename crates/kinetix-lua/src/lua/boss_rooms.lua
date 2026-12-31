-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Rooms of bosses, where a lever takes a team: who may go, the boss and what
-- comes with it, and the time to win, to leave and to come back. Part of what
-- scripts have as they load.
local kinetix = ...
local native = kinetix.native
local world, on = kinetix.members.world, kinetix.environment.on

local STAFF = 4 -- the least rank that no rule holds back
local TIME_AFTER = 60 -- seconds to leave once the boss fell

local rooms = {} -- in the order they were made
local by_region = {} -- by number of the region
local fought = {} -- those with a fight going on, as keys
local offers = {} -- what each leader is asked, by number of the player
kinetix.boss_rooms = rooms

local known = {
	boss = 1, name = 1, at = 1, brings = 1, monsters = 1, ends_with = 1,
	lever = 1, action_id = 1, unique_id = 1, places = 1, arrives = 1, scatters = 1,
	area = 1, areas = 1, region = 1, exit = 1, portal = 1, alone = 1, door = 1, key = 1, lock = 1,
	level = 1, least = 1, may = 1, team_may = 1, wait = 1, time = 1, time_after = 1, difficulty = 1, closed = 1,
	began = 1, fell = 1, ended = 1, copies = 1,
}

-- A room with one of these only has copies if it says so with `copies`.
local own_ways = { "brings", "region", "door", "alone", "key", "began", "fell", "ended" }

local Room = {}
Room.__index = Room

---------------------------------------------------------------------- helpers

local function run_safely(what, run, ...)
	local ok, answer = pcall(run, ...)
	if ok then
		return answer
	end
	native.log("error", ("script error in %s: %s"):format(what, tostring(answer)))
end

local function plural(amount, unit)
	return ("%d %s%s"):format(amount, unit, amount > 1 and "s" or "")
end

-- "2 days, 1 hour and 5 seconds".
function kinetix.in_words(seconds)
	local words = {}
	for _, unit in ipairs({ { 86400, "day" }, { 3600, "hour" }, { 60, "minute" }, { 1, "second" } }) do
		local amount = math.floor(seconds / unit[1])
		seconds = seconds % unit[1]
		if amount > 0 then
			words[#words + 1] = plural(amount, unit[2])
		end
	end
	if #words == 0 then
		return "0 seconds"
	end
	local last = table.remove(words)
	return #words > 0 and table.concat(words, ", ") .. " and " .. last or last
end

world.in_words = kinetix.in_words

-- Every place from one corner to the other, row by row.
function world.between(one, other)
	local places = {}
	local across, down = one.x <= other.x and 1 or -1, one.y <= other.y and 1 or -1
	for y = one.y, other.y, down do
		for x = one.x, other.x, across do
			places[#places + 1] = world.position(x, y, one.z)
		end
	end
	return places
end

local function is_place(value)
	return type(value) == "table" and value.x ~= nil
end

local function vanish(numbers)
	for number in pairs(numbers) do
		local monster = native.numbered(number)
		if monster and native.monster_key(monster) then
			monster:vanish()
		end
	end
end

---------------------------------------------------------------------- the room

-- world.boss_room({
--     boss = "Ghulosh", at = position,
--     lever = position, places = world.between(one, other), arrives = position,
--     area = { west, north, east, south, floor }, exit = position,
--     level = 250, wait = 20 * 3600,
-- })
--
-- The README of `scripts/fights` tells of every option.
function world.boss_room(given)
	for option in pairs(given) do
		if not known[option] then
			error(("a room of a boss has no option '%s'"):format(tostring(option)), 2)
		end
	end
	if (given.key == nil) ~= (given.lock == nil) then
		error("a 'key' of a room goes with the place of its 'lock'", 2)
	elseif given.alone then
		given.places = { given.alone }
	elseif given.door then
		given.places = {}
	end
	for _, option in ipairs({ "places", "arrives", "exit" }) do
		if given[option] == nil then
			error(("a room of a boss needs '%s'"):format(option), 2)
		end
	end
	if (given.boss == nil) == (given.name == nil) then
		error("a room needs a 'boss' or, if none is there, a 'name'", 2)
	end
	local room = setmetatable({ given = given }, Room)
	for option, value in pairs(given) do
		room[option] = value
	end
	-- Without a boss there is nothing to wait for again.
	room.boss, room.name = given.boss or given.name, nil
	room.trial, room.wait = given.boss == nil, given.wait or given.boss == nil and 0 or nil
	room.level, room.least = given.level or 0, given.least or 1
	room.time_after = given.time_after or TIME_AFTER
	room.region = given.region or world.region({ areas = given.areas or { given.area }, bars_servants = true })
	native.region_rule(room.region.number, "bars_servants", true)
	room.brought = {}
	if is_place(room.arrives) then
		room.arrives = { room.arrives }
	end
	room.shared = room.scatters or given.door ~= nil or #room.arrives == 1
	for place = 1, room.shared and #room.arrives or #room.places do
		local to = room.arrives[place]
		if not to or not room.region:contains(to) then
			error(("the place %d of the room leads out of it"):format(place), 2)
		end
	end

	if given.door then
		on.step_in({
			position = given.door.at,
			run = function(step)
				if room.door_open and step.creature:is_player() then
					room:enter(step.creature, step.from)
				end
			end,
		})
	elseif given.alone then
		on.step_in({
			position = given.alone,
			run = function(step)
				local player = step.creature
				if player:is_player() then
					room:pull(player)
					if player:position() == given.alone then
						player:teleport(step.from)
					end
				end
			end,
		})
	elseif given.key then
		on.use({
			type = given.key,
			run = function(use)
				if use.at ~= given.lock then
					return false
				end
				room:unlock(use.player, use.item)
			end,
		})
	else
		on.use({
			position = given.lever, action_id = given.action_id, unique_id = given.unique_id,
			run = function(use) return room:pull(use.player) end,
		})
	end
	if given.portal then
		native.way_out_of_room(given.portal.x, given.portal.y, given.portal.z)
		on.step_in({
			position = given.portal,
			run = function(step)
				if step.creature:is_player() then
					step.creature:teleport(room.exit)
					world.effect(room.exit, "teleport")
				end
			end,
		})
	end
	rooms[#rooms + 1] = room
	by_region[room.region.number] = room
	return room
end

-- The room of a boss, by its name.
function world.boss_room_of(boss)
	for _, room in ipairs(rooms) do
		if room:name():lower() == boss:lower() then
			return room
		end
	end
end

function world.boss_rooms()
	return { unpack(rooms) }
end

-- The boss of now, as it may change with the day.
function Room:name()
	return type(self.boss) == "function" and self.boss() or self.boss
end

-- The name that players see, as some bosses have one for each of their forms.
function Room:title()
	local name = self:name()
	return native.monster_kind(name, "name") or name
end

-- By name in small letters, those whose end is that of the fight.
function Room:last_ones()
	local last, ones = self.ends_with or self:name(), {}
	for _, name in ipairs(type(last) == "table" and last or { last }) do
		ones[name:lower()] = true
	end
	return ones
end

-- Who stands before the lever, and where each one goes. With `scatters` that
-- is drawn: two only go to the same place once every other one is taken.
function Room:team()
	local team, arrivals, free = {}, {}, {}
	for index, place in ipairs(self.places) do
		local tile = world.tile(place)
		for _, creature in ipairs(tile and tile:creatures() or {}) do
			if creature:is_player() then
				team[#team + 1] = creature
				if #free == 0 then
					free = { unpack(self.arrives) }
				end
				arrivals[#arrivals + 1] = self.shared and table.remove(free, math.random(#free)) or self.arrives[index]
				break
			end
		end
	end
	return team, arrivals
end

-- Brings a monster that leaves with the fight, wherever it is by then.
function Room:bring(name, at)
	at = self:here(at)
	local monster = world.monster(name, at)
	-- What it stepped on may have taken it away already.
	if monster and monster:exists() then
		self.brought[monster:number()] = true
	elseif monster then
		return nil
	else
		native.log("warn", ("no %s could come to the room of %s"):format(name, self:name()))
	end
	return monster
end

-- Runs something later, if the same fight still goes on.
function Room:later(seconds, run)
	local fight = self.fight
	return kinetix.after(math.floor(seconds * 1000), function()
		if self.fight == fight and fight then
			run()
		end
	end)
end

-- Runs something every so many seconds for as long as the fight goes on.
function Room:every(seconds, run)
	self:later(seconds, function()
		if not self.fight.won then
			self:every(seconds, run)
			run()
		end
	end)
end

-- Everyone goes out in that many seconds, whatever was left before.
function Room:leaves_in(seconds)
	if self.timer then
		kinetix.cancel(self.timer)
	end
	self.timer = kinetix.after(seconds * 1000, function() self:empty() end)
end

function Room:clear()
	self.region:remove_monsters()
	vanish(self.brought)
	self.brought = {}
end

------------------------------------------------------------------- who may go

local function is_staff(player)
	return player:rank() >= STAFF
end

local function tell_all(team, text)
	for _, player in ipairs(team) do
		player:message(text)
		world.effect(player:position(), "poff")
	end
end

-- Whether one of them does not pass, once it was told why; so was the leader.
local function holds_back(leader, team, reason_of)
	local held = false
	for _, player in ipairs(team) do
		local reason, for_leader = reason_of(player)
		if reason then
			held = true
			player:message(reason)
			world.effect(player:position(), "poff")
			if player ~= leader then
				leader:message(for_leader or reason)
			end
		end
	end
	return held
end

function Room:refuses(leader, team)
	if #team < self.least then
		tell_all(team, ("You need %d qualified players for this challenge."):format(self.least))
		return true
	elseif self.team_may then
		local may, reason = self.team_may(team)
		if not may then
			tell_all(team, reason)
			return true
		end
	end
	return holds_back(leader, team, function(player)
		if player:level() < self.level and not is_staff(player) then
			return ("All players need to be level %d or higher."):format(self.level)
		elseif self.may then
			local may, reason = self.may(player)
			if not may then
				reason = reason or "You are not ready for this challenge."
				return reason, ("%s: %s"):format(player:name(), reason)
			end
		end
	end)
end

-- Whether someone fought it not long ago.
function Room:still_waits(leader, team)
	local name = self:name()
	return holds_back(leader, team, function(player)
		local wait = self.wait ~= 0 and not is_staff(player) and player:boss_wait_left(name) or 0
		if wait > 0 then
			local text = ("%s to face %s again!"):format(kinetix.in_words(wait), self:title())
			return "You have to wait " .. text, "A member in your team has to wait " .. text
		end
	end)
end

-- Whether someone fights in it. Staff that only watches does not count.
function Room:is_taken()
	for _, player in ipairs(self.region:players()) do
		if not is_staff(player) or self.fight and self.fight.team[player:name()] then
			return true
		end
	end
	return false
end

-- What pulling the lever does. With a difficulty, the first time only opens
-- the window where it is chosen.
--
-- Where the room may be copied, the leader is asked first: `copy` is what was
-- chosen, true for a copy and false for the common room.
function Room:pull(leader, level, copy)
	local asks = copy == nil and self.copied
	local team, arrivals = self:team()
	local takes_part = false
	for _, player in ipairs(team) do
		takes_part = takes_part or player == leader
	end
	if not takes_part then
		return false
	elseif self.closed then
		leader:message("The boss is temporarily disabled.")
	elseif not asks and not copy and self:is_taken() then
		leader:message(("There's already someone fighting with %s."):format(self:title()))
	elseif self:refuses(leader, team) then
		return true
	elseif self.difficulty and not level then
		kinetix.difficulty.ask(self, leader, team)
		if asks then
			self:offer(leader, true)
		end
	elseif self:still_waits(leader, team) then
		return true
	elseif asks then
		self:offer(leader)
	elseif copy then
		local room, reason = self:open_copy()
		if not room then
			leader:message(reason)
			return true
		end
		local _, places = room:team()
		room:begin(team, places, level)
		if not room.fight then
			room:empty()
		end
	else
		self:begin(team, arrivals, level)
	end
	return true
end

-- The same with a key, that breaks only if they go in.
function Room:unlock(leader, key)
	local before = self.fight
	if not self:pull(leader) then
		leader:message("You are not standing in the right place.")
	elseif self.fight and self.fight ~= before then
		key:remove(1)
	end
end

-------------------------------------------------------------------- the fight

-- The boss, or nothing if a script brings it in its own time.
function Room:call_boss()
	if self.brings then
		return self.brings(self)
	elseif self.at then
		return self:bring(self:name(), self.at)
	end
end

function Room:call_monsters()
	local monsters = self.monsters
	if type(monsters) == "function" then
		monsters = monsters(self)
	end
	for _, row in ipairs(monsters or {}) do
		for _, at in ipairs(is_place(row.at) and { row.at } or row.at) do
			if row.after then
				self:later(row.after, function() self:bring(row[1], at) end)
			else
				self:bring(row[1], at)
			end
		end
	end
end

function Room:begin(team, arrivals, level)
	self:finish(false)
	self:clear()
	local name = self:name()
	local fight = { team = {}, level = level, name = name, last = self:last_ones() }
	self.fight, fought[self] = fight, true
	-- Whatever appears from now on follows the difficulty.
	if level then
		native.region_trial(self.region.number, kinetix.difficulty.trial(level))
	end
	local boss = self:call_boss()
	if self.at and not boss then
		return self:finish(false)
	end
	if boss then
		fight.boss, fight.number = boss, boss:number()
		if level == 0 then
			native.set_barren(boss, true)
			native.set_counted(boss, false)
		end
	end
	self:call_monsters()
	local wait, time = kinetix.hooks.boss_times()
	wait, time = self.wait or wait, self.time or time
	for index, player in ipairs(team) do
		fight.team[player:name()] = true
		player:teleport(arrivals[index])
		world.effect(arrivals[index], "teleport")
		if wait > 0 then
			player:start_boss_wait(name, wait)
		end
		if level then
			-- ASSUMED(15.40): the words; the log only is said to tell the level.
			player:message(("The fight against %s starts on difficulty %d."):format(self:title(), level))
		end
	end
	if self.began then
		run_safely("a room of a boss", self.began, self, fight, team)
	end
	-- What a script ran may have ended it already.
	if self.fight == fight and not self.timer then
		self:leaves_in(time)
	end
end

-- Nobody fights in it any more.
function Room:finish(won)
	if self.timer then
		kinetix.cancel(self.timer)
		self.timer = nil
	end
	native.region_trial(self.region.number, nil, nil)
	local fight = self.fight
	self.fight, fought[self] = nil, nil
	if fight and self.ended then
		run_safely("a room of a boss", self.ended, self, won)
	end
end

-- Opens the door of a room that has one in place of a lever, and lets the fight
-- begin. For a few seconds anyone may go in. False while someone is there.
local DOORWAY = 1949

function Room:open()
	local door = self.door
	if self.closed or self.door_open or self:is_taken() then
		return false
	end
	self:begin({}, {})
	if not self.fight then
		return false
	end
	local tile = world.tile(door.at)
	local shut = door.shut and tile and tile:item(door.shut)
	if shut then
		shut:remove()
	end
	-- What is shut in no way of its own already leads somewhere.
	local way = door.shut and world.create(DOORWAY, 1, door.at)
	self.door_open = true
	kinetix.after(door.seconds * 1000, function()
		self.door_open = nil
		if way and way:exists() then
			way:remove()
		end
		if shut then
			world.create(door.shut, 1, door.at)
		end
		if self.fight and #self.region:players() == 0 then
			self:empty()
		end
	end)
	return true
end

-- Someone goes in by the door, or back to where they came from.
function Room:enter(player, from)
	local fight, team = self.fight, { player }
	if not fight or fight.won or self:refuses(player, team) or self:still_waits(player, team) then
		return player:teleport(from)
	end
	fight.team[player:name()] = true
	local to = self.arrives[math.random(#self.arrives)]
	player:teleport(to)
	world.effect(to, "teleport")
	local wait = self.wait or kinetix.hooks.boss_times()
	if wait > 0 then
		player:start_boss_wait(fight.name, wait)
	end
end

-- The time is over: everyone goes out.
function Room:empty()
	self:finish(self.fight ~= nil and self.fight.won == true)
	for _, player in ipairs(self.copy and native.players_in_copy(self.copy) or self.region:players()) do
		player:teleport(self.exit)
		world.effect(self.exit, "teleport")
	end
	self:clear()
	if self.copy then
		self:close_copy()
	end
end

---------------------------------------------------------------------- copies

local EMPTY_FOR = 60 -- seconds until a copy that nobody is in ends
local LOOKS_EVERY = 5
local ASKS_FOR = 30 -- seconds that a leader has to choose

-- What a copy has at a place of the room. In the room itself, and for a place
-- that is one of the copy already, the same place.
function Room:here(at)
	if not self.copy or not at then
		return at
	end
	local x, y, z = native.place_in_copy(self.copy, at.x, at.y, at.z)
	return x and world.position(x, y, z) or at
end

local function each_place(value, run)
	if is_place(value) then
		return run(value)
	end
	local list = {}
	for index, place in ipairs(value) do
		list[index] = run(place)
	end
	return list
end

-- Why a room that is in the zone of a boss has no copies.
local function why_not_copied(room)
	if not room.copies then
		if type(room.monsters) == "function" then
			return "its 'monsters' is a function"
		end
		for _, option in ipairs(own_ways) do
			if room.given[option] ~= nil then
				return ("it has '%s' and does not say `copies = true`"):format(option)
			end
		end
	end
	if room.given.region then
		return "it has a region of its own, and only 'area' or 'areas' can be copied"
	end
	local lost
	local function check(at)
		if native.boss_area(at.x, at.y, at.z) ~= room.ground then
			lost = lost or ("the place %d, %d, %d is not in its zone"):format(at.x, at.y, at.z)
		end
	end
	each_place(room.arrives, check)
	if room.at then
		check(room.at)
	end
	for _, row in ipairs(type(room.monsters) == "table" and room.monsters or {}) do
		each_place(row.at, check)
	end
	return lost
end

-- Rooms whose zone was painted as one of a boss have copies.
function kinetix.chart_boss_rooms()
	for _, room in ipairs(rooms) do
		local first = room.arrives[1]
		room.ground = native.boss_area(first.x, first.y, first.z)
		if room.ground and room.copies ~= false then
			local reason = why_not_copied(room)
			room.copied = not reason
			native.exit_of_area(room.ground, room.exit.x, room.exit.y, room.exit.z)
			if reason then
				native.log("warn", ("the room of %s has no instances: %s"):format(room:name(), reason))
			end
		end
	end
end
table.insert(kinetix.after_loading, kinetix.chart_boss_rooms)

-- A copy of the room, for one fight. Regions of those that ended are used
-- again, as a region never goes away.
function Room:open_copy()
	local number, reason = native.open_copy(self.ground)
	if not number then
		return nil, reason
	end
	self.spare = self.spare or {}
	local region = table.remove(self.spare) or world.region({ areas = {}, bars_servants = true })
	native.region_of_copy(region.number)
	local copy = setmetatable({}, Room)
	for option, value in pairs(self) do
		copy[option] = value
	end
	copy.copy, copy.origin, copy.region, copy.brought = number, self, region, {}
	copy.fight, copy.timer, copy.copied, copy.spare = nil, nil, nil, nil
	local function here(at) return copy:here(at) end
	for _, area in ipairs(self.given.areas or { self.given.area }) do
		local west, north, east, south, floor, last_floor = unpack(area)
		local one = here(world.position(west, north, floor))
		local other = here(world.position(east, south, last_floor or floor))
		native.region_mark(region.number, one.x, one.y, one.z, other.x, other.y, other.z, true)
	end
	copy.at = here(self.at)
	copy.arrives = each_place(self.arrives, here)
	if type(self.monsters) == "table" then
		copy.monsters = {}
		for index, row in ipairs(self.monsters) do
			copy.monsters[index] = { row[1], at = each_place(row.at, here), after = row.after }
		end
	end
	by_region[region.number] = copy
	copy:look(0)
	return copy
end

-- Ends a copy that everyone left before its time.
function Room:look(empty_for)
	local number = self.copy
	kinetix.after(LOOKS_EVERY * 1000, function()
		if self.copy ~= number then
			return
		elseif #native.players_in_copy(number) > 0 then
			return self:look(0)
		elseif empty_for + LOOKS_EVERY >= EMPTY_FOR then
			return self:empty()
		end
		self:look(empty_for + LOOKS_EVERY)
	end)
end

function Room:close_copy()
	if not native.close_copy(self.copy) then
		native.log("warn", ("an instance of the room of %s did not close"):format(self:name()))
	end
	by_region[self.region.number] = nil
	native.region_of_copy(self.region.number)
	table.insert(self.origin.spare, self.region)
	self.copy = nil
end

-- Asks the leader where to fight. With `difficulty` the answer is only kept
-- until the window of it is closed or starts the fight.
function Room:offer(leader, difficulty)
	local number = leader:number()
	local offer = { room = self, difficulty = difficulty, copy = false }
	offers[number] = offer
	local taken = self:is_taken() and "Someone is fighting there." or nil
	native.offer_rooms(leader, self:title(), taken, native.why_no_copy(self.ground), difficulty == true)
	if not difficulty then
		kinetix.after(ASKS_FOR * 1000, function()
			if offers[number] == offer then
				kinetix.end_room_offer(number)
			end
		end)
	end
end

-- Asks no more, and tells what the leader had chosen.
function kinetix.end_room_offer(number)
	local offer = offers[number]
	offers[number] = nil
	local player = offer and native.numbered(number)
	if player then
		native.offer_rooms(player)
	end
	return offer and offer.copy
end

function kinetix.hooks.room_choice(who, copy)
	kinetix.choose_room(who, copy)
end

-- What the leader answers: true for a copy, false for the common room, nothing
-- for neither. Tells whether there was a question.
function kinetix.choose_room(player, copy)
	local offer = offers[player:number()]
	if not offer then
		return false
	elseif offer.difficulty then
		offer.copy = copy == true
		return true
	end
	kinetix.end_room_offer(player:number())
	if copy ~= nil then
		offer.room:pull(player, nil, copy)
	end
	return true
end

function world.choose_boss_room(player, copy)
	return kinetix.choose_room(player, copy)
end

-- The room where a monster that just died ends a fight.
local function ended_by(who)
	local key = next(fought) and native.monster_key(who)
	if not key then
		return
	end
	local number = native.creature(who, "number")
	for room in pairs(fought) do
		local fight = room.fight
		if not fight.won then
			if fight.number == number and not room.ends_with then
				return room
			elseif fight.last[key:lower()] and not room.copy == not native.copy_of(who)
				and room.region:contains(world.position(native.creature_position(who))) then
				return room
			end
		end
	end
end

-- The difficulty a boss was fought at.
function kinetix.level_of_boss(who)
	local room = ended_by(who)
	return room and room.fight.level
end

function kinetix.boss_fell(who)
	local room = ended_by(who)
	if not room then
		return
	end
	local fight = room.fight
	fight.won = true
	native.region_trial(room.region.number, nil, nil)
	if fight.level then
		for name in pairs(fight.team) do
			local player = world.player_named(name)
			if player then
				kinetix.difficulty.won(player, fight.name, fight.level)
			end
		end
	end
	if room.fell then
		run_safely("a room of a boss", room.fell, room, room.region:players())
	end
	if room.time_after > 0 then
		local name = room:title()
		local title = name:lower():find("^the ") and name or "The " .. name
		local left = room.time_after > 60 and kinetix.in_words(room.time_after) or room.time_after .. " seconds"
		room.region:message(("%s has been defeated. You have %s to leave the room."):format(title, left))
		room:leaves_in(room.time_after)
	end
end

-- Whoever left the game inside of a room only comes back to it while the same
-- fight goes on.
on.login(function(player)
	if is_staff(player) then
		return
	end
	local at = player:position()
	local here
	for _, number in ipairs(native.regions_at(at.x, at.y, at.z)) do
		local room = by_region[number]
		-- In a copy it is in the room that it shows too.
		here = room and (room.copy or not here) and room or here
	end
	if here and not (here.fight and here.fight.team[player:name()]) then
		player:teleport(here.exit)
	end
end)

------------------------------------------------------------- what they leave

-- What scripts say of the bosses that leave something for everyone.
local spoils = {} -- by name of the boss, a list of { odds, times, run }
kinetix.spoils = spoils

-- What a boss leaves for each player who fought it: { monster = name or names,
-- odds = function(player, name), times = function(name), run = function(player,
-- name, items) }. `odds` answers how many times likelier some things are, such
-- as { [3043] = 2 }, `times` how many times likelier everything is, and `run`
-- gets the types of what the player found.
function on.spoils(given)
	for option in pairs(given) do
		if option ~= "monster" and option ~= "odds" and option ~= "times" and option ~= "run" then
			error(("on.spoils has no option '%s'"):format(tostring(option)), 2)
		end
	end
	if not given.monster or not (given.odds or given.times or given.run) then
		error("on.spoils needs a 'monster', and 'odds', 'times' or 'run'", 2)
	end
	for _, name in ipairs(type(given.monster) == "table" and given.monster or { given.monster }) do
		local key = name:lower()
		spoils[key] = spoils[key] or {}
		table.insert(spoils[key], given)
	end
end

--------------------------------------------------------------- what is written

-- What a script tells wrong is told as the server starts, and not as a team
-- pulls the lever.
function kinetix.check_boss_rooms()
	local function check(room, name)
		if not native.monster_kind(name, "name") then
			native.log("error", ("the room of %s: there is no monster '%s'"):format(room:name(), tostring(name)))
		end
	end
	for _, room in ipairs(rooms) do
		if not room.trial then
			check(room, room:name())
			for name in pairs(room:last_ones()) do
				check(room, name)
			end
		end
		for _, row in ipairs(type(room.monsters) == "table" and room.monsters or {}) do
			check(room, row[1])
		end
	end
end
table.insert(kinetix.after_loading, kinetix.check_boss_rooms)

-- What the bridge has more to say about.
function kinetix.hooks.boss_times()
	return 20 * 3600, 20 * 60
end
