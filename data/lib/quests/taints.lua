-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What bosses leave on those who defeat them, until the last one falls: each
-- taint makes the places of the quest worse and what is won there better. The
-- Soul War and the Rotten Blood have one of these each:
--
--     local goshnar = taints.new({
--         key = "soul_war",              -- by which it is kept
--         icon = "goshnar",              -- as in player:show_taint
--         bosses = { "Goshnar's Malice", ... },
--         wait = 14 * 86400,             -- seconds until an NPC may end them
--         places = { { name = "inferno", areas = { ... }, without = { ... } }, ... },
--         shows = function(level, final) return level end,
--         blight = function(player, level, final) return { harm = 15, ... } end,
--     })
--
-- `blight` gives what player:set_blight takes, or nothing, for someone inside.
-- A script may also set, on what this returns:
--
-- changes(player, place, level, final)  as someone gets in or out, or has more
--                                       or less of them; no place outside
-- won(player)                           for who defeated the last boss
-- place.born(monster, place)            for each monster that appears there
-- felt(player, place)                   how many of them it feels there, and
--                                       whether the final one: its own, if not
--                                       told otherwise
local taints = {}

local LOST_AT_ONCE = 2 -- how many bosses a team loses as the last one wins
local LOOKS_EVERY, LEAPS_EVERY = 1, 2 -- seconds between two rounds, and two leaps
local EVERYWHERE = 65535

local Taints = {}

function taints.new(given)
	local self = given
	for name, run in pairs(Taints) do
		self[name] = run
	end
	self.inside = {} -- by number of the player: { player, place }
	self.rounds, self.round = {}, 0
	for _, place in ipairs(self.places) do
		place.region = world.region({ areas = place.areas, without = place.without })
		place.region:on_enter(function(creature)
			if creature:is_player() then
				self.inside[creature:number()] = { player = creature, place = place }
				self:refresh(creature)
			elseif place.born and creature:is_monster() then
				place.born(creature, place)
			end
		end)
		place.region:on_leave(function(creature)
			local entry = creature:is_player() and self.inside[creature:number()]
			if entry and entry.place == place then
				self.inside[creature:number()] = nil
				self:refresh(creature)
			end
		end)
	end
	on.login(function(player)
		self:settle(player)
		self:refresh(player)
	end)
	on.every(LOOKS_EVERY, function() self:look() end)
	return self
end

--------------------------------------------------------------- who has what

function Taints:state(player)
	return player:data(self.key .. ".taints") or { bosses = {} }
end

function Taints:keep(player, state)
	state.changed = time()
	player:set_data(self.key .. ".taints", state)
	self:refresh(player)
end

-- How many it has, and whether also the final one.
function Taints:level(player)
	local state = self:state(player)
	return #state.bosses, state.final == true
end

-- The same, as it feels them where it is.
function Taints:feels(player)
	local place = self:place_of(player)
	if place and self.felt then
		return self.felt(player, place)
	end
	return self:level(player)
end

function Taints:has(player, boss)
	for _, name in ipairs(self:state(player).bosses) do
		if name == boss then
			return true
		end
	end
	return false
end

function Taints:give(player, boss)
	if not self:has(player, boss) then
		local state = self:state(player)
		state.bosses[#state.bosses + 1] = boss
		self:keep(player, state)
	end
end

-- Ends them, and with `final` also the last one.
function Taints:clear(player, final)
	local state = self:state(player)
	if #state.bosses > 0 or final and state.final then
		self:keep(player, { bosses = {}, final = not final and state.final or nil })
	end
end

function Taints:lose(player, bosses)
	local state, left = self:state(player), {}
	for _, name in ipairs(state.bosses) do
		if name ~= bosses[1] and name ~= bosses[2] then
			left[#left + 1] = name
		end
	end
	if #left < #state.bosses then
		state.bosses = left
		self:keep(player, state)
	end
end

-- Seconds until an NPC may end them.
function Taints:wait_left(player)
	return math.max(0, (self:state(player).changed or 0) + self.wait - time())
end

-- The least that someone of the party has: 0 if one of them has none.
function Taints:party_level(player)
	local least = self:level(player)
	for _, member in ipairs(player:party(EVERYWHERE)) do
		least = math.min(least, (self:level(member)))
	end
	return least
end

------------------------------------------------------------ the last fight

-- Who fought the last boss may be dead or away as that ends.
function Taints:owed(name)
	return self.key .. ".owes." .. name:lower()
end

-- For everyone of a team, by their names: `ends` is { won = true } or
-- { lost = { boss, boss } }.
function Taints:finish(team, ends)
	for name in pairs(team) do
		world.set_data(self:owed(name), ends)
		local player = world.player_named(name)
		if player then
			self:settle(player)
		end
	end
end

function Taints:settle(player)
	local ends = world.data(self:owed(player:name()))
	if not ends then
		return
	end
	world.set_data(self:owed(player:name()), nil)
	if ends.lost then
		self:lose(player, ends.lost)
	else
		self:clear(player)
		if self.won then
			self.won(player)
		end
	end
end

-- The last boss was not defeated: the same two bosses are lost for them all.
function Taints:fail(team)
	local left, lost = { unpack(self.bosses) }, {}
	for number = 1, LOST_AT_ONCE do
		lost[number] = table.remove(left, math.random(#left))
	end
	self:finish(team, { lost = lost })
end

-- Whether someone of the team of a room counts for what it defeats: whoever
-- hurt the boss, and whoever fell in the fight.
function Taints:fighters(room)
	local hurt, found = {}, {}
	for _, player in ipairs(room.fight.boss:hurt_by()) do
		hurt[player:name()] = true
	end
	for name in pairs(room.fight.team) do
		local player = world.player_named(name)
		if hurt[name] or not player or not room.region:contains(player:position()) then
			found[name] = true
		end
	end
	return found
end

---------------------------------------------------------------- in the places

-- Where a player is, of the places of the quest.
function Taints:place_of(player)
	local entry = self.inside[player:number()]
	return entry and entry.place
end

function Taints:refresh(player)
	local level, final = self:feels(player)
	player:show_taint(self.icon, self.shows(level, final))
	local place = self:place_of(player)
	player:set_blight(place and self.blight(player, level, final) or nil)
	if self.changes then
		self.changes(player, place, level, final)
	end
end

-- Runs run(place, players) every so many seconds, for each place with players.
function Taints:every(seconds, run)
	table.insert(self.rounds, { every = math.ceil(seconds / LOOKS_EVERY), run = run })
end

local PARTY_EVERY = 10 -- rounds between two looks at who is in the party

function Taints:look()
	if not next(self.inside) then
		return
	end
	self.round = self.round + 1
	local by_place = {}
	for number, entry in pairs(self.inside) do
		if not entry.player:exists() then
			self.inside[number] = nil
		else
			by_place[entry.place] = by_place[entry.place] or {}
			table.insert(by_place[entry.place], entry.player)
			if self.round % PARTY_EVERY == 0 then
				self:refresh(entry.player)
			end
		end
	end
	for _, it in ipairs(self.rounds) do
		if self.round % it.every == 0 then
			for place, players in pairs(by_place) do
				it.run(place, players)
			end
		end
	end
end

---------------------------------------------------------- monsters that leap

local MAGIC_WALLS = { 2128, 2129, 10181 }
local SEES_WITHIN = 9 -- tiles, a little beyond the window of the game
local WARNS_FOR, SPARED_FOR = 2, 10 -- seconds

local function is_walled(at)
	local tile = world.tile(at)
	for _, kind in ipairs(MAGIC_WALLS) do
		if tile and tile:item(kind) then
			return true
		end
	end
	return false
end

local function reaches(one, other)
	local far = one:position():distance(other:position())
	return far ~= nil and far <= SEES_WITHIN and far or nil
end

-- Of these players, the one farthest from a monster that no other has chosen
-- lately.
function Taints:farthest(monster, players, spared)
	local best, most
	for _, player in ipairs(players) do
		local far = player:exists() and (spared[player:number()] or 0) <= self.round and reaches(monster, player)
		if far and far > 1 and (not best or far > most) then
			best, most = player, far
		end
	end
	return best
end

-- Every two seconds, each monster near these players may choose one of them.
-- Two seconds after it was seen on both, run(monster, at, place, player) follows. A
-- magic wall where the player stood by then stops it.
--
-- given: chance(player) in percent, may(monster, place), chosen(monster, place)
-- as it is warned of, effect(place), only_on_player if the effect is not seen
-- on the monster too, run
function Taints:leaps(given)
	local spared = {}
	self:every(LEAPS_EVERY, function(place, players)
		local tainted, seen = {}, {}
		for _, player in ipairs(players) do
			if given.chance(player) > 0 then
				tainted[#tainted + 1] = player
			end
		end
		for _, near in ipairs(tainted) do
			for _, monster in ipairs(world.around(near:position(), SEES_WITHIN)) do
				local number = monster:number()
				if number and not seen[number] and monster:is_monster() and not monster:master() and given.may(monster, place) then
					seen[number] = true
					local player = self:farthest(monster, tainted, spared)
					if player and math.random() * 100 < given.chance(player) then
						spared[player:number()] = self.round + SPARED_FOR / LOOKS_EVERY
						local at, effect = player:position(), given.effect(place)
						if not given.only_on_player then
							world.effect(monster:position(), effect)
						end
						world.effect(at, effect)
						if given.chosen then
							given.chosen(monster, place)
						end
						after(WARNS_FOR * 1000, function()
							if monster:exists() and player:exists() and self:place_of(player) == place and not is_walled(at) then
								given.run(monster, at, place, player)
							end
						end)
					end
				end
			end
		end
	end)
end

return taints
