-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Spells and runes: who may cast them, what they cost and who they reach.
local kinetix, parts = ...
local native, classes, combat = kinetix.native, parts.classes, parts.combat
local old = classes.old

local words = {} -- spells players say, by their words
local names = {} -- those with words, by name
local runes = {} -- and runes, which may have the same names
local longest = 0

local Spell, spell_meta
Spell, spell_meta = classes.make("Spell", nil, function(kind)
	local known = type(kind) == "string" and (names[kind:lower()] or words[kind:lower()] or runes[kind:lower()])
	if known then
		return known
	elseif kind == "instant" or kind == "rune" or kind == SPELL_INSTANT or kind == SPELL_RUNE then
		return setmetatable({ rune = kind == "rune" or kind == SPELL_RUNE, facts = {} }, spell_meta)
	end
	for _, spell in pairs(names) do
		if type(kind) == "number" and spell.facts.id == kind then
			return spell
		end
	end
end)
spell_meta.has_objects = true

-- Each sets a value when given one and tells it otherwise.
for _, name in ipairs({
	"name", "id", "words", "level", "magicLevel", "mana", "manaPercent", "soul", "range", "cooldown", "charges",
	"runeId", "isAggressive", "isPremium", "isEnabled", "isSelfTarget", "isBlockingWalls", "blockWalls", "needTarget",
	"needWeapon", "needLearn", "needDirection", "needCasterTargetOrDirection", "hasParams", "hasPlayerNameParam",
	"allowOnSelf", "allowFarUse", "checkFloor", "setPzLocked", "monkSpellType",
}) do
	Spell[name] = function(self, value)
		if value == nil then
			return self.facts[name]
		end
		self.facts[name] = value
		return true
	end
end

-- Those of this server have the sound of the client instead, see `sound_of`.
for _, name in ipairs({ "castSound", "impactSound" }) do
	Spell[name] = function()
		return true
	end
end

local groups = {
	none = 0, attack = 1, healing = 2, support = 3, special = 4, conjure = 5, crippling = 6, focus = 7,
	ultimatestrikes = 8, greatbeams = 9, burstsofnature = 10, virtue = 11,
}

function Spell:group(first, second)
	if first == nil then
		return self.facts.group, self.facts.second_group
	end
	self.facts.group = groups[first] or tonumber(first)
	self.facts.second_group = second and (groups[second] or tonumber(second))
	return true
end

function Spell:groupCooldown(first, second)
	if first == nil then
		return self.facts.group_cooldown, self.facts.second_cooldown
	end
	self.facts.group_cooldown, self.facts.second_cooldown = first, second
	return true
end

function Spell:isBlocking(solid, creature)
	self.facts.solid, self.facts.creature = solid, creature
	return true
end

function Spell:vocation(...)
	local list = { ... }
	if #list == 0 then
		return self.facts.vocations
	end
	local vocations = self.facts.vocations or {}
	for _, text in ipairs(list) do
		vocations[text:match("^[^;]+"):lower()] = true
	end
	self.facts.vocations = vocations
	return true
end

function Spell:onCastSpell(run)
	self.run = run
end

-- Scripts also set it as a field.
function spell_meta.__newindex(self, key, value)
	rawset(self, key == "onCastSpell" and "run" or key, value)
end

local function rules_of(spell)
	local facts = spell.facts
	return native.spell_rules({
		number = facts.id, level = facts.level, magic_level = facts.magicLevel, mana = facts.mana,
		mana_percent = facts.manaPercent, soul = facts.soul, cooldown = facts.cooldown,
		group = facts.group, group_cooldown = facts.group_cooldown,
		second_group = facts.second_group, second_cooldown = facts.second_cooldown,
		premium = facts.isPremium, aggressive = facts.isAggressive ~= false,
		needs_weapon = facts.needWeapon, needs_target = facts.needTarget,
		range = facts.range and math.max(facts.range, 0) or 0,
		needs_free_tile = facts.creature, needs_open_tile = facts.solid,
	})
end

local function fizzle(player, text)
	native.tell(player, "failure", text)
	player:getPosition():sendMagicEffect(CONST_ME_POFF)
	return false
end

local function suits(player, spell)
	local vocations = spell.facts.vocations
	if not vocations or player:getGroup():getAccess() then
		return true
	end
	return vocations[player:getVocation():getName():lower()] or false
end

function Spell:suits(player)
	return suits(player, self)
end

-- The next position in a direction.
function parts.next_to(position, direction)
	local at = kinetix.position(position.x, position.y, position.z):ahead(direction)
	return Position(at.x, at.y, at.z)
end

local function ahead(creature)
	return Variant(parts.next_to(creature:getPosition(), creature:getDirection()))
end

-- Numbers of the spells of monks that gather harmony, or spend it.
function parts.spells_of(kind)
	local list = {}
	for _, spell in pairs(names) do
		if spell.facts.monkSpellType == kind and spell.facts.id then
			list[#list + 1] = spell.facts.id
		end
	end
	return list
end

-- What the vocation and the stance of the player change in this cast.
local function casting(player)
	local vocation = native.creature(player, "vocation")
	local monk = vocation == 9 or vocation == 10
	local bond = monk and native.bond(player)
	local decided, into = false, nil
	return {
		player = player,
		-- Without the bond of a fist weapon their spells do half.
		halves = monk and not bond,
		fiery = native.stance(player) == COMBAT_FIREDAMAGE,
		convert = function(kind, heals)
			if heals or not kind or kind == COMBAT_NONE then
				return nil
			elseif monk then
				local own = bond or COMBAT_PHYSICALDAMAGE
				return own ~= kind and own or nil
			end
			-- All the hits of a cast are alike.
			if not decided then
				decided, into = true, parts.convert(player, kind)
			end
			return into
		end,
	}
end

-- What the engine wants to know of each hit of a spell.
local function cast_facts(spell)
	spell.cast = spell.cast or { spell = tonumber(spell.facts.id) or 0, rune = spell.rune or false }
	return spell.cast
end

function parts.cast_named(name)
	local spell = name and names[name:lower()]
	return spell and cast_facts(spell) or nil
end

function parts.spell_number(name)
	local spell = names[name:lower()]
	return spell and tonumber(spell.facts.id)
end

-- Whether the vocation of a player can make a rune by itself.
local function makes_rune(player, spell)
	local maker = names[spell.facts.name:lower()]
	return maker ~= nil and maker.facts.vocations ~= nil
		and maker.facts.vocations[player:getVocation():getName():lower()] == true
end

-- Runs the script and takes the cost if it worked.
local function cast(spell, player, variant, text)
	local before, cast_before = combat.casting, combat.cast
	combat.casting = not spell.rune and casting(player) or nil
	combat.cast = cast_facts(spell)
	if spell.rune then
		combat.runic = native.runic_mastery(player, makes_rune(player, spell))
	end
	if type(variant) == "table" then
		variant.cast = combat.cast
	end
	local ok, result = pcall(spell.run, player, variant, false)
	combat.casting, combat.cast, combat.runic = before, cast_before, nil
	if not ok then
		error(result, 0)
	elseif result == false then
		return false
	end
	if native.creature(player, "name") then
		if spell.sound then
			local at = player:getPosition()
			native.sound(at.x, at.y, at.z, spell.sound, nil, player)
		end
		local kind = spell.facts.monkSpellType
		if kind == MonkSpell_Spender then
			local spent = native.spend_harmony(player)
			if spent > 0 then
				native.shorten_waits(player, parts.spells_of(MonkSpell_Builder), 2000 * spent)
			end
		elseif kind == MonkSpell_Builder then
			native.build_harmony(player, 1)
		end
		native.pay_cast(player, spell.rules)
		if text then
			native.chant(player, text)
		end
	end
	return true
end

-- Where a player points a spell that is thrown at a place: at the crosshair or
-- the cursor, at the target, or at itself, as chosen in the client.
-- ASSUMED(15.40): seen in the official game for Divine Barrage and Thousand
-- Fist Blows; the client marks them all alike.
local AIM_REACH = 7

local function spot(player, range, pointed)
	local place = pointed.place
	local here = player:getPosition()
	if pointed.at == "self" then
		return here
	elseif not place then
		local target = old(native.target_of(player))
		if not target then
			return here
		end
		place = target:getPosition()
	end
	if place and place.z == here.z and here:getDistance(place) <= (range or AIM_REACH)
		and native.tile_exists(place.x, place.y, place.z)
		and native.clear_line(here.x, here.y, here.z, place.x, place.y, place.z) then
		return place
	end
end

-- Where a wave, a beam or a sweep goes: ahead, unless the player points it at
-- the cursor or at its target. It does not turn for that.
-- ASSUMED(15.40): from an article on the announcement (tibiarealm.com), a place
-- on a diagonal is east or west. That the longer side decides elsewhere, and
-- that without a target it goes ahead, is ours.
local function towards(player, pointed)
	local place = pointed.place
	if pointed.at == "target" then
		local target = old(native.target_of(player))
		place = target and target:getPosition()
	end
	local here = player:getPosition()
	if not place or (place.x == here.x and place.y == here.y) then
		return ahead(player)
	end
	local x, y = place.x - here.x, place.y - here.y
	local direction
	if math.abs(x) >= math.abs(y) then
		direction = x > 0 and DIRECTION_EAST or DIRECTION_WEST
	else
		direction = y > 0 and DIRECTION_SOUTH or DIRECTION_NORTH
	end
	return Variant(parts.next_to(here, direction))
end

-- Who or what a spell a player says is for. Nothing when it is not possible.
local function aim(spell, player, param, pointed)
	local facts = spell.facts
	if facts.isSelfTarget then
		local variant = Variant(player:getId())
		variant.text = param
		return variant
	elseif facts.aimed then
		local place = spot(player, facts.range, pointed)
		if not place then
			fizzle(player, parts.messages[RETURNVALUE_DESTINATIONOUTOFREACH])
			return
		end
		return Variant(place)
	elseif facts.needTarget or facts.needCasterTargetOrDirection then
		local target
		if param and facts.hasPlayerNameParam then
			target = Player(param)
			if not target or native.hides_from(target, player) then
				fizzle(player, "A player with this name is not online.")
				return
			end
		else
			target = old(native.target_of(player))
		end
		if not target then
			if facts.needCasterTargetOrDirection then
				return ahead(player)
			end
			fizzle(player, "You can only use it on creatures.")
			return
		end
		if facts.allowOnSelf == false and target == player then
			fizzle(player, "Sorry, not possible.")
			return
		end
		local at = target:getPosition()
		if not native.may_cast_at(player, spell.rules, at.x, at.y, at.z) then
			return
		end
		return Variant(target:getId())
	elseif facts.hasParams then
		local variant = Variant(param or "")
		if not facts.needDirection then
			return variant
		end
		variant.pos = (facts.unturned and ahead(player) or towards(player, pointed)).pos
		return variant
	elseif facts.needDirection then
		return facts.unturned and ahead(player) or towards(player, pointed)
	end
	return Variant(player:getPosition())
end

local function say_spell(spell, player, param, text, pointed)
	local facts = spell.facts
	if facts.isEnabled == false then
		return true
	end
	if not suits(player, spell) then
		fizzle(player, "Your vocation cannot use this spell.")
		return true
	end
	if facts.needLearn and not player:hasLearnedSpell(facts.name) then
		fizzle(player, "You need to learn this spell first.")
		return true
	end
	if not native.may_cast(player, spell.rules) then
		return true
	end
	local variant = aim(spell, player, param, pointed)
	if variant then
		cast(spell, player, variant, text)
	end
	return true
end

-- The words of a spell, with what comes after them for those that take it.
-- `at` is "place", "target" or "self", if the client says where to.
-- Says whether it was one.
function kinetix.hooks.say(who, text, at, x, y, z)
	local said = text:lower():gsub("%s+", " "):match("^%s*(.-)%s*$")
	local start, rest = said, nil
	while start and #start > 0 do
		local spell = #start <= longest and words[start]
		if spell then
			local param
			if rest then
				if not spell.facts.hasParams then
					return false
				end
				param = rest:match('^"([^"]*)"?$') or rest:match("^[^%s\"]+$")
				if not param then
					return false
				end
			end
			if not kinetix.can_run(spell.number) then
				native.log("debug", spell.facts.name .. " cannot be cast yet")
				native.tell(who, "failure", "This spell is not available yet.")
				return true
			end
			local pointed = { at = at, place = at == "place" and Position(x, y, z) or nil }
			return say_spell(spell, old(who), param, text, pointed)
		end
		start = start:match("^(.*) [^ ]+$")
		rest = start and said:sub(#start + 2)
	end
	return false
end

local uncast = {} -- told about already

-- A monster casts one of these.
function kinetix.hooks.cast(who, target, name, least, most)
	local spell = runes[name:lower()] or names[name:lower()]
	if not spell or not kinetix.can_run(spell.number) then
		if not uncast[name] then
			uncast[name] = true
			native.log("warn", ("monsters cannot cast '%s': %s"):format(name, spell and "it needs what does not exist yet" or "nobody made it"))
		end
		return
	end
	local creature, facts, variant = old(who), spell.facts, nil
	target = old(target)
	if not creature then
		return
	end
	if facts.isSelfTarget then
		variant = Variant(creature:getId())
	elseif facts.needTarget or facts.needCasterTargetOrDirection then
		if target then
			variant = Variant(target:getId())
		elseif facts.needCasterTargetOrDirection then
			variant = ahead(creature)
		else
			return
		end
	elseif facts.needDirection then
		variant = ahead(creature)
	else
		variant = Variant(creature:getPosition())
	end
	local before = combat.amount
	combat.amount = (least > 0 or most > 0) and { least, most } or nil
	local ok, reason = pcall(spell.run, creature, variant)
	combat.amount = before
	if not ok then
		error(reason, 0)
	end
end

-- Spells with words that a player may use.
function Player:getInstantSpells()
	local list = {}
	for _, spell in pairs(names) do
		local facts = spell.facts
		if facts.words and facts.words:sub(1, 1) ~= "#" and suits(self, spell) then
			list[#list + 1] = {
				name = facts.name, words = facts.words, level = facts.level or 0, mlevel = facts.magicLevel or 0,
				mana = facts.mana or 0, manapercent = facts.manaPercent or 0,
			}
		end
	end
	table.sort(list, function(one, other)
		return one.name < other.name
	end)
	return list
end

-- "druids and sorcerers", for the text of a rune.
local function plural_of(vocations)
	local list = {}
	for name in pairs(vocations or {}) do
		-- Those promoted go without saying.
		if not name:find(" ") then
			list[#list + 1] = name .. "s"
		end
	end
	table.sort(list)
	if #list < 2 then
		return list[1] or ""
	end
	return table.concat(list, ", ", 1, #list - 1) .. " and " .. list[#list]
end

function parts.has_spell(name)
	return (names[name:lower()] or runes[name:lower()]) ~= nil
end

local function use_rune(spell, player, item, target, x, y, z)
	if not suits(player, spell) then
		return fizzle(player, "Your vocation cannot use this rune.")
	end
	if not native.may_cast(player, spell.rules) or not native.may_cast_at(player, spell.rules, x, y, z) then
		return
	end
	local variant
	if spell.facts.needTarget then
		local other = target and native.class_of(target) == 0 and target or native.tile_creatures(x, y, z)[1]
		variant = other and Variant(old(other):getId())
		if not variant then
			return fizzle(player, "You can only use it on creatures.")
		end
	else
		variant = Variant(Position(x, y, z))
	end
	variant.item = target and native.class_of(target) == 1 and target or nil
	if not cast(spell, player, variant) then
		return
	end
	local kind = native.item(item, "type")
	if kind and not native.practises(player) then
		local left = native.item(item, "count")
		native.note_supply(player, kind)
		if native.type(kind, "stackable") or left <= 1 then
			native.remove(item, 1)
		else
			native.become(item, kind, left - 1)
		end
	end
end

function Spell:register()
	local facts, run = self.facts, self.run
	if not facts.name or type(run) ~= "function" then
		error("the spell has no name or no onCastSpell", 2)
	end
	local list = self.rune and runes or names
	local known = list[facts.name:lower()]
	if known and known.ours and not self.ours then
		-- One written for this server takes the place of that of Canary.
		return true
	end
	list[facts.name:lower()] = self
	self.rules = rules_of(self)
	if self.rune then
		self.number = kinetix.keep(function(player, item, _, _, _, target, x, y, z)
			use_rune(self, old(player), item, target, x, y, z)
			return true
		end, run)
		native.note_rune(facts.runeId, facts.level or 0, facts.magicLevel or 0, plural_of(facts.vocations))
		native.answer("use", "type", facts.runeId, self.number, true)
		return true
	end
	self.number = kinetix.keep(run)
	if facts.id then
		local who = {}
		for name in pairs(facts.vocations or {}) do
			who[#who + 1] = name
		end
		native.note_spell(facts.name, self.rules, who, facts.needLearn and "spell." .. facts.name:lower() or nil)
	end
	local said = facts.words and facts.words:lower()
	-- Those of monsters have words nobody can say.
	if said and said ~= "" and said:sub(1, 1) ~= "#" then
		words[said] = words[said] or self
		longest = math.max(longest, #said)
	end
	return true
end

------------------------------------------------------------ of this server

local NOTHING = { 0, 0 }
local share = 1 -- how much of its strength a blow has now
local mending -- who an area heals now

-- How much a spell does, always with what the level gives. Says also what the
-- combat has to ask it with.
local function formula(told)
	local amount = told.damage or told.heal
	local sign = told.damage and -1 or 1
	local spends = told.harmony == "spends"
	if type(amount) == "function" then
		local function by_function(player, level, magic, skill, attack)
			local least, most = amount({
				player = native.as_class(player, 0), level = level, magic = magic, skill = skill, attack = attack,
				base = native.flat_bonus(level), on_self = mending == nil or mending == player,
			})
			if type(least) ~= "number" or type(most) ~= "number" then
				error(("the amount of '%s' must be two numbers"):format(told.name), 0)
			end
			least, most = math.max(0, least) * share, math.max(0, most) * share
			if spends then
				least, most = player:getHarmonyDamage(least, most)
			end
			return sign * least, sign * most
		end
		if told.damage and told.element == COMBAT_PHYSICALDAMAGE and not told.rune then
			-- Of the weapon, whose own element takes part.
			return CALLBACK_PARAM_SKILLVALUE, function(player, skill, attack)
				return by_function(player, player:getLevel(), player:getMagicLevel(), skill, attack)
			end
		end
		return CALLBACK_PARAM_LEVELMAGICVALUE, function(player, level, magic)
			return by_function(player, level, magic, native.weapon_facts(player))
		end
	end
	local plus, times, at_least = amount.plus or NOTHING, amount.times or 1, amount.at_least or NOTHING
	local function finished(player, least, most)
		least, most = math.max(at_least[1], least * times) * share, math.max(at_least[2], most * times) * share
		if spends then
			least, most = player:getHarmonyDamage(least, most)
		end
		return sign * least, sign * most
	end
	local by_magic = amount.magic or NOTHING
	-- What the client tells as the base power of a spell is what it does on
	-- average with magic level 19, before what the level gives.
	-- ASSUMED(15.40): the formula is not public. This one gives, within 3%, the
	-- averages players measured of some thirty spells and runes, from 15 to 2000.
	local magic_power, wide = amount.magic_power or 0, amount.spread or 0.1
	if not (amount.distance or amount.skill or amount.attack or amount.skill_attack or amount.power) then
		return CALLBACK_PARAM_LEVELMAGICVALUE, function(player, level, magic)
			local base = native.flat_bonus(level) + (magic_power > 0 and magic_power * (magic + 6) / 25 or 0)
			local spread = magic_power > 0 and base * wide or 0
			return finished(player, base - spread + magic * by_magic[1] + plus[1], base + spread + magic * by_magic[2] + plus[2])
		end
	end
	local by_skill, by_attack = amount.skill or NOTHING, amount.attack or NOTHING
	-- ASSUMED(15.40): not public either. It is what players found for knights and
	-- monks; the client only says that the skill and the weapon count.
	local by_both, power = amount.skill_attack or NOTHING, amount.power or 0
	local by_distance = amount.distance or NOTHING
	return CALLBACK_PARAM_SKILLVALUE, function(player, skill, attack)
		local base = native.flat_bonus(player:getLevel()) + power * (skill * attack / 1000 + 1 / 6)
		local magic = amount.magic and player:getMagicLevel() or 0
		-- Of distance fighting, whatever is in hand.
		local distance = amount.distance and player:getEffectiveSkillLevel(SKILL_DISTANCE) or 0
		-- A power is told as it is on average.
		local spread = power > 0 and base * wide or 0
		return finished(player,
			base - spread + skill * by_skill[1] + attack * by_attack[1] + skill * attack * by_both[1] + magic * by_magic[1] + distance * by_distance[1] + plus[1],
			base + spread + skill * by_skill[2] + attack * by_attack[2] + skill * attack * by_both[2] + magic * by_magic[2] + distance * by_distance[2] + plus[2])
	end
end

local SLOWEST = 40 -- nobody gets slower than this

-- What stays on who is reached.
local function conditions_of(told)
	local list = {}
	local function add(kind, lasts, parameters)
		local condition = Condition(kind)
		if lasts then
			condition:setTicks(lasts)
		end
		for parameter, value in pairs(parameters) do
			condition:setParameter(parameter, value)
		end
		list[#list + 1] = condition
		return condition
	end
	local over_time, light, regeneration = told.over_time, told.light, told.regeneration
	if told.haste then
		add(CONDITION_HASTE, told.haste.lasts, {}):setFormula(told.haste.times, told.haste.plus, told.haste.times, told.haste.plus)
	end
	if told.slows then
		add(CONDITION_PARALYZE, told.slows.lasts, {}):setFormula(told.slows.times, SLOWEST, told.slows.times, SLOWEST)
	end
	if over_time then
		local condition = add(over_time.condition, nil, { [CONDITION_PARAM_DELAYED] = 1 })
		for _, hit in ipairs(over_time.hits) do
			condition:addDamage(1, over_time.every, hit)
		end
	end
	if light then
		add(CONDITION_LIGHT, light.lasts, { [CONDITION_PARAM_LIGHT_LEVEL] = light.level, [CONDITION_PARAM_LIGHT_COLOR] = light.color })
	end
	if regeneration then
		add(CONDITION_REGENERATION, regeneration.lasts, {
			[CONDITION_PARAM_HEALTHGAIN] = regeneration.health, [CONDITION_PARAM_HEALTHTICKS] = regeneration.every,
			[CONDITION_PARAM_BUFF_SPELL] = 1,
		})
	end
	return list
end

-- Heals who an area reaches. Monsters are left out, but for the summons of
-- players and those the spell names.
local function mends(told)
	local touch = Combat()
	touch:setCallback(formula(told))
	touch:setParameter(COMBAT_PARAM_TYPE, COMBAT_HEALING)
	if told.cures then
		touch:setParameter(COMBAT_PARAM_DISPEL, told.cures)
	end
	touch:setParameter(COMBAT_PARAM_AGGRESSIVE, 0)
	return function(player, other)
		local leads = native.master_of(other) or other
		if native.monster_key(leads) and not (told.also_heals and told.also_heals[other:getName():lower()]) then
			return
		end
		mending = other
		local ok, reason = pcall(touch.execute, touch, player, Variant(other:getId()))
		mending = nil
		if not ok then
			error(reason, 0)
		end
	end
end

-- Walls and plants somebody makes stand for a while and tell who made them.
-- Where nobody fights, they are those that stop everyone but harm no one.
local calm = { [ITEM_MAGICWALL] = ITEM_MAGICWALL_SAFE, [ITEM_WILDGROWTH] = ITEM_WILDGROWTH_SAFE }

local function stands(told)
	return function(player, position)
		local tile = Tile(position)
		if not tile or tile:hasFlag(TILESTATE_FLOORCHANGE) then
			return
		end
		local kind = told.leaves
		if native.realm() == "open-pvp" or Game.getWorldType() == WORLD_TYPE_NO_PVP then
			kind = calm[kind] or kind
		end
		local item = Game.createItem(kind, 1)
		item:setExpertPvpFieldContext(player)
		item:setDuration(told.lasts[1], told.lasts[2])
		item:setAttribute(ITEM_ATTRIBUTE_DESCRIPTION, "Casted by: " .. player:getName())
		tile:addItemEx(item, FLAG_NOLIMIT)
	end
end

local MOST_LINKS = 12 -- targets, whatever the wheel adds

-- What the table of a spell says, in the parts those of Canary are made of, so
-- that both follow the same rules.
local function blow_of(told, area)
	local blow = Combat()
	local wears = false
	local heals_area = told.heal and area
	if (told.damage or told.heal) and not heals_area then
		blow:setCallback(formula(told))
		local amount = told.damage
		if type(amount) == "table" then
			wears = (amount.attack or amount.skill_attack or amount.power) ~= nil
		else
			wears = amount and told.element == COMBAT_PHYSICALDAMAGE and not told.rune
		end
	end
	for parameter, value in pairs({
		[COMBAT_PARAM_TYPE] = not heals_area and (told.heal and COMBAT_HEALING or told.element) or false,
		[COMBAT_PARAM_EFFECT] = told.effect or false,
		[COMBAT_PARAM_DISTANCEEFFECT] = told.missile or false,
		[COMBAT_PARAM_DISPEL] = not heals_area and told.cures or false,
		[COMBAT_PARAM_CREATEITEM] = not told.lasts and told.leaves or false,
		[COMBAT_PARAM_CHAIN_EFFECT] = told.chain and told.chain.effect or false,
		-- Armor is against what is physical, and only the attack of a weapon
		-- wears it.
		[COMBAT_PARAM_BLOCKARMOR] = told.damage and told.element == COMBAT_PHYSICALDAMAGE and 1 or false,
		[COMBAT_PARAM_USECHARGES] = wears and 1 or false,
	}) do
		if value then
			blow:setParameter(parameter, value)
		end
	end
	blow:setParameter(COMBAT_PARAM_AGGRESSIVE, (told.hurts or told.only_enemies) and 1 or 0)
	if area then
		blow:setArea(createCombatArea(area, area.diagonal))
	end
	for _, condition in ipairs(conditions_of(told)) do
		blow:addCondition(condition)
	end
	local reached = told.reached
	if heals_area then
		blow:setCallback(CALLBACK_PARAM_TARGETCREATURE, mends(told))
	elseif reached then
		blow:setCallback(CALLBACK_PARAM_TARGETCREATURE, function(player, other)
			local wheel = native.spell_wheel(player, told.id or 0)
			reached(native.as_class(player, 0), native.as_class(other, 0), {
				upgrades = wheel and wheel[1] or 0, stage = wheel and wheel[2] or 0, longer = wheel and wheel[6] or 0,
			})
		end)
	end
	if told.lasts then
		blow:setCallback(CALLBACK_PARAM_TARGETTILE, stands(told))
	end
	local links = told.chain
	if links then
		blow:setCallback(CALLBACK_PARAM_CHAINVALUE, function(player)
			local more = native.spell_wheel(player, told.id or 0)
			local targets, reach = blow.targets or links.targets, links.reach
			if more then
				targets, reach = targets + more[4], math.min(2 * reach, reach + more[5])
			end
			return math.min(MOST_LINKS, targets), reach, false
		end)
		if links.picks then
			blow:setCallback(CALLBACK_PARAM_CHAINPICKER, function(_, other)
				return links.picks(native.as_class(other, 0))
			end)
		end
	end
	return blow
end

-- Beams that get longer with the Beam Mastery, which has no spell of its own
-- in the wheel: it comes with the Great Death Beam.
local BEAMS, BEAM_MASTERY = { [22] = true, [23] = true }, 260

local function is_wider(player, spell)
	local known = native.spell_wheel(player, spell)
	if known and BEAMS[spell] then
		return native.spell_wheel(player, BEAM_MASTERY)[2] > 0
	end
	return known ~= nil and known[3] > 0
end

local strike_options = { at = true, area = true, times = true, targets = true }

-- A blow for each number of hits that a spell may leave, one drawn at each cast.
local function drawn_blow(told, area)
	local over_time = told.over_time
	if not (over_time and over_time.fewest) then
		return blow_of(told, area)
	end
	local blows = {}
	for times = over_time.fewest, #over_time.hits do
		local one = setmetatable({
			over_time = { condition = over_time.condition, every = over_time.every, hits = { unpack(over_time.hits, 1, times) } },
		}, { __index = told })
		blows[#blows + 1] = blow_of(one, area)
	end
	return {
		execute = function(_, player, variant)
			return blows[math.random(#blows)]:execute(player, variant)
		end,
	}
end

-- What a spell does each time it is cast.
local function runner(told)
	local usual = drawn_blow(told, told.area)
	local wider = told.wider and blow_of(told, told.wider)
	local drawn = {} -- blows on other areas, by their drawing

	local function blow_on(area)
		if not drawn[area] then
			local good, wanted = kinetix.drawing(area)
			if not good then
				error("'area' must be " .. wanted, 0)
			end
			drawn[area] = blow_of(told, good)
		end
		return drawn[area]
	end

	local function plain(player, variant)
		return (wider and is_wider(player, told.id) and wider or usual):execute(player, variant)
	end
	if told.haste then
		local alone = plain
		function plain(player, variant)
			parts.abilities.hasten(player, told.haste)
			return alone(player, variant)
		end
	end
	if not told.cast then
		return plain
	end

	return function(player, variant)
		local own, struck = native.as_class(player, 0), false
		local casting = combat.casting
		local target = variant.number and Creature(variant.number)
		local wheel = native.spell_wheel(player, told.id or 0) or { 0, 0, 0, 0, 0, 0 }
		local x, y, z = native.creature_position(target or player)
		if variant.pos then
			x, y, z = variant.pos.x, variant.pos.y, variant.pos.z
		end
		local now = {
			player = own, target = target and native.as_class(target, 0) or nil, at = kinetix.position(x, y, z),
			item = variant.item, text = variant.text or variant.string,
			upgrades = wheel[1], stage = wheel[2], longer = wheel[6],
		}
		function now.refuse(_, text)
			return fizzle(player, text)
		end
		-- Does what the table says, now or later: somewhere else, on another
		-- area, on more targets or with a part of the strength.
		function now.strike(_, given)
			struck = true
			given = given or {}
			for option in pairs(given) do
				if not strike_options[option] then
					error(("strike has no option '%s'"):format(tostring(option)), 2)
				end
			end
			local there = variant
			if given.at then
				there = Variant(given.at)
				there.cast = variant.cast
			end
			if not native.creature(player, "kind") then
				return false
			end
			local blow = given.area and blow_on(given.area)
			local before, cast_before = share, combat.casting
			share, combat.casting = given.times or 1, casting
			usual.targets = given.targets
			local ok, done
			if blow then
				ok, done = pcall(blow.execute, blow, player, there)
			else
				ok, done = pcall(plain, player, there)
			end
			share, combat.casting, usual.targets = before, cast_before, nil
			if not ok then
				error(done, 0)
			end
			return done
		end
		local answer = told.cast(now)
		if answer == false then
			return false
		end
		return answer == true or struck or now:strike()
	end
end

-- Makes items, some of them out of others. What the player cannot carry lies at
-- its feet.
local function maker(told)
	local item, count, from = told.makes.item, told.makes.count, told.makes.from
	return function(player)
		if from and not player:removeItem(from, 1, -1) then
			player:sendCancelMessage(RETURNVALUE_YOUNEEDAMAGICITEMTOCASTSPELL)
			player:getPosition():sendMagicEffect(CONST_ME_POFF)
			return false
		end
		local made = player:addItem(item, count)
		if not made then
			if from then
				player:addItem(from, 1)
			end
			error(("'%s' cannot make the item %d"):format(told.name, item), 0)
		end
		if count == 1 and made:hasAttribute(ITEM_ATTRIBUTE_DURATION) then
			made:decay()
		end
		player:getPosition():sendMagicEffect(told.effect)
		return true
	end
end

-- The client 15.40 numbers the sound of a spell or rune as 1000 and its number,
-- and has them for these (`sounds.dat`, types 1 to 3). The newer ones have none.
local sounds = {}
for first, last in ([[
	1-33 36 38 39 42-45 49-51 54-57 59 61 62 71-78 80-94 105-107 110-135 138-160
	166-169 172-180 194-197 237-245
]]):gmatch("(%d+)%-?(%d*)") do
	for number = tonumber(first), tonumber(last) or tonumber(first) do
		sounds[number] = 1000 + number
	end
end

local of_runes = {}
for _, told in ipairs(kinetix.spells) do
	if told.rune and told.id then
		of_runes[told.id] = true
	end
end

-- The number of a rune is also that of the spell that makes it, but the sound
-- is of using it: the client counts them as attacks and cures.
local function sound_of(told)
	return not (told.makes and of_runes[told.id]) and sounds[told.id] or nil
end

local harmonies = { gathers = MonkSpell_Builder, spends = MonkSpell_Spender }

for _, told in ipairs(kinetix.spells) do
	local makes = told.makes and maker(told)
	local spell = Spell(told.rune and "rune" or "instant")
	local open = told.needs_open_tile
	if told.rune and open == nil then
		open = told.area == nil
	end
	local by_name = told.aim == "named"
	spell.ours = true
	spell.sound = sound_of(told)
	spell.facts = {
		name = told.name, id = told.id or nil, words = told.words, runeId = told.item, level = told.level,
		magicLevel = told.magic_level, mana = told.mana, soul = told.soul, range = told.range, isPremium = told.premium,
		vocations = told.vocations, isAggressive = told.hurts, solid = open or nil,
		cooldown = told.cooldown, group = groups[told.group], group_cooldown = told.group_cooldown,
		second_group = groups[told.second_group], second_cooldown = told.second_cooldown,
		isSelfTarget = told.aim == "self", needTarget = told.aim == "target" or by_name,
		allowOnSelf = not by_name, hasPlayerNameParam = by_name, hasParams = by_name or told.text,
		aimed = told.aim == "spot", creature = told.needs_free_tile,
		needDirection = told.aim == "ahead" or told.aim == "only ahead", unturned = told.aim == "only ahead",
		needCasterTargetOrDirection = told.aim == "target or ahead",
		needWeapon = told.weapon, needLearn = told.learned, monkSpellType = harmonies[told.harmony],
	}
	spell.run = makes or runner(told)
	spell:register()
end
