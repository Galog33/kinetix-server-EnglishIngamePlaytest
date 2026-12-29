-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What players and the staff say to have something done. A command tells what
-- it takes, and only runs with that already read and checked:
--
--     on.say({
--         words = "/kick",
--         access = "gamemaster",
--         about = "Sends a player out of the game.",
--         takes = { { "target", "player", below = true } },
--         run = function(player, given)
--             given.target:send_away()
--         end,
--     })
--
-- The engine keeps note of every command that only the staff has.
local kinetix = ...
local native, environment = kinetix.native, kinetix.environment

local ACCESS = { player = 1, tutor = 2, ["senior tutor"] = 3, gamemaster = 4, ["community manager"] = 5, god = 6 }
local SURE = 2 ^ 53 -- whole numbers are exact up to here

-- In the order they were written.
local commands = {}
kinetix.commands = commands

-- Who is not in the game, and monsters by their name, are found by the bridge.
function kinetix.hooks.with_names(_, run)
	run()
end
function kinetix.hooks.whom() end
function kinetix.hooks.creature_named() end

local function fail(text, ...)
	error(text:format(...), 3)
end

--------------------------------------------------------- what a command takes

-- Each reads one part and returns what it is, or nothing and why not.
local read = {}

function read.text(_, text, told)
	if told.longest and #text > told.longest then
		return nil, ("The %s may have up to %d letters."):format(told.shown, told.longest)
	end
	return text
end

function read.number(_, text, told)
	-- Only digits: "1e9", "0x10", "inf" and "nan" are numbers to Lua.
	local value = text:match("^[+-]?%d+$") and tonumber(text)
	if not value or value < told.least or value > told.most then
		if told.most == SURE then
			return nil, ("The %s must be a whole number, %d or more."):format(told.shown, told.least)
		end
		return nil, ("The %s must be a whole number from %d to %d."):format(told.shown, told.least, told.most)
	end
	return value
end

function read.choice(_, text, told)
	text = text:lower()
	for _, choice in ipairs(told.of) do
		if choice:lower() == text then
			return choice
		end
	end
	return nil, ("The %s must be one of: %s."):format(told.shown, table.concat(told.of, ", "))
end

-- Those of the staff do not decide about each other.
local function is_above(player, target)
	return target ~= player and target:is_player() and target:rank() >= player:rank()
end

local ABOVE = "You cannot do this to someone of your rank or above."

function read.player(player, text, told)
	local target = native.player_named(text)
	if not target then
		return nil, "A player with this name is not online."
	elseif told.below and is_above(player, target) then
		return nil, ABOVE
	end
	return target
end

-- A player, a monster or an NPC.
function read.creature(player, text, told)
	local target = native.player_named(text) or kinetix.hooks.creature_named(player, text)
	if not target then
		return nil, "There is no creature with this name."
	elseif told.below and is_above(player, target) then
		return nil, ABOVE
	end
	return target
end

-- Someone who may be away: { character, name, vocation }. The command stops
-- here until the database tells, and then starts again.
function read.character(_, text)
	local found = kinetix.hooks.whom(text)
	if not found then
		return nil, "A character with this name does not exist."
	end
	return found
end

function read.item(_, text)
	local kind = text:match("^%d+$") and tonumber(text) or native.type_named(text)
	if not kind or kind > 65535 or kind < 100 or not native.type(kind, "name") then
		return nil, "There is no such item."
	end
	return kind
end

function read.monster(_, text)
	local name = native.monster_kind(text, "name")
	if not name then
		return nil, "There is no such monster."
	end
	return name
end

-- "100, 200, 7", also as scripts write it.
function read.position(_, text)
	local x, y, z = text:match("^[^%d-]*(%d+)[^%d-]+(%d+)[^%d-]+(%d+)[^%d]*$")
	x, y, z = tonumber(x), tonumber(y), tonumber(z)
	if not x or x > 65535 or y > 65535 or z > 15 then
		return nil, "A position is written like this: 100, 200, 7."
	end
	return kinetix.position(x, y, z)
end

-- Parts between commas each one spans.
local SPANS = { position = 3 }

local options = {
	optional = "boolean", otherwise = true, below = "boolean", least = "number", most = "number", of = "table",
	longest = "number", word = "string",
}

local function prepared(takes)
	local list = {}
	for index, it in ipairs(takes) do
		local name, kind = it[1], it[2]
		if type(name) ~= "string" or not read[kind] then
			fail("on.say: what it takes is written { \"name\", \"kind\" }, not { %s, %s }", tostring(name), tostring(kind))
		elseif name == "word" or name == "text" then
			fail("on.say: '%s' is what was said, take another name", name)
		end
		local told = { name = name, kind = kind, shown = name:gsub("_", " ") }
		for option, value in pairs(it) do
			if type(option) == "string" then
				if not options[option] or options[option] ~= true and type(value) ~= options[option] then
					fail("on.say: '%s' has no such option '%s'", name, option)
				end
				told[option] = value
			end
		end
		told.optional = told.optional or told.otherwise ~= nil
		if kind == "number" then
			told.least, told.most = told.least or 0, told.most or SURE
		elseif kind == "choice" and not told.of then
			fail("on.say: '%s' needs the choices in 'of'", name)
		end
		if list[index - 1] and list[index - 1].optional and not told.optional then
			fail("on.say: '%s' comes after something that may be left out", name)
		end
		list[index] = told
	end
	return list
end

-- "/ban name, days, [reason]"
local function usage_of(word, takes)
	local parts = {}
	for index, told in ipairs(takes or {}) do
		local shown = told.kind == "choice" and table.concat(told.of, "|") or told.kind == "position" and "x, y, z" or told.shown
		shown = told.word and shown .. "|" .. told.word or shown
		parts[index] = told.optional and "[" .. shown .. "]" or shown
	end
	return word .. (#parts > 0 and " " or "") .. table.concat(parts, ", ")
end

local function trimmed(text)
	return text:match("^%s*(.-)%s*$")
end

-- Splits by commas. What is left over belongs to a text that comes last.
local function split(text, takes)
	local parts = {}
	for index, told in ipairs(takes) do
		if text == nil then
			break
		end
		local ends, from = nil, 1
		if not (index == #takes and (told.kind == "text" or told.kind == "position")) then
			for _ = 1, SPANS[told.kind] or 1 do
				ends = text:find(",", from, true)
				from = (ends or 0) + 1
				if not ends then
					break
				end
			end
		end
		parts[index] = trimmed(ends and text:sub(1, ends - 1) or text)
		text = ends and text:sub(ends + 1)
	end
	return parts, text ~= nil and trimmed(text) ~= ""
end

-- What a player said to a command, or nothing and what to answer.
local function understood(player, word, text, takes)
	local given = { word = word, text = text }
	if not takes then
		return given
	end
	local parts, is_too_much = split(text, takes)
	if is_too_much then
		return nil, "Use: " .. usage_of(word, takes)
	end
	for index, told in ipairs(takes) do
		local part = parts[index]
		if part and part ~= "" then
			local value, reason
			if told.word and part:lower() == told.word then
				value = told.word
			else
				value, reason = read[told.kind](player, part, told)
			end
			if value == nil then
				return nil, reason
			end
			given[told.name] = value
		elseif told.otherwise == "oneself" then
			given[told.name] = player
		elseif told.otherwise ~= nil then
			given[told.name] = told.otherwise
		elseif not told.optional then
			return nil, "Use: " .. usage_of(word, takes)
		end
	end
	return given
end

---------------------------------------------------------------------- commands

local known = { words = true, access = true, about = true, takes = true, run = true }

-- `access` is the lowest rank that has it; without one, everyone does. To
-- others the command does not even exist. `about` is what "!commands" tells.
--
-- Kinds in `takes`: "text", "number" (`least`, `most`), "choice" (`of`),
-- "player", "creature", "character", "item", "monster" and "position". Any may
-- be `optional`, or have in `otherwise` what it is when left out; for a player,
-- "oneself". With `below`, nobody of the same rank or above. With `word`, that
-- word may be said instead, and is what is given. Without `takes`,
-- whatever comes after the word is in `given.text`.
function environment.on.say(told)
	if type(told) ~= "table" or type(told.run) ~= "function" then
		fail("on.say needs a table with a function in 'run'")
	end
	for option in pairs(told) do
		if not known[option] then
			fail("on.say has no option '%s'", tostring(option))
		end
	end
	local access = ACCESS[told.access or "player"] or fail("on.say: there is no rank '%s'", tostring(told.access))
	local takes = told.takes and prepared(told.takes)
	local run = told.run
	local number = kinetix.keep(function(player, word, text)
		kinetix.hooks.with_names(player, function()
			local given, reason = understood(player, word, text, takes)
			if not given then
				return player:refuse(reason)
			end
			return run(player, given)
		end)
	end, run)
	local words = type(told.words) == "table" and told.words or { told.words }
	for _, word in ipairs(words) do
		if type(word) ~= "string" or word:find("%s") or not native.answer_word(word, number, access) then
			fail("on.say: another script answers for '%s'", tostring(word))
		end
	end
	commands[#commands + 1] = {
		usage = usage_of(table.concat(words, " or "), takes), about = told.about, access = access, number = number,
	}
end
