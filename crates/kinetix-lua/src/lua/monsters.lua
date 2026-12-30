-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Kinds of monster, each told by a table. What is left out is what most of them
-- have. What is written wrong is an error as the server starts, with the file
-- and the line. Here a table becomes the one the engine reads, which is shaped
-- like those of Canary, so that both are read by the same code.
local kinetix = ...

local checks = kinetix.checks
local whole, seconds, text, one_of, numbered = checks.whole, checks.seconds, checks.text, checks.one_of, checks.numbered
local described, yes_or_no, runs = checks.described, checks.yes_or_no, checks.runs
local names_in, read = checks.names_in, checks.read

local MOST_HEALTH = 1000000000
local MOST_DAMAGE = 10000000
local MOST_DROPPED = 10000 -- of one item, in as many piles as it takes
local HEALING = 7 -- what the engine calls the element that heals
local SELDOM = 0.001 -- the smallest chance, in percent: one in a hundred thousand

local races = {
	blood = true, undead = true, venom = true, fire = true, energy = true, ink = true, chocolate = true, candy = true,
}
-- Number and name the client shows.
local classes = {
	amphibic = { 1, "Amphibic" }, aquatic = { 2, "Aquatic" }, bird = { 3, "Bird" }, construct = { 4, "Construct" },
	demon = { 5, "Demon" }, dragon = { 6, "Dragon" }, elemental = { 7, "Elemental" }, fey = { 8, "Fey" },
	giant = { 9, "Giant" }, human = { 10, "Human" }, humanoid = { 11, "Humanoid" }, lycanthrope = { 12, "Lycanthrope" },
	magical = { 13, "Magical" }, mammal = { 14, "Mammal" }, plant = { 15, "Plant" }, reptile = { 16, "Reptile" },
	slime = { 17, "Slime" }, undead = { 18, "Undead" }, vermin = { 19, "Vermin" },
	["extra dimensional"] = { 20, "Extra Dimensional" }, inkborn = { 21, "Inkborn" },
}
local occurrences = { common = 0, uncommon = 1, rare = 2, ["very rare"] = 3 }
local ranks = { bane = 0, archfoe = 1, nemesis = 2 }
local sides = {
	player = 1, lion = 2, ["lion usurper"] = 3, marid = 4, efreet = 5, deepling = 6, deathling = 7, anuma = 8, fafnar = 9,
}
local ailments = {
	paralysis = "paralyze", invisibility = "invisible", outfit = "outfit", drunkenness = "drunk", bleeding = "bleed",
	poison = "poison", fire = "fire", energy = "energy", freezing = "ice", drowning = "drown", dazzle = "holy", curse = "death",
}
local fields = { ["fire field"] = "firefield", ["poison field"] = "poisonfield", ["energy field"] = "energyfield" }
local grounds = { fire = "canWalkOnFire", energy = "canWalkOnEnergy", poison = "canWalkOnPoison" }

---------------------------------------------------------------------- checking

-- A list where each one passes, with what is wrong told by its place.
local function list_of(check, what, may_be_empty)
	return function(value)
		if type(value) ~= "table" or (#value == 0 and not may_be_empty) then
			return nil, "a list of " .. what
		end
		local told = {}
		for index, given in ipairs(value) do
			local good, wanted = check(given)
			if good == nil then
				return nil, ("a list of %s; number %d must be %s"):format(what, index, wanted)
			end
			told[index] = good
		end
		return told
	end
end

local function number(first, last)
	return function(value)
		if type(value) == "number" and value >= first and value <= last then
			return value
		end
		return nil, ("a number from %g to %g"):format(first, last)
	end
end

-- One number, or the least and the most.
local function range(first, last)
	local one, wanted = whole(first, last), ("a whole number from %d to %d, or { least, most }"):format(first, last)
	return function(value)
		if type(value) == "number" then
			value = { value, value }
		end
		if type(value) == "table" and #value == 2 and one(value[1]) and one(value[2]) and value[1] <= value[2] then
			return value
		end
		return nil, wanted
	end
end

-- Names with a number or a text of ours for each.
local function called(list)
	return function(value)
		if type(value) == "string" and list[value] ~= nil then
			return list[value]
		end
		return nil, "one of: " .. names_in(list)
	end
end

-- { fire = 20, ice = -10 }, as rows with the number of each element.
local function by_element(first, last)
	local percent = whole(first, last)
	return function(value)
		local wanted = ("a table such as { fire = 20 }, with whole numbers from %d to %d and some of: %s"):format(first, last, names_in(checks.elements))
		if type(value) ~= "table" then
			return nil, wanted
		end
		local rows = {}
		for name, amount in pairs(value) do
			if not checks.elements[name] or not percent(amount) then
				return nil, wanted
			end
			rows[#rows + 1] = { type = checks.elements[name], percent = amount }
		end
		return rows
	end
end

local chance = number(0, 100)
local color, look = whole(0, 255), whole(1, 65535)

-- An option that does not exist, or one with a wrong value, told as a part of
-- something else.
local function part(options, example)
	return function(value)
		local told, reason = read(options, value)
		if told then
			return told
		end
		return nil, ("a table such as %s; %s"):format(example, reason)
	end
end

local outfit = part({
	look = look, item = look, head = color, body = color, legs = color, feet = color, addons = whole(0, 3), mount = look,
}, "{ look = 35, head = 10, addons = 1 }")

local function looks(value)
	local told, wanted = outfit(value)
	if told and (told.look == nil) == (told.item == nil) then
		return nil, "a table with either 'look' or 'item'"
	end
	return told and {
		lookType = told.look, lookTypeEx = told.item, lookHead = told.head, lookBody = told.body, lookLegs = told.legs,
		lookFeet = told.feet, lookAddons = told.addons, lookMount = told.mount,
	}, wanted
end

------------------------------------------------------------------- the attacks

local attack_options = {
	text, every = seconds, chance = chance, range = whole(1, 30),
	damage = range(0, MOST_DAMAGE), element = called(checks.elements), heals = range(0, MOST_DAMAGE),
	skill = whole(1, 1000), attack = whole(1, 10000),
	over_time = described({
		condition = numbered(checks.conditions, 39), total = range(0, MOST_DAMAGE), first = whole(1, MOST_DAMAGE), every = seconds,
	}, { first = true }),
	slows = described({ by = number(0, 2), lasts = seconds }), hastens = described({ by = number(0, 5), lasts = seconds }),
	becomes = described({ monster = text, item = look, lasts = seconds }, { monster = true, item = true }),
	invisible = seconds, drunk = seconds, frightens = seconds, leaves = called(fields),
	radius = whole(1, 15), length = whole(1, 15), spread = whole(0, 15),
	effect = numbered(checks.effects, 65535), missile = numbered(checks.missiles, 65535), aim = one_of({ self = true, target = true }),
}
local kinds_of_attack = { "element", "heals", "slows", "hastens", "becomes", "invisible", "drunk", "frightens", "leaves" }
-- What a spell of its own tells by itself.
local spell_options = { every = true, chance = true, range = true, damage = true }
local MELEE_ONLY = { "skill", "attack" }

local function parts_of_a_thousand(share)
	return math.floor(share * 1000 + 0.5)
end

local function one_attack(given)
	if type(given) ~= "table" then
		return nil, "a table such as { \"melee\", damage = 100 }"
	end
	local told, reason = read(attack_options, given)
	if not told then
		return nil, "a table such as { element = \"fire\", damage = { 50, 100 } }; " .. reason
	end
	local name = told[1] and told[1]:lower()
	local row = {
		interval = told.every, chance = told.chance, range = told.range, radius = told.radius, length = told.length,
		spread = told.spread, effect = told.effect, shootEffect = told.missile, target = told.aim == "target" or nil,
	}
	if row.interval == 0 then
		return nil, "a table where 'every' is above 0"
	elseif told.spread and not told.length then
		return nil, "a table where 'spread' goes with 'length'"
	elseif told.length and (told.radius or told.aim) then
		return nil, "a table with 'length', for what goes ahead, or with 'radius' and 'aim'"
	end
	local amount = told.damage or told.heals
	if amount then
		row.minDamage, row.maxDamage = amount[1], amount[2]
	end

	-- What it is: melee, a spell of its own or one of the kinds.
	local kind
	for _, option in ipairs(kinds_of_attack) do
		if told[option] ~= nil then
			if kind then
				return nil, ("a table with only one of '%s' and '%s'"):format(kind, option)
			end
			kind = option
		end
	end
	if name == "melee" then
		if kind then
			return nil, ("a table without '%s', as it is a melee attack"):format(kind)
		elseif (told.skill == nil) ~= (told.attack == nil) or (told.skill == nil) == (told.damage == nil) then
			return nil, "a table with either 'damage' or both 'skill' and 'attack'"
		end
		row.name, row.skill, row.attack = "melee", told.skill, told.attack
	else
		for _, option in ipairs(MELEE_ONLY) do
			if told[option] then
				return nil, ("a table without '%s', which is for \"melee\""):format(option)
			end
		end
	end
	if name and name ~= "melee" then
		for option in pairs(told) do
			if option ~= 1 and not spell_options[option] then
				return nil, ("a table without '%s': the spell '%s' says that itself"):format(option, told[1])
			end
		end
		row.name, row.spell = name, told[1]
		return row
	end
	if told.damage and not told.element and name ~= "melee" then
		return nil, "a table with an 'element' for its 'damage'"
	elseif told.element and not told.damage then
		return nil, "a table with 'damage' for its 'element'"
	end
	local over_time = told.over_time
	if kind == "element" then
		row.name, row.type = "combat", told.element
	elseif kind == "heals" then
		row.name, row.type = "combat", HEALING
	elseif kind == "slows" or kind == "hastens" then
		local change = told[kind]
		row.name, row.duration = "speed", change.lasts
		row.speedChange = parts_of_a_thousand(change.by) * (kind == "slows" and -1 or 1)
	elseif kind == "becomes" then
		if (told.becomes.monster == nil) == (told.becomes.item == nil) then
			return nil, "a table where 'becomes' has either 'monster' or 'item'"
		end
		row.name, row.duration = "outfit", told.becomes.lasts
		row.outfitMonster, row.outfitItem = told.becomes.monster, told.becomes.item
	elseif kind == "leaves" then
		row.name = told.leaves
	elseif kind then
		row.name, row.duration = kind == "frightens" and "fear" or kind, told[kind]
	elseif over_time and not name then
		row.name, row.type = "condition", over_time.condition
		row.minDamage, row.maxDamage = over_time.total[1], over_time.total[2]
		row.startDamage, row.tick = over_time.first, over_time.every
		return row
	elseif not name then
		if not told.effect and not told.missile then
			return nil, "a table with something to do: a spell by its name, \"melee\", over_time, " .. table.concat(kinds_of_attack, ", ")
		end
		row.name = "effect"
	end
	if over_time then
		if over_time.total[1] ~= over_time.total[2] or over_time.first then
			return nil, "a table where the 'total' of 'over_time' is one number, as it comes with something else"
		end
		row.condition = { type = over_time.condition, totalDamage = over_time.total[1], interval = over_time.every }
	end
	return row
end

---------------------------------------------------------------------- the loot

local loot_options = {
	function(value)
		if type(value) == "string" and value:match("%S") or whole(1, 65535)(value) then
			return value
		end
		return nil, "the name or the number of an item"
	end,
	-- More than always is not odd: with what lowers chances, it is still sure.
	chance = number(SELDOM, 10000), count = range(1, MOST_DROPPED), unique = yes_or_no,
}

local function one_drop(given)
	local told, reason = read(loot_options, given)
	if told and not told[1] then
		reason = "the item is missing"
	end
	if reason then
		return nil, "a table such as { \"gold coin\", chance = 40, count = { 1, 50 } }; " .. reason
	end
	local count = told.count
	-- `count = 5` means up to five.
	if type(given.count) == "number" then
		count = { 1, given.count }
	end
	return {
		name = type(told[1]) == "string" and told[1] or nil, id = type(told[1]) == "number" and told[1] or nil,
		chance = parts_of_a_thousand(told.chance or 100), minCount = count and count[1], maxCount = count and count[2],
		unique = told.unique,
	}
end

local summoned = {
	text, every = seconds, chance = chance, most = whole(1, 100),
}

local function summoning(value)
	if type(value) ~= "table" then
		return nil, "a table such as { most = 2, { \"Rat\", chance = 20 } }"
	end
	local most, wanted = whole(1, 100)(value.most)
	if not most then
		return nil, "a table where 'most', how many it has at once, is " .. wanted
	end
	local told = { maxSummons = most, summons = {} }
	for key in pairs(value) do
		if key ~= "most" and type(key) ~= "number" then
			return nil, ("a table without '%s'"):format(tostring(key))
		end
	end
	for index, given in ipairs(value) do
		local one, reason = read(summoned, given)
		if not one or not one[1] then
			return nil, ("a table such as { most = 2, { \"Rat\", chance = 20 } }; in number %d %s"):format(index, reason or "the name is missing")
		end
		told.summons[index] = { name = one[1], interval = one.every or 2000, chance = one.chance or 100, count = one.most or most }
	end
	return told
end

------------------------------------------------------------------ the options

local options = {
	variant = text, name = text, description = text, race = one_of(races), experience = whole(0, 4000000000),
	health = whole(1, MOST_HEALTH), born_with = whole(1, MOST_HEALTH), speed = whole(0, 65535), corpse = look, mana = whole(1, 1000000), outfit = looks,
	light = described({ level = whole(1, 255), color = color }),
	bestiary = part({
		number = look, class = called(classes), kills = list_of(whole(1, 65535), "whole numbers"), points = whole(0, 255),
		stars = whole(0, 5), occurrence = called(occurrences), places = text,
	}, "{ number = 21, class = \"mammal\", kills = { 10, 100, 250 }, points = 5, stars = 1, places = \"Rookgaard\" }"),
	boss = described({ number = look, rank = called(ranks) }),
	retarget = function(value)
		if value == false then
			return { every = 0, chance = 0 }
		end
		return described({ every = seconds, chance = chance })(value)
	end,
	prefers = described({
		nearest = chance, weakest = chance, most_harmful = chance, random = chance,
	}, { nearest = true, weakest = true, most_harmful = true, random = true }),
	avoids = list_of(called(grounds), "what it does not walk on", true),
	distance = whole(1, 20), flees_below = whole(1, MOST_HEALTH), steady = chance, critical = chance,
	side = called(sides), fights = list_of(called(sides), "sides"),
	says = list_of(text, "texts"), shouts = list_of(text, "texts"), speaks = described({ every = seconds, chance = chance }),
	loot = list_of(one_drop, "items"),
	resists = by_element(-100, 100), reflects = by_element(1, 100), absorbs = by_element(1, 100),
	immune = list_of(called(ailments), "conditions"),
	armor = whole(0, 65535), defense = whole(0, 65535), mitigation = number(0, 100),
	attacks = list_of(one_attack, "attacks"), defenses = list_of(one_attack, "defenses"),
	summons = summoning, events = list_of(text, "names of events"),
	on_think = runs, on_spawn = runs, on_remove = runs, on_say = runs, on_attacked = runs,
}
-- Those that are only true or false, with what most monsters have and the name
-- the engine reads them by.
local flags = {
	summonable = { false, "summonable" }, convinceable = { false, "convinceable" }, illusionable = { false, "illusionable" },
	pushable = { false, "pushable" }, attackable = { true, "attackable" }, hostile = { true, "hostile" },
	pushes_items = { true, "canPushItems" }, pushes_creatures = { true, "canPushCreatures" },
	hides_health = { false, "healthHidden" }, shy = { false, "isBlockable" }, reward_boss = { false, "rewardBoss" },
	familiar = { false, "familiar" }, prey = { true, "isPreyable" }, forgeable = { true, "isForgeCreature" },
}
for flag in pairs(flags) do
	options[flag] = yes_or_no
end

local usual = {
	race = "blood", experience = 0, speed = 110, steady = 90, retarget = { every = 4000, chance = 10 },
	prefers = { nearest = 70, weakest = 10, most_harmful = 10, random = 10 }, speaks = { every = 5000, chance = 10 },
}

local function mistake(told)
	local page = told.bestiary
	if not told.health then
		return "it needs 'health'"
	elseif told.born_with and told.born_with > told.health then
		return "'born_with' is a part of its 'health'"
	elseif page and not (page.number and page.class and page.kills and #page.kills == 3 and page.points and page.stars) then
		return "'bestiary' needs 'number', 'class', three 'kills', 'points' and 'stars'"
	elseif (told.summonable or told.convinceable) and not told.mana then
		return "who is 'summonable' or 'convinceable' needs 'mana'"
	elseif told.speaks and not (told.says or told.shouts) then
		return "'speaks' goes with 'says' or 'shouts'"
	end
end

-- "a rat", "an orc": what one sees when nothing else is written.
local function with_article(name)
	return (name:match("^[AEIOUaeiou]") and "an " or "a ") .. name:lower()
end

-- What a table says as the engine reads it, or nothing and what is wrong.
function kinetix.read_monster(name, given)
	if type(given) ~= "table" then
		return nil, "it needs a table that describes it"
	end
	local told, reason = read(options, given)
	reason = reason or mistake(told)
	if reason then
		return nil, reason
	end
	for option, value in pairs(usual) do
		if told[option] == nil then
			told[option] = value
		end
	end
	local mask = {
		name = told.name, description = told.description or with_article(told.name or name), race = told.race,
		maxHealth = told.health, health = told.born_with, experience = told.experience, speed = told.speed, corpse = told.corpse, manaCost = told.mana,
		outfit = told.outfit, light = told.light, changeTarget = { interval = told.retarget.every, chance = told.retarget.chance },
		strategiesTarget = {
			nearest = told.prefers.nearest, health = told.prefers.weakest, damage = told.prefers.most_harmful,
			random = told.prefers.random,
		},
		faction = told.side, enemyFactions = told.fights, loot = told.loot, elements = told.resists, reflects = told.reflects,
		heals = told.absorbs, attacks = told.attacks, defenses = told.defenses or {}, summon = told.summons, events = told.events,
	}
	local defenses = mask.defenses
	defenses.armor, defenses.defense, defenses.mitigation = told.armor, told.defense, told.mitigation
	local own = {
		targetDistance = told.distance, runHealth = told.flees_below, staticAttackChance = told.steady, critChance = told.critical,
	}
	for flag, known in pairs(flags) do
		if told[flag] == nil then
			own[known[2]] = known[1]
		else
			own[known[2]] = told[flag]
		end
	end
	for _, ground in ipairs(told.avoids or {}) do
		own[ground] = false
	end
	mask.flags = own
	if told.immune then
		mask.immunities = {}
		for index, kind in ipairs(told.immune) do
			mask.immunities[index] = { type = kind, condition = true }
		end
	end
	if told.says or told.shouts then
		local voices = { interval = told.speaks.every, chance = told.speaks.chance }
		for _, line in ipairs(told.says or {}) do
			voices[#voices + 1] = { text = line }
		end
		for _, line in ipairs(told.shouts or {}) do
			voices[#voices + 1] = { text = line, yell = true }
		end
		mask.voices = voices
	end
	local page, boss = told.bestiary, told.boss
	if page then
		mask.raceId = page.number
		mask.Bestiary = {
			class = page.class[2], race = page.class[1], FirstUnlock = page.kills[1], SecondUnlock = page.kills[2],
			toKill = page.kills[3], CharmsPoints = page.points, Stars = page.stars, Occurrence = page.occurrence or 0,
			Locations = page.places or "",
		}
	end
	if boss then
		mask.bosstiary = { bossRaceId = boss.number, bossRace = boss.rank }
	end
	return mask, nil, told
end

-- NPCs are read with these too.
checks.list_of, checks.looks = list_of, looks
