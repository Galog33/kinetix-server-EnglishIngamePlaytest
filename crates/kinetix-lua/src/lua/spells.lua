-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The spells and runes of this server, each told by a table. What is written wrong is an
-- error as the server starts, with the file and the line. The bridge gives
-- them to the engine beside those of Canary.
local kinetix = ...

local made = {} -- in the order they were written

-- Names for what scripts would otherwise write as numbers. Numbers do too, for
-- what has no name here yet.
local elements = {
	physical = 0, fire = 1, earth = 2, energy = 3, ["life drain"] = 5, ["mana drain"] = 6,
	drown = 8, ice = 9, holy = 10, death = 11, agony = 12,
}
local effects = {
	blood = 1, poff = 3, explosion = 5, ["fire area"] = 7, ["green rings"] = 9, ["hit area"] = 10, teleport = 11, ["energy hit"] = 12,
	["blue magic"] = 13, ["red magic"] = 14, ["green magic"] = 15, burning = 16, ["death area"] = 18,
	groundshaker = 35, ["fire attack"] = 37, ["energy area"] = 38, ["small clouds"] = 39, holy = 40,
	["big clouds"] = 41, ["ice area"] = 42, ["ice tornado"] = 43, ["ice attack"] = 44, stones = 45,
	["small plants"] = 46, ["biting plant"] = 47, ["holy area"] = 50, ["white whirlwind"] = 276,
	["white spark"] = 180, ["knight chain"] = 219, ["holy chain"] = 220, avatar = 244, ["divine grenade"] = 245,
	["white pulse"] = 279, ["white claw"] = 282, ["white blow"] = 285, ["green blow"] = 286, ["blue blow"] = 287,
	["pink blow"] = 288, ["white chain"] = 301, ["purple chain"] = 303, ["shield slam"] = 318,
	["energy loss"] = 2, ["blocked hit"] = 4, ["explosion hit"] = 6, ["yellow rings"] = 8, ["poison hit"] = 17, ["green sound"] = 19,
	["red sound"] = 20, ["poison area"] = 21, ["yellow sound"] = 22, ["purple sound"] = 23, ["white sound"] = 25, bubbles = 26,
	stun = 32, sleep = 33, ["water creature"] = 34, ["purple energy"] = 48, ["yellow energy"] = 49, ["giant ice"] = 53,
	["water splash"] = 54, ["plant attack"] = 55, bats = 67, smoke = 68, ["black smoke"] = 158, ["ghost smoke"] = 206, ["orange teleport"] = 224, agony = 249, ["critical hit"] = 173,
	storm = 188, ["red smoke"] = 167,
	["yellow smoke"] = 168, ["green smoke"] = 169, ["purple smoke"] = 170, ["blue spark"] = 176, ["orange spark"] = 177, ["green spark"] = 178,
	["pink spark"] = 179, ["stone storm"] = 189, ["blue ghost"] = 191, roots = 210,
	["blue sound"] = 24, dung = 27, gift = 28, ["yellow fireworks"] = 29, ["red fireworks"] = 30, ["blue fireworks"] = 31,
	hearts = 36, ["big plants"] = 51, cake = 52, ["yalahari ghost"] = 66, insects = 69, thunder = 73, ["yellow spark"] = 181,
	["pixie explosion"] = 184, ["pink vortex"] = 193, ["pink beam"] = 195, ["black blood"] = 202, ["ghostly bite"] = 214,
	["big scratch"] = 215, slash = 216, bite = 217, ["electric spark"] = 221, ["grey teleport"] = 225, ["white smoke"] = 241,
	["water drop"] = 243, reaper = 264, ["powerful hearts"] = 265, cream = 266, starburst = 268, syrup = 269, cacao = 270,
	["prismatic spark"] = 203, ferumbras = 235, gazharagoth = 236, ["mad mage"] = 237, horestis = 238, devovorga = 239,
	["early thunder"] = 171, ["jumping fish"] = 175, dazzling = 233, sparkling = 234,
	["divine barrage"] = 319, ["ethereal barrage"] = 320, ["death echo"] = 321, ["forked glacier"] = 324,
	["forked thorns"] = 325, ["thousand fists"] = 326,
}
local missiles = {
	fire = 4, energy = 5, death = 11, poison = 15, ["ethereal spear"] = 28, ice = 29, earth = 30, holy = 31,
	["sudden death"] = 32, ["energy ball"] = 36, ["small ice"] = 37, ["small holy"] = 38, ["small earth"] = 39,
	explosion = 41, ["burst arrow"] = 7, ["large rock"] = 12, snowball = 13, ["flash arrow"] = 33, leafstar = 56,
	spear = 1, bolt = 2, arrow = 3, ["simple arrow"] = 54, ["poison arrow"] = 6, ["throwing star"] = 8, ["throwing knife"] = 9, ["small stone"] = 10,
	["power bolt"] = 14, ["infernal bolt"] = 16, ["hunting spear"] = 17, ["enchanted spear"] = 18, ["green star"] = 20,
	["royal spear"] = 21, ["sniper arrow"] = 22, ["onyx arrow"] = 23, ["piercing bolt"] = 24, ["whirling sword"] = 25,
	["whirling axe"] = 26, ["whirling club"] = 27, ["flaming arrow"] = 34, ["shiver arrow"] = 35, ["earth arrow"] = 40, cake = 42,
	["envenomed arrow"] = 51, ["glooth spear"] = 53, ["spectral bolt"] = 58, ["cherry bomb"] = 62,
	weapon = 254, -- what the weapon in hand looks like
}
local fields = {
	["poison field"] = 105, ["fire field"] = 2118, ["energy field"] = 2122, ["magic wall"] = 2128,
	["wild growth"] = 2130,
}
local conditions = {
	poison = 1, fire = 2, energy = 3, bleeding = 4, paralysis = 6, invisibility = 8, drunkenness = 12, drowning = 16, freezing = 21, agony = 37, dazzle = 22, curse = 23,
}

-- With the wait of each when the spell does not say another, in seconds.
-- ASSUMED(15.40): the scripts of Canary have these in nearly every spell.
local groups = { attack = 2, healing = 1, support = 2 }
local second_groups = {
	special = true, crippling = true, focus = true, ultimatestrikes = true, greatbeams = true,
	burstsofnature = true, virtue = true,
}

-- Naming a vocation means the promoted one too.
local promoted = {
	knight = "elite knight", paladin = "royal paladin", sorcerer = "master sorcerer", druid = "elder druid",
	monk = "exalted monk",
}
local vocations = {}
for plain, better in pairs(promoted) do
	vocations[plain], vocations[better] = { plain, better }, { better }
end

local aims = { self = true, target = true, ahead = true, ["only ahead"] = true, ["target or ahead"] = true, named = true, spot = true }
local rune_aims = { target = true, tile = true }
local harmonies = { gathers = true, spends = true }

local LONGEST_WAIT = 7 * 86400 -- seconds

---------------------------------------------------------------------- checking

-- Each check returns the value as the bridge wants it, or nothing and what it
-- should have been.

local function whole(first, last)
	return function(value)
		if type(value) == "number" and value % 1 == 0 and value >= first and value <= last then
			return value
		end
		return nil, ("a whole number from %d to %d"):format(first, last)
	end
end

local function names_in(list)
	local sorted = {}
	for name in pairs(list) do
		sorted[#sorted + 1] = name
	end
	table.sort(sorted)
	return table.concat(sorted, ", ")
end

local function one_of(list)
	return function(value)
		if type(value) == "string" and list[value] then
			return value
		end
		return nil, "one of: " .. names_in(list)
	end
end

local function numbered(list, last)
	return function(value)
		local number = type(value) == "number" and value or list[value]
		if number and number % 1 == 0 and number >= 0 and number <= last then
			return number
		end
		return nil, "a number or one of: " .. names_in(list)
	end
end

local function text(value)
	if type(value) == "string" and value:match("%S") then
		return value
	end
	return nil, "a text"
end

local function yes_or_no(value)
	if type(value) == "boolean" then
		return value
	end
	return nil, "true or false"
end

local function seconds(value)
	if type(value) == "number" and value >= 0 and value <= LONGEST_WAIT then
		return math.floor(value * 1000 + 0.5)
	end
	return nil, "a time in seconds"
end

-- One time, or the shortest and the longest.
local function lasting(value)
	if type(value) == "number" then
		value = { value, value }
	end
	if type(value) == "table" and #value == 2 and whole(1, 86400)(value[1]) and whole(value[1], 86400)(value[2]) then
		return value
	end
	return nil, "whole seconds, or { shortest, longest }"
end

local function runs(value)
	if type(value) == "function" then
		return value
	end
	return nil, "a function"
end

-- The client knows nearly all of them by a number.
local function identity(value)
	if value == false then
		return false
	end
	return whole(1, 65535)(value)
end

local function names(list)
	local good = type(list) == "table" and #list > 0
	local found = {}
	for _, name in ipairs(good and list or {}) do
		good = good and type(name) == "string"
		found[tostring(name):lower()] = true
	end
	if not good then
		return nil, "a list of names"
	end
	return found
end

local function who(list)
	local wanted = "a list with some of: " .. names_in(vocations) .. "; or { \"none\" }"
	if type(list) == "table" and #list == 1 and list[1] == "none" then
		return { none = true }
	elseif type(list) ~= "table" or #list == 0 then
		return nil, wanted
	end
	local found = {}
	for _, name in ipairs(list) do
		if not vocations[name] then
			return nil, wanted
		end
		for _, vocation in ipairs(vocations[name]) do
			found[vocation] = true
		end
	end
	return found
end

-- Rows of a drawing, as if facing north: "x" is hit, "." is not, and "o" is the
-- center, hit too. With "+" the center is left alone. Spaces are only for the
-- eyes. A second drawing, `diagonal`, is for who faces a corner.
local marks = { ["."] = 0, x = 1, ["+"] = 2, o = 3 }

local function rows_of(rows)
	local wanted = "a drawing: rows of the same length with '.', 'x' and one center, 'o' or '+'"
	if type(rows) ~= "table" or #rows == 0 then
		return nil, wanted
	end
	local drawn, centers = {}, 0
	for y, row in ipairs(rows) do
		if type(row) ~= "string" then
			return nil, wanted
		end
		drawn[y] = {}
		for mark in row:gmatch("%S") do
			local number = marks[mark]
			if not number then
				return nil, wanted
			end
			table.insert(drawn[y], number)
			centers = centers + (number >= 2 and 1 or 0)
		end
		if #drawn[y] == 0 or #drawn[y] ~= #drawn[1] then
			return nil, wanted
		end
	end
	if centers ~= 1 then
		return nil, wanted
	end
	return drawn
end

local function drawing(rows)
	local drawn, wanted = rows_of(rows)
	if drawn and rows.diagonal ~= nil then
		drawn.diagonal, wanted = rows_of(rows.diagonal)
		if not drawn.diagonal then
			return nil, wanted
		end
	end
	return drawn, wanted
end

local function range_of(value)
	return type(value) == "table" and type(value[1]) == "number" and type(value[2]) == "number"
		and #value == 2 and value[1] >= 0 and value[1] <= value[2]
end

-- How much, from the least to the most. Each part is multiplied by what it is
-- named after, but for `plus`. What the level gives is always added, and
-- `times` multiplies it all. `spread` is how far from the average a base power
-- goes, as a part of it. A function may tell the amounts too.
local by_range = { distance = true, magic = true, skill = true, attack = true, skill_attack = true, plus = true, at_least = true }

local function amount(value)
	if type(value) == "function" then
		return value
	end
	local wanted = "a function or a table such as { magic = { least, most }, plus = { least, most } }"
	if type(value) ~= "table" then
		return nil, wanted
	end
	local told = {}
	for part, given in pairs(value) do
		if by_range[part] and range_of(given) or (part == "power" or part == "magic_power" or part == "times") and type(given) == "number" and given > 0 then
			told[part] = given
		elseif part == "spread" and type(given) == "number" and given >= 0 and given <= 1 and (value.power or value.magic_power) then
			told[part] = given
		else
			return nil, wanted
		end
	end
	if not (told.distance or told.magic or told.skill or told.attack or told.skill_attack or told.power or told.magic_power) then
		return nil, wanted
	end
	return told
end

-- Every option given has to be there and pass its check; those in `optional`
-- may be missing.
local function described(options, optional)
	local wanted = "a table with: " .. names_in(options)
	return function(value)
		if type(value) ~= "table" then
			return nil, wanted
		end
		local told = {}
		for option, given in pairs(value) do
			if not options[option] then
				return nil, wanted
			end
			local good, reason = options[option](given)
			if good == nil then
				return nil, ("a table where '%s' is %s"):format(option, reason)
			end
			told[option] = good
		end
		for option in pairs(options) do
			if told[option] == nil and not (optional and optional[option]) then
				return nil, wanted
			end
		end
		return told
	end
end

local MOST_HITS = 200

local function hits(list)
	local good = type(list) == "table" and #list > 0 and #list <= MOST_HITS
	for _, hit in ipairs(good and list or {}) do
		good = good and type(hit) == "number" and hit % 1 == 0 and hit > 0
	end
	if not good then
		return nil, "a list of whole numbers above 0"
	end
	return list
end

local over_time = described({
	condition = numbered(conditions, 39), every = seconds, times = whole(1, MOST_HITS), each = whole(1, 65535),
	fewest = whole(1, MOST_HITS),
	hits = hits,
}, { times = true, each = true, hits = true, fewest = true })

-- Told by a list of hits or by many that are alike.
local function hurting(value)
	local told, wanted = over_time(value)
	if not told then
		return nil, wanted
	elseif (told.hits ~= nil) == (told.times ~= nil or told.each ~= nil) or (told.times == nil) ~= (told.each == nil) then
		return nil, "a table with either 'hits' or 'times' and 'each'"
	elseif told.fewest and not (told.times and told.fewest <= told.times) then
		return nil, "a table where 'fewest' is no more than 'times'"
	elseif told.every < 1000 then
		return nil, "a table where 'every' is 1 second or more"
	end
	if not told.hits then
		told.hits = {}
		for index = 1, told.times do
			told.hits[index] = told.each
		end
	end
	return told
end

-- How fast someone gets: `times` what it was, and `plus` a little.
local function between(least, most)
	return function(value)
		if type(value) == "number" and value >= least and value <= most then
			return value
		end
		return nil, ("a number from %g to %g"):format(least, most)
	end
end
local haste = described({ times = between(1, 5), plus = whole(0, 1000), lasts = seconds })
local slowness = described({ times = between(0, 1), lasts = seconds })
local chain = described({
	targets = whole(1, 12), reach = whole(1, 15), effect = numbered(effects, 65535), picks = runs,
}, { picks = true, effect = true })

-- What spells and runes share.
local shared = {
	id = whole(1, 65535), group = one_of(groups), second_group = one_of(second_groups),
	cooldown = seconds, group_cooldown = seconds, second_cooldown = seconds,
	vocations = who, level = whole(0, 65535), magic_level = whole(0, 65535), mana = whole(0, 65535),
	premium = yes_or_no, range = whole(1, 15), area = drawing,
	element = numbered(elements, 13), effect = numbered(effects, 65535), missile = numbered(missiles, 65535),
	damage = amount, heal = amount, cures = numbered(conditions, 39), over_time = hurting,
	leaves = numbered(fields, 65535), lasts = lasting, slows = slowness, cast = runs, reached = runs,
	chain = chain,
	light = described({ level = whole(1, 15), color = whole(0, 255), lasts = seconds }),
	regeneration = described({ health = whole(1, 65535), every = seconds, lasts = seconds }),
}

local function kind_of(own, needed, unique)
	local kind = { checks = own, needed = needed, taken = {} }
	for option, check in pairs(shared) do
		own[option] = own[option] or check
	end
	for _, mark in ipairs(unique) do
		kind.taken[mark] = {}
	end
	return kind
end

local spells = kind_of({
	id = identity, words = text, aim = one_of(aims), weapon = yes_or_no, learned = yes_or_no,
	harmony = one_of(harmonies), soul = whole(0, 200), text = yes_or_no, haste = haste, wider = drawing,
	also_heals = names, hostile = yes_or_no, only_enemies = yes_or_no,
	makes = described({ item = whole(1, 65535), count = whole(1, 100), from = whole(1, 65535) }, { from = true }),
}, { "id", "words", "group", "cooldown", "vocations", "level", "mana", "aim" }, { "name", "words", "id" })

local runes = kind_of({
	item = whole(1, 65535), aim = one_of(rune_aims), needs_open_tile = yes_or_no, needs_free_tile = yes_or_no,
}, { "id", "item", "group", "cooldown", "level", "magic_level", "aim" }, { "name", "item", "id" })

local does = {
	"damage", "heal", "over_time", "cures", "leaves", "light", "regeneration", "makes", "haste", "slows", "cast",
	"reached",
}

-- What a spell that makes items has beside them, unless it says otherwise.
local making = { group = "support", aim = "self", effect = effects["red magic"] }
-- And what means nothing for it.
local not_making = { "range", "area", "missile", "element", "harmony" }

-- What a table says, or nothing and what is wrong in it.
local function checked(checks, given)
	if type(given) ~= "table" then
		return nil, "it needs a table"
	end
	local told = {}
	for option, value in pairs(given) do
		local check = checks[option]
		if not check then
			return nil, ("there is no option '%s'"):format(tostring(option))
		end
		local good, wanted = check(value)
		if good == nil then
			return nil, ("'%s' must be %s"):format(option, wanted)
		end
		told[option] = good
	end
	return told
end

local function read(kind, name, given)
	if type(given) ~= "table" then
		return nil, "it needs a table that describes it"
	end
	local told, reason = checked(kind.checks, given)
	if not told then
		return nil, reason
	end
	told.name = name
	for option, value in pairs(told.makes and making or {}) do
		if told[option] == nil then
			told[option] = value
		end
	end
	for _, option in ipairs(kind.needed) do
		if told[option] == nil then
			return nil, ("it needs '%s'"):format(option)
		end
	end
	local wounds = told.damage or told.over_time
	local hurts, something = wounds or told.leaves or told.slows or told.hostile, 0
	for _, option in ipairs(does) do
		something = something + (told[option] ~= nil and 1 or 0)
	end
	if told.makes then
		for _, option in ipairs(not_making) do
			something = something + (told[option] ~= nil and 1 or 0)
		end
		if something > 1 or told.aim ~= "self" then
			return nil, "a spell that makes items does nothing else"
		end
	end
	if something == 0 then
		return nil, "it needs something to do: one of " .. table.concat(does, ", ")
	elseif hurts and (told.heal or told.light or told.regeneration or told.haste) then
		return nil, "it cannot both hurt and help"
	elseif wounds and not told.element then
		return nil, "what hurts needs an 'element'"
	elseif not hurts and told.element then
		return nil, "only what hurts has an 'element'"
	elseif (told.second_group == nil) ~= (told.second_cooldown == nil) then
		return nil, "'second_group' and 'second_cooldown' go together"
	elseif told.lasts and not told.leaves then
		return nil, "'lasts' is of what it 'leaves'"
	elseif told.wider and not told.area then
		return nil, "'wider' takes the place of an 'area'"
	elseif told.chain and told.area then
		return nil, "it has either a 'chain' or an 'area'"
	elseif told.also_heals and not (told.heal and told.area) then
		return nil, "'also_heals' is for what heals an 'area'"
	elseif told.reached and not (told.chain or told.area) then
		return nil, "'reached' needs a 'chain' or an 'area'"
	end
	told.hurts = hurts and true or false
	told.group_cooldown = told.group_cooldown or groups[told.group] * 1000
	return told
end

----------------------------------------------------------------------- writing

local function writer(what, kind)
	return function(name, given)
		if not text(name) then
			error(("a %s needs a name"):format(what), 2)
		end
		local told, reason = read(kind, name, given)
		local keys = {}
		for mark, known in pairs(told and kind.taken or {}) do
			keys[mark] = type(told[mark]) == "string" and told[mark]:lower() or told[mark]
			if keys[mark] and known[keys[mark]] then
				reason = ("'%s' already has this %s"):format(known[keys[mark]], mark)
			end
		end
		if reason then
			error(("%s '%s': %s"):format(what, name, reason), 2)
		end
		for mark, key in pairs(keys) do
			if key then
				kind.taken[mark][key] = name
			end
		end
		told.rune = kind == runes
		made[#made + 1] = told
	end
end

---------------------------------------------------------------------- weapons

local weapon_does = { area = drawing, effect = numbered(effects, 65535), over_time = hurting, black_skull = yes_or_no }

-- What a weapon or ammunition does beyond a common attack: hits an `area`
-- around the target, hurts little by little (`over_time`) or shows an `effect`
-- where it hits. Attack, range and the like are in items.xml.
--
--     weapon(3449, { area = areas.square1, effect = "fire area", black_skull = false })
--
-- The engine does it all: no script runs as it is shot.
function kinetix.environment.weapon(kinds, given)
	kinds = type(kinds) == "table" and kinds or { kinds }
	local told, reason = checked(weapon_does, given)
	if not told then
		error(("weapon %s: %s"):format(tostring(kinds[1]), reason), 2)
	end
	local native, area, afflictions = kinetix.native, nil, nil
	if told.area then
		area = {}
		for y, row in ipairs(told.area) do
			for x, mark in ipairs(row) do
				if mark >= 2 then
					area.x, area.y = x, y
				end
			end
		end
		local tiles = {}
		for y, row in ipairs(told.area) do
			for x, mark in ipairs(row) do
				if mark == 1 or mark == 3 then
					tiles[#tiles + 1], tiles[#tiles + 2] = x - area.x, y - area.y
				end
			end
		end
		area = native.area(tiles)
	end
	if told.over_time then
		afflictions = { native.affliction({
			kind = told.over_time.condition, rounds = told.over_time.hits, every = told.over_time.every, delayed = true,
		}) }
	end
	for _, kind in ipairs(kinds) do
		if type(kind) ~= "number" or not native.type(kind, "name") then
			native.log("warn", ("weapon %s: there is no such type of item"):format(tostring(kind)))
		else
			native.special_attack(kind, {
				area = area, effect = told.effect, afflictions = afflictions, needs_honor = told.black_skull == false,
			})
		end
	end
end

kinetix.environment.spell = writer("spell", spells)
kinetix.environment.rune = writer("rune", runes)
kinetix.spells = made
kinetix.drawing, kinetix.effects = drawing, effects
-- Those of monsters are read with these too.
kinetix.checks = {
	whole = whole, seconds = seconds, text = text, one_of = one_of, numbered = numbered, described = described,
	yes_or_no = yes_or_no, runs = runs, drawing = drawing, over_time = hurting, chain = chain, names_in = names_in,
	read = checked, elements = elements, effects = effects, missiles = missiles, conditions = conditions,
}
