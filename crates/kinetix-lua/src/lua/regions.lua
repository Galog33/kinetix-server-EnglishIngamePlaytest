-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Regions of the map, for rooms of bosses and arenas. Part of what scripts have
-- as they load.
local kinetix = ...
local native = kinetix.native
local world = kinetix.members.world

local STAFF = 4 -- the least rank of whom monsters do not see

local function needs_function(run, what)
	if type(run) ~= "function" then
		error(what .. " needs a function", 3)
	end
	return run
end

--------------------------------------------------------------------- regions

local Region = {}
Region.__index = Region
local regions = {} -- by number
kinetix.regions = regions

local rules = { bars_servants = true, keeps_monsters = true, bars_echoes = true }

local function mark(number, areas, inside)
	for _, area in ipairs(areas or {}) do
		local west, north, east, south, floor, last_floor = unpack(area)
		if not floor then
			error("an area is { west, north, east, south, floor }", 3)
		end
		native.region_mark(number, west, north, floor, east, south, last_floor or floor, inside)
	end
end

-- A part of the map: { areas = { { west, north, east, south, floor } } }, with
-- a sixth number for the last floor of several. What is in `without` is left
-- out. With `bars_servants` no summon of a player gets in, and with
-- `keeps_monsters` no monster walks out.
function world.region(given)
	local region = setmetatable({ number = native.region(), entered = {}, left = {} }, Region)
	for option, value in pairs(given) do
		if rules[option] then
			native.region_rule(region.number, option, value == true)
		elseif option ~= "areas" and option ~= "without" then
			error(("a region has no option '%s'"):format(tostring(option)), 2)
		end
	end
	mark(region.number, given.areas, true)
	mark(region.number, given.without, false)
	regions[region.number] = region
	return region
end

function Region:contains(at)
	for _, number in ipairs(native.regions_at(at.x, at.y, at.z)) do
		if number == self.number then
			return true
		end
	end
	return false
end

-- Its players, without those of the staff that monsters do not see.
function Region:players()
	local found = {}
	for _, creature in ipairs(native.region_creatures(self.number)) do
		if native.creature(creature, "character") and native.creature(creature, "rank") < STAFF then
			found[#found + 1] = creature
		end
	end
	return found
end

-- Its monsters, or only those with a name. Those that serve a player are not
-- counted.
function Region:monsters(name)
	name = name and name:lower()
	local found = {}
	for _, creature in ipairs(native.region_creatures(self.number)) do
		local key = native.monster_key(creature)
		local master = key and native.master_of(creature)
		if key and not (master and native.creature(master, "character")) and (not name or native.creature(creature, "name"):lower() == name) then
			found[#found + 1] = creature
		end
	end
	return found
end

function Region:remove_monsters()
	for _, monster in ipairs(self:monsters()) do
		monster:vanish()
	end
end

function Region:message(text, kind)
	for _, player in ipairs(self:players()) do
		player:message(text, kind)
	end
end

local function places(numbers)
	local list = {}
	for index = 1, #numbers, 3 do
		list[#list + 1] = world.position(numbers[index], numbers[index + 1], numbers[index + 2])
	end
	return list
end

-- Every tile of it that has a ground.
function Region:tiles()
	return places(native.region_tiles(self.number))
end

-- Places drawn for that many monsters, where one may stand.
function Region:places(amount)
	return places(native.region_monster_places(self.number, amount))
end

-- Changes who is born in it: `run(name, nth)` is asked for each place, with who
-- is born there by the map, in small letters, and how many of that name came
-- before. It answers with another name, with false for nobody, or with nothing
-- to leave the place as the map has it. Who no longer belongs there goes at once.
function Region:change_births(run)
	needs_function(run, "change_births")
	local numbers, now = native.region_births(self.number)
	self.births = self.births or {}
	local changed, wanted, seen = {}, {}, {}
	for index, number in ipairs(numbers) do
		local first = self.births[number] or now[index]
		self.births[number] = first
		seen[first] = (seen[first] or 0) + 1
		local name = run(first, seen[first])
		if name == nil then
			name = first
		elseif name and not native.monster_kind(name, "name") then
			error(("there is no monster '%s'"):format(tostring(name)), 2)
		end
		name = name and name:lower() or ""
		if name ~= now[index] then
			changed[#changed + 1], wanted[#wanted + 1] = number, name
		end
	end
	return native.change_births(changed, wanted)
end

-- Runs with each creature that comes in, or that went out.
function Region:on_enter(run)
	table.insert(self.entered, needs_function(run, "on_enter"))
end

function Region:on_leave(run)
	table.insert(self.left, needs_function(run, "on_leave"))
end
