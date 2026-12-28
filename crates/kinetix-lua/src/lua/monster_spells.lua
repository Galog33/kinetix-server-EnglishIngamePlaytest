-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The spells that only monsters cast, each told by a table. How much one hurts
-- is said by each monster, beside the name of the spell. What is written wrong
-- is an error as the server starts, with the file and the line.
local kinetix = ...

local checks = kinetix.checks
local whole, seconds, text, one_of, numbered = checks.whole, checks.seconds, checks.text, checks.one_of, checks.numbered
local described, yes_or_no, runs = checks.described, checks.yes_or_no, checks.runs

local made, taken = {}, {}

local MOST_HEALTH = 10000000
local MOST_SUMMONS = 20

---------------------------------------------------------------------- checking

-- One number, or the least and the most.
local function range(first, last, fraction)
	return function(value)
		if type(value) == "number" then
			value = { value, value }
		end
		local good = type(value) == "table" and #value == 2
		for _, number in ipairs(good and value or {}) do
			good = good and type(number) == "number" and number >= first and number <= last and (fraction or number % 1 == 0)
		end
		if good and value[1] <= value[2] then
			return value
		end
		return nil, ("a %snumber from %g to %g, or { least, most }"):format(fraction and "" or "whole ", first, last)
	end
end

-- Names of monsters, "player" or "monster", and how much health for each.
local function by_name(value)
	local wanted = "a table such as { player = { least, most }, [\"dragon egg\"] = 100 }"
	if type(value) ~= "table" or next(value) == nil then
		return nil, wanted
	end
	local told = {}
	for name, amount in pairs(value) do
		local good = type(name) == "string" and range(0, MOST_HEALTH)(amount)
		if not good then
			return nil, wanted
		end
		told[name:lower()] = good
	end
	return told
end

local function monsters(value)
	if type(value) == "string" then
		value = { value }
	end
	local good = type(value) == "table" and #value > 0
	for _, name in ipairs(good and value or {}) do
		good = good and text(name) ~= nil
	end
	if good then
		return value
	end
	return nil, "the name of a monster, or a list of them"
end

-- The two corners of a place on the map.
local function corners(value)
	local good = type(value) == "table" and #value == 2
	for _, corner in ipairs(good and value or {}) do
		good = good and type(corner) == "table" and whole(0, 65535)(corner.x) and whole(0, 65535)(corner.y) and whole(0, 15)(corner.z)
	end
	if good and value[1].x <= value[2].x and value[1].y <= value[2].y and value[1].z == value[2].z then
		return value
	end
	return nil, "two corners of a floor: { from, to }"
end

-- One text as it is cast, or two: the other as it strikes, after the delay.
local function words(value)
	if type(value) == "string" then
		value = { value }
	end
	if type(value) == "table" and text(value[1]) and (value[2] == nil or text(value[2])) and #value <= 2 then
		return value
	end
	return nil, "a text, or two: as it begins and as it strikes"
end

local reduced = { melee = true, distance = true, shielding = true, magic = true }
local vocations = { knight = true, paladin = true, sorcerer = true, druid = true, monk = true }

local function skill_list(value)
	local good = type(value) == "table" and #value > 0
	for _, name in ipairs(good and value or {}) do
		good = good and reduced[name]
	end
	return good and value or nil
end

-- A list for everybody, or one for each vocation.
local function skills(value)
	if skill_list(value) then
		return { everybody = value }
	end
	local good = type(value) == "table" and next(value) ~= nil
	for vocation, list in pairs(good and value or {}) do
		good = good and vocations[vocation] and skill_list(list)
	end
	if good then
		return value
	end
	return nil, "a list with some of: " .. checks.names_in(reduced) .. "; or one such list for each vocation"
end

local weakness = described({
	skills = skills, to = range(1, 99), by = whole(1, 100), lasts = seconds,
}, { to = true, by = true })

local function weakening(value)
	local told, wanted = weakness(value)
	if told and (told.to == nil) == (told.by == nil) then
		return nil, "a table with either 'to', what is left in percent, or 'by', how many points less"
	end
	return told, wanted
end

local growth = described({
	condition = numbered(checks.conditions, 39), every = seconds, first = range(1, 65535, true), grows = range(1, 3, true),
	times = range(1, 200),
})

-- As that of players, or what begins with `first` and hurts more each time.
local function over_time(value)
	if type(value) == "table" and value.first ~= nil then
		local told, wanted = growth(value)
		if told then
			told.grows = told.grows[1]
		end
		return told, wanted
	end
	return checks.over_time(value)
end

local summons = described({
	monster = monsters, most = whole(1, MOST_SUMMONS), count = whole(1, MOST_SUMMONS), near = whole(0, 10), within = corners,
	free = yes_or_no, saying = text,
}, { most = true, count = true, near = true, within = true, free = true, saying = true })

local function one_summoning(value)
	local told, wanted = summons(value)
	if told and not (told.most or told.count) then
		return nil, "a table with 'most', how many it has at once, or 'count', how many come each time"
	elseif told and told.near and told.within then
		return nil, "a table with either 'near' or 'within'"
	end
	return told, wanted
end

-- One table, or a list of them if not all come alike.
local function summoning(value)
	local list = type(value) == "table" and value[1] ~= nil and value or { value }
	local told = {}
	for index, one in ipairs(list) do
		local good, wanted = one_summoning(one)
		if not good then
			return nil, wanted
		end
		told[index] = good
	end
	return told
end

------------------------------------------------------------------ the options

-- What one blow does.
local blow = {
	area = checks.drawing, element = numbered(checks.elements, 13),
	effect = numbered(checks.effects, 65535), missile = numbered(checks.missiles, 65535), trail = numbered(checks.effects, 65535),
	damage = range(0, MOST_HEALTH), over_time = over_time, cures = numbered(checks.conditions, 39),
	slows = described({ by = range(0, 1, true), lasts = seconds }), weakens = weakening,
	roots = seconds, frightens = seconds, powerless = seconds, hexes = one_of({ lesser = true, intense = true, greater = true, worse = true }),
	chain = checks.chain, hurts = by_name, heals = by_name, reached = runs,
}

local function blow_table(value)
	local told, reason = checks.read(blow, value)
	if not told then
		return nil, "a table such as { area = ..., effect = ... }; in it " .. reason
	end
	return told
end

local function list_of_blows(value)
	if type(value) ~= "table" or #value == 0 then
		return nil, "a list of tables, each with what is different"
	end
	local list = {}
	for index, given in ipairs(value) do
		local told, wanted = blow_table(given)
		if not told then
			return nil, wanted
		end
		list[index] = told
	end
	return list
end

local options = {
	aim = one_of({ self = true, ahead = true, target = true }),
	either = list_of_blows, also = list_of_blows,
	says = words, shouts = words, delay = seconds, wait = seconds, summons = summoning, vanishes = yes_or_no, cast = runs,
}
for option, check in pairs(blow) do
	options[option] = check
end

local does = {
	"element", "effect", "cures", "over_time", "slows", "weakens", "roots", "frightens", "powerless", "hexes", "hurts", "heals", "reached",
	"either", "summons", "cast",
}

local function blow_mistake(told)
	if told.damage and not told.element then
		return "'damage' needs an 'element'"
	elseif told.chain and told.area then
		return "it has either a 'chain' or an 'area'"
	elseif told.over_time and told.over_time.first and told.weakens then
		return "it cannot both weaken and hurt more each time"
	end
end

local function read(given)
	if type(given) ~= "table" then
		return nil, "it needs a table that describes it"
	end
	local told, reason = checks.read(options, given)
	if not told then
		return nil, reason
	end
	local something = false
	for _, option in ipairs(does) do
		something = something or told[option] ~= nil
	end
	if not something then
		return nil, "it needs something to do: one of " .. table.concat(does, ", ")
	elseif told.trail and told.aim ~= "target" then
		return nil, "a 'trail' goes to a 'target'"
	elseif told.hexes == "worse" and told.aim ~= "target" then
		return nil, "what gets 'worse' needs a 'target'"
	elseif told.cast and (told.delay or told.either) then
		return nil, "what has 'cast' says there when and what it strikes"
	end
	reason = blow_mistake(told)
	for _, list in ipairs({ told.either or {}, told.also or {} }) do
		for _, other in ipairs(list) do
			reason = reason or blow_mistake(other)
		end
	end
	if reason then
		return nil, reason
	end
	told.aim = told.aim or "self"
	return told
end

function kinetix.environment.monster_spell(name, given)
	if not text(name) then
		error("a monster spell needs a name", 2)
	end
	local key = name:lower()
	local told, reason = read(given)
	if told and taken[key] then
		reason = "another monster spell already has this name"
	end
	if reason then
		error(("monster spell '%s': %s"):format(name, reason), 2)
	end
	taken[key], told.name = true, name
	made[#made + 1] = told
end

kinetix.monster_spells = made
