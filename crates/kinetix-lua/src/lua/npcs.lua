-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Kinds of NPC, each told by a table: how it looks, what it trades and what it
-- answers. What is left out is what most of them have. What is written wrong is
-- an error as the server starts, with the file and the line.
local kinetix = ...

local checks = kinetix.checks
local whole, seconds, text, one_of, numbered = checks.whole, checks.seconds, checks.text, checks.one_of, checks.numbered
local described, yes_or_no, runs = checks.described, checks.yes_or_no, checks.runs
local list_of, read, names_in = checks.list_of, checks.read, checks.names_in

local MOST_GOLD = 1000000000
local USUAL_WALK = 2 -- seconds between two steps, and how many squares away

local color, identity = whole(0, 255), whole(1, 65535)

-- What each does for a living, with the balloon the client draws over it.
local jobs = { normal = 1, trader = 2, banker = 2, sailor = 5, king = 1, queen = 1 }

---------------------------------------------------------------------- checking

local function place(value)
	if type(value) == "table" and whole(0, 65535)(value.x) and whole(0, 65535)(value.y) and whole(0, 15)(value.z) then
		return value
	end
	return nil, "a Position"
end

-- One place, or a function that tells it.
local function destination(value)
	if type(value) == "function" then
		return value
	end
	return place(value)
end

local function places(value)
	if place(value) then
		return { value }
	end
	return list_of(place, "positions")(value)
end

-- What it says: one text, or several, one after the other.
local function speech(value)
	if text(value) then
		return value
	end
	local told = list_of(text, "texts")(value)
	if not told then
		return nil, "a text or a list of texts"
	end
	return told
end

-- The same, or a function that tells it of a player.
local function answer(value)
	if type(value) == "function" then
		return value
	end
	local told = speech(value)
	return told, not told and "a text, a list of texts or a function" or nil
end

-- Gold, or one of the marks the library changes for an amount.
local function price(value)
	if type(value) == "string" and value:match("^|%u+|$") then
		return value
	end
	return whole(0, MOST_GOLD)(value)
end

local function anything(value)
	return value
end

local function some_table(value)
	if type(value) == "table" then
		return value
	end
	return nil, "a table"
end

---------------------------------------------------------------------- answers

-- Words are compared in small letters. One with "%" is a pattern of Lua; the
-- others are only what they look like.
local function word_of(word)
	if word:find("%", 1, true) then
		return word
	end
	return (word:lower():gsub("%p", "%%%0"))
end

-- One word, or several that have to come in this order.
local function words_of(given)
	if type(given) == "string" then
		given = { given }
	end
	if type(given) ~= "table" or #given == 0 then
		return nil
	end
	local told = {}
	for index, word in ipairs(given) do
		if type(word) ~= "string" then
			return nil
		end
		told[index] = word_of(word)
	end
	return told
end

local answer_options = {
	also = some_table, text = answer, when = runs, action = runs, reset = yes_or_no, goodbye = yes_or_no,
	before_hello = yes_or_no, cost = price, discount = speech, premium = yes_or_no, level = whole(0, 65535),
	yes = anything, no = anything, otherwise = anything, answers = some_table,
	teaches = text, travel = destination, blesses = whole(1, 8), kicks = places,
	cures = one_of(checks.conditions), effect = numbered(checks.effects, 65535), heals_to = whole(1, 65535),
	greets = yes_or_no, parts = yes_or_no, run = runs, with = some_table,
}
-- What an answer does besides talking: one of these at most.
local deeds = { "teaches", "travel", "blesses", "kicks", "cures", "greets", "parts", "run" }

local function titled(name)
	return (name:gsub("(%a)([%w']*)", function(first, rest)
		return first:upper() .. rest
	end))
end

-- What it asks before teaching something.
local function lesson(word, spell, cost)
	local called, what = word, "magic spell"
	if spell:lower():match(" rune$") then
		called = titled(word)
		what = word:match(" rune$") and "spell" or "Rune spell"
	end
	return ("Would you like to learn {%s} %s for %s?"):format(called, what, cost > 0 and cost .. " gold" or "free")
end

local read_answers

-- What follows a "yes", a "no" or anything else. A text alone ends the subject.
local function followed_by(word, given, before)
	if text(given) or type(given) == "table" and #given > 0 and text(given[1]) and next(given, #given) == nil then
		given = { text = given, reset = true }
	end
	if type(given) ~= "table" or #given > 0 then
		return nil, "it must be a text or a table without words"
	end
	local row = { word }
	for option, value in pairs(given) do
		row[option] = value
	end
	if row.travel and row.cost == nil then
		row.cost, row.discount = before.cost, before.discount
	end
	return row
end

local function read_answer(given)
	if type(given) ~= "table" then
		return nil, "it needs a table"
	end
	local options, words = {}, {}
	for option, value in pairs(given) do
		if type(option) == "number" then
			words[option] = value
		else
			options[option] = value
		end
	end
	local told, reason = read(answer_options, options)
	if not told then
		return nil, reason
	end
	for _, deed in ipairs(deeds) do
		if told[deed] then
			if told.deed then
				return nil, ("'%s' and '%s' do not go together"):format(told.deed, deed)
			end
			told.deed = deed
		end
	end
	if told.deed and type(told.text) == "function" then
		return nil, ("the 'text' of '%s' cannot be a function"):format(told.deed)
	end
	if #words == 0 and told.teaches then
		words[1] = told.teaches:lower():gsub(" rune$", "")
	end
	told.words = words_of(words)
	if not told.words then
		return nil, "it needs the words it answers to"
	end
	if told.also then
		local also = {}
		for index, other in ipairs(told.also) do
			also[index] = words_of(other)
		end
		if #also == 0 or #also ~= #told.also then
			return nil, "'also' must be a list of words, or of lists of words"
		end
		told.also = also
	end
	if told.teaches then
		if type(told.cost) ~= "number" or told.yes or told.otherwise or told.answers or told.when or told.action then
			return nil, "'teaches' needs a 'cost', and goes only with 'premium', 'text', 'no' and 'also'"
		end
		told.text = told.text or lesson(words[1], told.teaches, told.cost)
	elseif not (told.text or told.deed or told.action) then
		return nil, "it needs a 'text'"
	elseif told.with and not told.run then
		return nil, "'with' goes with 'run'"
	elseif told.blesses and not told.cost then
		return nil, "'blesses' needs a 'cost'"
	elseif (told.greets or told.parts or told.cures) and not told.text then
		return nil, ("'%s' needs a 'text'"):format(told.deed)
	end
	local rows = {}
	for _, follow in ipairs({ { "yes", told.yes }, { "no", told.no } }) do
		if follow[2] ~= nil then
			rows[#rows + 1], reason = followed_by(follow[1], follow[2], told)
			if reason then
				return nil, ("in '%s', %s"):format(follow[1], reason)
			end
		end
	end
	for _, row in ipairs(told.answers or {}) do
		rows[#rows + 1] = row
	end
	if told.otherwise ~= nil then
		rows[#rows + 1], reason = followed_by("", told.otherwise, told)
		if reason then
			return nil, "in 'otherwise', " .. reason
		end
	end
	told.children = nil
	if #rows > 0 then
		told.children, reason = read_answers(rows)
		if not told.children then
			return nil, reason
		end
	end
	return told
end

-- The answers of a list, in order, or nothing and what is wrong.
function read_answers(rows)
	if type(rows) ~= "table" then
		return nil, "it needs a list of answers"
	end
	local told = {}
	for key in pairs(rows) do
		if type(key) ~= "number" then
			return nil, ("a list of answers has no '%s'"):format(tostring(key))
		end
	end
	for index, given in ipairs(rows) do
		local one, reason = read_answer(given)
		if not one then
			local word = type(given) == "table" and type(given[1]) == "string" and (" (\"%s\")"):format(given[1]) or ""
			return nil, ("answer %d%s: %s"):format(index, word, reason)
		end
		told[index] = one
	end
	return told
end
kinetix.read_answers = read_answers

------------------------------------------------------------------------- shops

local good_options = {
	text, id = identity, buy = whole(1, MOST_GOLD), sell = whole(1, MOST_GOLD), count = whole(0, 65535),
	needs = function(value)
		if type(value) == "table" and #value == 2 and type(value[1]) == "number" and type(value[2]) == "number" then
			return value
		end
		return nil, "a table such as { storage, least }"
	end,
}

-- As the engine reads them.
local function one_good(value)
	local told, reason = read(good_options, value)
	if told and not (told[1] or told.id) then
		reason = "the name of the item is missing"
	elseif told and not (told.buy or told.sell) then
		reason = "it needs 'buy', what players pay, or 'sell', what they get"
	end
	if reason then
		return nil, "a table such as { \"rope\", buy = 50, sell = 8 }; " .. reason
	end
	return {
		itemName = told[1], clientId = told.id, buy = told.buy, sell = told.sell, count = told.count,
		storageKey = told.needs and told.needs[1], storageValue = told.needs and told.needs[2],
	}
end

local goods = list_of(one_good, "items", true)

-- A list, or several of them by the name players ask for.
local function shop(value)
	if type(value) ~= "table" then
		return nil, "a list of items"
	end
	local name = next(value)
	if type(name) ~= "string" then
		local told, reason = goods(value)
		return told and { all = told }, reason
	end
	local told = { all = {}, parts = {} }
	for part, rows in pairs(value) do
		if type(part) ~= "string" then
			return nil, "a list of items, or lists by name, but not both"
		end
		local list, reason = goods(rows)
		if not list then
			return nil, ("lists by name; '%s' must be %s"):format(part, reason)
		end
		told.parts[part:lower()] = list
	end
	-- Always in the same order for players, and once what is in several.
	local listed = {}
	for part in names_in(told.parts):gmatch("[^,]+") do
		for _, row in ipairs(told.parts[part:match("^%s*(.*)$")]) do
			local key = ("%s %s %s %s"):format(row.clientId or "", row.itemName or "", row.count or "", row.storageKey or "")
			if not listed[key] then
				listed[key] = true
				table.insert(told.all, row)
			end
		end
	end
	return told
end

------------------------------------------------------------------ the options

local message = function(value)
	if value == "" then
		return value
	end
	return speech(value)
end

-- What a banker does and does not do.
local bank_options = described({
	transfers = yes_or_no, guilds = yes_or_no, changes = yes_or_no, gift = runs,
	most = function(value)
		if type(value) == "function" then
			return value
		end
		return whole(1, MOST_GOLD)(value)
	end,
}, setmetatable({}, { __index = function() return true end }))

local function bank(value)
	if type(value) == "boolean" then
		return value
	end
	return bank_options(value)
end

local options = {
	name = text, description = text, health = whole(1, MOST_GOLD), speed = whole(0, 65535), outfit = checks.looks,
	light = described({ level = whole(1, 255), color = color }), job = one_of(jobs), currency = identity,
	walks = described({ every = seconds, squares = whole(0, 255) }, { every = true, squares = true }), still = yes_or_no,
	changes_floor = yes_or_no, pushable = yes_or_no,
	says = list_of(text, "texts"), shouts = list_of(text, "texts"),
	speaks = described({ every = seconds, chance = whole(0, 100) }, { every = true, chance = true }), shop = shop,
	bank = bank, talks = yes_or_no, greets = yes_or_no, trades = yes_or_no,
	messages = described({
		greet = message, farewell = message, walkaway = message, trade = message, decline = message,
		walkaway_male = message, walkaway_female = message,
	}, setmetatable({}, { __index = function() return true end })),
	answers = function(value)
		local told, reason = read_answers(value)
		return told, reason and "a list of answers; " .. reason
	end,
}

-- What a table says as the engine reads it, or nothing and what is wrong.
function kinetix.read_npc(name, given)
	if type(given) ~= "table" then
		return nil, "it needs a table that describes it"
	end
	local told, reason = read(options, given)
	if not told then
		return nil, reason
	elseif told.still and told.walks then
		return nil, "'still' and 'walks' do not go together"
	elseif told.speaks and not (told.says or told.shouts) then
		return nil, "'speaks' goes with 'says' or 'shouts'"
	elseif told.talks == false and (told.messages or told.answers or told.bank) then
		return nil, "'messages', 'answers' and 'bank' are for those that talk"
	end
	local walks, job = told.walks or {}, told.job or told.shop and "trader" or "normal"
	local mask = {
		name = told.name or name, description = told.description or told.name or name, maxHealth = told.health or 100,
		speed = told.speed, walkInterval = told.still and 0 or walks.every or USUAL_WALK * 1000,
		walkRadius = walks.squares or USUAL_WALK, speechBubble = jobs[job], currency = told.currency,
		outfit = told.outfit, light = told.light, shop = told.shop and told.shop.all,
		flags = { floorchange = told.changes_floor, pushable = told.pushable, profession = job },
	}
	if told.says or told.shouts then
		local speaks = told.speaks or {}
		local voices = { interval = speaks.every or 15000, chance = speaks.chance or 50 }
		for _, line in ipairs(told.says or {}) do
			voices[#voices + 1] = { text = line }
		end
		for _, line in ipairs(told.shouts or {}) do
			voices[#voices + 1] = { text = line, yell = true }
		end
		mask.voices = voices
	end
	return mask, nil, told
end
