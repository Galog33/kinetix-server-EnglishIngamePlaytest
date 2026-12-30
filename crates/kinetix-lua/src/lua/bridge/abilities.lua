-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What spells of this server ask of creatures: strength, shields, summons,
-- stances and the like. Added to the own API of kinetix.lua, on top of what the
-- classes of Canary already know.
local kinetix, parts = ...
local native, classes = kinetix.native, parts.classes
local old = classes.old
local Creature, world, Item = kinetix.members.creature, kinetix.members.world, kinetix.members.item

local abilities = {}

local function own(creature)
	return native.as_class(creature, 0)
end

local function milliseconds(seconds, name)
	if type(seconds) ~= "number" or seconds <= 0 or seconds > 7 * 86400 then
		error((name or "seconds") .. " must be a time in seconds", 3)
	end
	return math.floor(seconds * 1000 + 0.5)
end

local function whole(value, name, first, last)
	if type(value) ~= "number" or value % 1 ~= 0 or value < first or value > last then
		error(("%s must be a whole number from %d to %d"):format(name, first, last), 3)
	end
	return value
end

local function only(given, known, what)
	if type(given) ~= "table" then
		error(what .. " needs a table", 3)
	end
	for option in pairs(given) do
		if not known[option] then
			error(("%s has no option '%s'"):format(what, tostring(option)), 3)
		end
	end
end

---------------------------------------------------------------- who it is

function Creature:is_monster()
	return native.monster_key(self) ~= nil
end

-- A fact of the kind of monster it is, such as "mana", "distance",
-- "convinceable" or "health". Nothing for who is no monster.
function Creature:monster(fact)
	local key = native.monster_key(self)
	return key and native.monster_kind(key, fact)
end

-- The same of any monster, by its name.
function world.monster_fact(name, fact)
	return native.monster_kind(name, fact)
end

-- Whether it is one of the bosses with a reward chest.
function Creature:is_great_boss()
	return self:is_monster() and old(self):getType():isRewardBoss()
end

-- Turns a monster into another kind, where it stands: whoever hurt it before
-- still counts. It gets the health of the new kind or, with `keeps_health`,
-- what it had. Returns the kind it was, to turn it back.
function Creature:become(kind, keeps_health)
	local before = native.monster_key(self)
	if not native.monster_kind(kind, "name") then
		error(("there is no monster '%s'"):format(tostring(kind)), 2)
	end
	return before and native.become_monster(self, kind, not keeps_health) and before or nil
end

function Creature:master()
	return native.master_of(self)
end

function Creature:summons()
	return native.summons(self)
end

function Creature:has_black_skull()
	return native.creature(self, "skull") == SKULL_BLACK
end

-- A skill with everything that changes it now: "fist", "club", "sword", "axe",
-- "distance", "shielding" or "fishing".
local skills = { fist = 0, club = 1, sword = 2, axe = 3, distance = 4, shielding = 5, fishing = 6 }

function Creature:skill(name)
	local known = native.skill(self, skills[name] or error(("there is no skill '%s'"):format(tostring(name)), 2))
	return known and known[2] or 0
end

-- Defense of the shield it holds; nothing without one.
function Creature:shield_defense()
	local held = native.worn(self, CONST_SLOT_LEFT)
	local kind = held and native.item(held, "type")
	if kind and native.type(kind, "arm") == WEAPON_SHIELD then
		return native.type(kind, "defense") or 0
	end
end

-- In deep water some magic does not work.
function Creature:swims()
	return isSwimming(old(self))
end

function Creature:may_find(other)
	return native.may_find(self, other)
end

-- Whether the bestiary has everything about a kind of monster.
function Creature:knows_monster(other)
	return old(self):isMonsterBestiaryUnlocked(old(other):getType():raceId())
end

-- How many have to be killed to know everything about it.
function Creature:kills_to_know()
	return old(self):getType():BestiarytoKill() or 0
end

------------------------------------------------------------------- strength

local add = {
	melee = CONDITION_PARAM_SKILL_MELEE, fist = CONDITION_PARAM_SKILL_FIST, distance = CONDITION_PARAM_SKILL_DISTANCE,
	shielding = CONDITION_PARAM_SKILL_SHIELD, magic = CONDITION_PARAM_STAT_MAGICPOINTS,
	fishing = CONDITION_PARAM_SKILL_FISHING,
	-- in hundredths of a percent
	life_leech = CONDITION_PARAM_SKILL_LIFE_LEECH_AMOUNT, mana_leech = CONDITION_PARAM_SKILL_MANA_LEECH_AMOUNT,
}
local multiply = {
	melee = CONDITION_PARAM_SKILL_MELEEPERCENT, fist = CONDITION_PARAM_SKILL_FISTPERCENT,
	distance = CONDITION_PARAM_SKILL_DISTANCEPERCENT, shielding = CONDITION_PARAM_SKILL_SHIELDPERCENT,
	dealt = CONDITION_PARAM_BUFF_DAMAGEDEALT, received = CONDITION_PARAM_BUFF_DAMAGERECEIVED,
}

local function afflict(who, kind, slot, lasts, parameters)
	local condition = Condition(kind, CONDITIONID_COMBAT, slot)
	condition:setTicks(lasts)
	for parameter, value in pairs(parameters) do
		condition:setParameter(parameter, value)
	end
	condition:setParameter(CONDITION_PARAM_BUFF_SPELL, true)
	return old(who):addCondition(condition)
end

-- Changes its skills and the damage it deals and takes for some seconds, or
-- until told if `lasts` is left out: { slot = 2, lasts = 120, plus = { shielding =
-- 3 }, times = { dealt = 0.85 } }. What is in a slot takes the place of what
-- was there.
function Creature:strengthen(given)
	only(given, { slot = 1, lasts = 1, plus = 1, times = 1 }, "strengthen")
	local parameters = {}
	for name, value in pairs(given.plus or {}) do
		parameters[add[name] or error(("nothing is added to '%s'"):format(tostring(name)), 2)] = value
	end
	for name, value in pairs(given.times or {}) do
		parameters[multiply[name] or error(("nothing multiplies '%s'"):format(tostring(name)), 2)] = math.floor(value * 100 + 0.5)
	end
	local slot = whole(given.slot, "slot", 0, 2 ^ 31)
	return afflict(self, CONDITION_ATTRIBUTES, slot, given.lasts and milliseconds(given.lasts, "lasts") or -1, parameters)
end

function Creature:end_strength(slot)
	return native.end_condition(self, CONDITION_ATTRIBUTES, CONDITIONID_COMBAT, whole(slot, "slot", 0, 2 ^ 31))
end

local function by_element(percents)
	local list = {}
	for name, percent in pairs(percents or {}) do
		local element = kinetix.checks.elements[name] or error(("there is no element '%s'"):format(tostring(name)), 3)
		list[element] = whole(percent, name, 1, 100)
	end
	return list
end

local doubles = { kills = "doubles_kills", loot = "doubles_loot" }

-- What a concoction does for some seconds, all in percent: { item = 36724,
-- lasts = 3600, critical = 5, charms = 5, resists = { fire = 8 }, pierces =
-- { fire = 8 }, doubles = "loot" }. The time counts only in the game, and death
-- does not end it. Drinking the same again starts it over.
function Creature:concoct(given)
	only(given, { item = 1, lasts = 1, critical = 1, charms = 1, resists = 1, pierces = 1, doubles = 1 }, "concoct")
	local strength = {
		critical_chance = whole(given.critical or 0, "critical", 0, 100) * 100,
		charm_chance = whole(given.charms or 0, "charms", 0, 100),
		resistances = by_element(given.resists),
		pierces = by_element(given.pierces),
	}
	if given.doubles then
		strength[doubles[given.doubles] or error(("nothing doubles '%s'"):format(tostring(given.doubles)), 2)] = true
	end
	local works = native.afflict(self, native.affliction({
		kind = CONDITION_CONCOCTION, variant = whole(given.item, "item", 1, 65535),
		lasts = milliseconds(given.lasts, "lasts"), strength = strength,
	}))
	if works then
		native.show_concoction(self, given.item, math.floor(given.lasts))
	end
	return works
end

-- Seconds a concoction still works; zero for one that does not.
function Creature:concoction_left(item)
	return native.concoction_left(self, whole(item, "item", 1, 65535))
end

-- It fights only for practice until told otherwise: potions, runes and
-- ammunition are not used up, nothing is learned and spells that ask for soul
-- points do not work.
function Creature:practise(practises)
	native.practise(self, practises == true)
end

-- Gives health or mana every so many seconds: { slot = 1, health = 20, every =
-- 2, lasts = 120 }.
function Creature:regenerate(given)
	only(given, { slot = 1, health = 1, mana = 1, every = 1, lasts = 1 }, "regenerate")
	local every, parameters = milliseconds(given.every, "every"), {}
	if given.health then
		parameters[CONDITION_PARAM_HEALTHGAIN], parameters[CONDITION_PARAM_HEALTHTICKS] = given.health, every
	end
	if given.mana then
		parameters[CONDITION_PARAM_MANAGAIN], parameters[CONDITION_PARAM_MANATICKS] = given.mana, every
	end
	return afflict(self, CONDITION_REGENERATION, whole(given.slot, "slot", 0, 2 ^ 31), milliseconds(given.lasts, "lasts"), parameters)
end

-- Makes it faster for some seconds: { plus = 80, lasts = 3600 }. What makes it
-- faster or slower later takes the place of this, unless it has another `slot`.
-- Without `lasts` it stays until `end_haste` with the same slot.
function Creature:hasten(given)
	only(given, { plus = 1, lasts = 1, slot = 1 }, "hasten")
	if not given.lasts and not given.slot then
		error("hasten needs 'lasts', or a 'slot' to be ended by", 2)
	end
	local condition = Condition(CONDITION_HASTE, CONDITIONID_COMBAT, whole(given.slot or 0, "slot", 0, 2 ^ 31))
	condition:setParameter(CONDITION_PARAM_SPEED, whole(given.plus, "plus", 1, 1000))
	condition:setTicks(given.lasts and milliseconds(given.lasts, "lasts") or -1)
	return old(self):addCondition(condition)
end

function Creature:end_haste(slot)
	return native.end_condition(self, CONDITION_HASTE, CONDITIONID_COMBAT, whole(slot, "slot", 1, 2 ^ 31))
end

-- Makes it shine for some seconds: { level = 6, color = 198, lasts = 3600 }.
function Creature:shine(given)
	only(given, { level = 1, color = 1, lasts = 1 }, "shine")
	local condition = Condition(CONDITION_LIGHT)
	condition:setParameter(CONDITION_PARAM_LIGHT_LEVEL, whole(given.level, "level", 1, 15))
	condition:setParameter(CONDITION_PARAM_LIGHT_COLOR, whole(given.color, "color", 0, 255))
	condition:setTicks(milliseconds(given.lasts, "lasts"))
	return old(self):addCondition(condition)
end

local ills = {
	poison = CONDITION_POISON, fire = CONDITION_FIRE, energy = CONDITION_ENERGY, bleeding = CONDITION_BLEEDING,
	paralysis = CONDITION_PARALYZE, drunkenness = CONDITION_DRUNK, drowning = CONDITION_DROWN,
	freezing = CONDITION_FREEZING, dazzle = CONDITION_DAZZLED, curse = CONDITION_CURSED,
}

-- They hold or weaken it, and end only by name.
local holds = {
	roots = CONDITION_ROOTED, fear = CONDITION_FEARED, powerless = CONDITION_POWERLESS,
	["lesser hex"] = CONDITION_LESSERHEX, ["intense hex"] = CONDITION_INTENSEHEX, ["greater hex"] = CONDITION_GREATERHEX,
}

local function ill(name)
	return ills[name] or error(("there is no ill '%s'"):format(tostring(name)), 3)
end

-- Whether it has an ill now.
function Creature:is_ill(name)
	return native.condition(self, holds[name] or ill(name)) ~= nil
end

-- Ends what harms it: the ills named, or all of them. What holds it, "roots",
-- "fear" and "powerless", and the hexes ("lesser hex", "intense hex", "greater hex") end
-- only if named.
function Creature:cure(...)
	for _, name in ipairs({ ... }) do
		native.end_condition(self, holds[name] or ill(name))
	end
	if select("#", ...) == 0 then
		for _, kind in pairs(ills) do
			native.end_condition(self, kind)
		end
	end
end

-- An ill that lasts for some seconds: "roots", "fear", "drunkenness" and the
-- like. "poison", "fire", "bleeding" and what else hurts takes how much each
-- time: afflict("poison", 6, { 50, 45, 40 }) hurts every six seconds.
function Creature:afflict(name, seconds, hits)
	if hits then
		return native.afflict(self, native.affliction({
			kind = ills[name] or ill(name), rounds = hits, every = milliseconds(seconds), delayed = true,
		}))
	end
	local condition = Condition(holds[name] or ill(name))
	condition:setTicks(milliseconds(seconds))
	return old(self):addCondition(condition)
end

-- One of the hexes of monsters, with all that it does: "lesser", "intense" or
-- "greater". Only `cure` ends it before its time.
function Creature:put_hex(name, seconds)
	return old(self):addCondition(kinetix.hex(name, milliseconds(seconds)))
end

-- What the place it is in does to a player until told otherwise, all in
-- percent: { name = "taint bonus", harm = 14, experience = 4.5, again = 7.8 }.
-- Everything but players does so much more damage to it. In exchange it learns
-- more from kills, and what it kills may leave everything once more. The name is
-- told beside what was left. With nothing, this ends.
function Creature:set_blight(given)
	if not given then
		return native.set_blight(self, nil, 0, 0, 0)
	end
	only(given, { name = 1, harm = 1, experience = 1, again = 1 }, "set_blight")
	local function tenths(name)
		return whole(math.floor((given[name] or 0) * 10 + 0.5), name, 0, 10000)
	end
	native.set_blight(self, tostring(given.name or "bonus"), tenths("experience"), tenths("again"), whole(given.harm or 0, "harm", 0, 1000))
end

local taints = {
	goshnar = { kind = CONDITION_GOSHNARTAINT, last = 5 },
	bakragore = { kind = CONDITION_BAKRAGORE, last = 10 },
}

-- Shows among the ills of a player how tainted it is, by "goshnar" (1 to 5) or
-- by "bakragore" (1 to 4, 5 for the final one, 6 to 9 for both); 0 shows none.
function Creature:show_taint(of, stage)
	local taint = taints[of] or error(("nobody taints as '%s'"):format(tostring(of)), 2)
	whole(stage, "stage", 0, taint.last)
	for other = 1, taint.last do
		if other ~= stage then
			native.end_condition(self, taint.kind, nil, other)
		end
	end
	if stage > 0 and not native.condition(self, taint.kind, nil, stage) then
		local condition = Condition(taint.kind, CONDITIONID_DEFAULT, stage)
		condition:setTicks(-1)
		old(self):addCondition(condition)
	end
end

-- Nothing hurts it while it is `immune`.
function Creature:set_immune(immune)
	native.set_immune(self, immune == true)
end

-- Whom it attacks now, if anyone.
function Creature:target()
	return native.target_of(self)
end

-- A small picture beside its name with a number, such as "green shield". Each
-- `key` is of one script; without a picture it goes away.
function Creature:set_icon(key, picture, count)
	if not picture then
		return native.remove_icon(self, key)
	end
	local name = "CreatureIconQuests_" .. (" " .. picture):gsub(" (%l)", string.upper)
	local icon = rawget(_G, name) or error(("there is no icon '%s'"):format(picture), 2)
	native.set_icon(self, key, CreatureIconCategory_Quests, icon, whole(count or 0, "count", 0, 65535))
end

-- The number beside the picture, or nothing without one.
function Creature:icon(key)
	local icon = native.icon(self, key)
	return icon and icon[3]
end

-- Hurts it little by little: { ill = "curse", hits = { 1, 2, 4 }, every = 4 },
-- or { ill = "curse", total = { 800, 1200 }, first = 1, every = 4 }. With `each`
-- it goes on until cured: { ill = "drowning", each = 20, every = 2 }.
function Creature:sicken(given)
	only(given, { ill = 1, hits = 1, total = 1, first = 1, each = 1, every = 1 }, "sicken")
	local condition = Condition(ill(given.ill))
	local every = milliseconds(given.every, "every")
	if given.each then
		condition:setParameter(CONDITION_PARAM_PERIODICDAMAGE, -whole(given.each, "each", 1, 2 ^ 31))
		condition:setParameter(CONDITION_PARAM_TICKINTERVAL, every)
		condition:setTicks(-1)
		return old(self):addCondition(condition)
	end
	condition:setParameter(CONDITION_PARAM_DELAYED, true)
	if given.hits then
		for _, hit in ipairs(given.hits) do
			condition:addDamage(1, every, whole(hit, "each hit", 1, 2 ^ 31))
		end
	else
		condition:setParameter(CONDITION_PARAM_TICKINTERVAL, every)
		condition:setParameter(CONDITION_PARAM_MINVALUE, given.total[1])
		condition:setParameter(CONDITION_PARAM_MAXVALUE, given.total[2])
		condition:setParameter(CONDITION_PARAM_STARTVALUE, whole(given.first or 1, "first", 1, 2 ^ 31))
	end
	return old(self):addCondition(condition)
end

function Creature:heal(amount)
	native.heal(self, whole(amount, "amount", 0, 2 ^ 31))
end

function Creature:fill_mana(amount)
	native.give_mana(self, whole(amount, "amount", 0, 2 ^ 31))
end

-- Damage goes to a shield of mana first, until it breaks.
function Creature:shield(amount, seconds)
	local condition = Condition(CONDITION_MANASHIELD)
	condition:setTicks(milliseconds(seconds))
	condition:setParameter(CONDITION_PARAM_MANASHIELD, amount)
	return old(self):addCondition(condition)
end

function Creature:end_shield()
	return native.end_condition(self, CONDITION_MANASHIELD)
end

function Creature:hide(seconds)
	local condition = Condition(CONDITION_INVISIBLE)
	condition:setTicks(milliseconds(seconds))
	return old(self):addCondition(condition)
end

-- Ends what hides it, by a spell or by a ring.
function Creature:reveal()
	native.end_condition(self, CONDITION_INVISIBLE, CONDITIONID_COMBAT)
	native.end_condition(self, CONDITION_INVISIBLE, CONDITIONID_RING)
end

-- Damage nobody deals, as of a trap: { element = "earth", from = 15, to = 30,
-- effect = "blood" }. Its defenses count. With `by`, that creature deals it.
function Creature:wound(given)
	only(given, { element = 1, from = 1, to = 1, effect = 1, by = 1 }, "wound")
	local least = whole(given.from, "from", 0, 2 ^ 31)
	local most = whole(given.to or least, "to", least, 2 ^ 31)
	local element = kinetix.checks.elements[given.element or "physical"]
	if not element then
		error(("there is no element '%s'"):format(tostring(given.element)), 2)
	end
	doTargetCombatHealth(given.by and old(given.by) or 0, old(self), element, -least, -most, kinetix.effects[given.effect] or given.effect or CONST_ME_NONE)
end

local weakened = {} -- by number: { till when, share left }

-- The next blow of its weapon or claws that hits a player does less.
function Creature:weaken(percent, seconds)
	local number, lasts = native.creature(self, "number"), milliseconds(seconds)
	if number then
		local mark = 1 - whole(percent, "percent", 1, 100) / 100
		local entry = { mark }
		weakened[number] = entry
		kinetix.after(lasts, function()
			if weakened[number] == entry then
				weakened[number] = nil
			end
		end)
	end
end

-- Asked as a player is hurt.
function abilities.hurt(by, one, first, second, origin)
	local number = by and next(weakened) and native.creature(by, "number")
	local entry = number and weakened[number]
	if entry and (origin == ORIGIN_MELEE or origin == ORIGIN_RANGED) and one ~= COMBAT_HEALING then
		weakened[number] = nil
		return math.floor(first * entry[1]), math.floor(second * entry[1])
	end
	return first, second
end

-- Takes so many percent of the health and mana it has left. No defense helps
-- against it, and it never kills.
function Creature:sap(percent)
	native.sap(self, whole(percent, "percent", 1, 100))
end

-- Spends mana, which trains the magic level. False without enough of it.
function Creature:pay_mana(amount)
	return (native.spend_mana(self, whole(amount, "amount", 0, 2 ^ 31)))
end

----------------------------------------------------------------------- looks

local function look_like(who, look, seconds)
	local condition = Condition(CONDITION_OUTFIT)
	condition:setOutfit(look)
	condition:setTicks(seconds)
	return old(who):addCondition(condition)
end

-- Both stay until `end_disguise` if no time is told.
function Creature:disguise_as_item(kind, seconds)
	return look_like(self, { lookTypeEx = whole(kind, "kind", 1, 65535) }, seconds and milliseconds(seconds) or -1)
end

-- `colours` are those of the head, body, legs and feet, for looks that have them.
function Creature:disguise_as(look, seconds, colours)
	local head, body, legs, feet = unpack(colours or {})
	return look_like(self, {
		lookType = whole(look, "look", 1, 65535),
		lookHead = whole(head or 0, "head", 0, 132),
		lookBody = whole(body or 0, "body", 0, 132),
		lookLegs = whole(legs or 0, "legs", 0, 132),
		lookFeet = whole(feet or 0, "feet", 0, 132),
	}, seconds and milliseconds(seconds) or -1)
end

function Creature:end_disguise()
	return native.end_condition(self, CONDITION_OUTFIT)
end

-- What the last lesson of the wheel turns a player into.
function Creature:become_avatar(look, seconds)
	local lasts = milliseconds(seconds)
	native.become_avatar(self, lasts)
	return look_like(self, { lookType = whole(look, "look", 1, 65535) }, lasts)
end

--------------------------------------------------------------------- summons

-- Brings a monster that obeys it, or nothing if there is no room.
function Creature:summon(name, at)
	at = at or self:position()
	return native.create_monster(name, at.x, at.y, at.z, self, true)
end

function Creature:lead(monster)
	native.set_master(monster, self)
end

-- Changes how it really looks, by the number of an outfit. `colours` are those
-- of the head, body, legs and feet, for looks that have them.
function Creature:set_look(look, colours)
	local head, body, legs, feet = unpack(colours or {})
	native.set_outfit(self, {
		lookType = whole(look, "look", 1, 65535),
		lookHead = whole(head or 0, "head", 0, 132),
		lookBody = whole(body or 0, "body", 0, 132),
		lookLegs = whole(legs or 0, "legs", 0, 132),
		lookFeet = whole(feet or 0, "feet", 0, 132),
	})
end

-- The same with an item. A disguise does nothing to those immune to it.
function Creature:set_look_item(kind)
	native.set_outfit(self, { lookTypeEx = whole(kind, "kind", 1, 65535) })
end

-- Makes it as fast as another by nature, if it is slower.
function Creature:keep_up_with(other)
	local slower = (native.creature(other, "speed") or 0) - (native.creature(self, "own_speed") or 0)
	if slower > 0 then
		native.add_speed(self, slower)
	end
end

-- A spell may not be cast again for some seconds.
function Creature:wait_for_spell(spell, seconds)
	native.wait_spell(self, whole(spell, "spell", 1, 65535), milliseconds(seconds))
end

-- Its familiar gets as much faster as it does.
function abilities.hasten(player, haste)
	for _, summon in ipairs(player:getSummons()) do
		local kind = summon:getType()
		if kind and kind:familiar() then
			local base, lead = summon:getBaseSpeed(), player:getBaseSpeed()
			local condition = Condition(CONDITION_HASTE)
			condition:setTicks(haste.lasts)
			condition:setFormula(haste.times, haste.plus, haste.times, haste.plus)
			if lead > base then
				local SLOWEST = 40
				condition:setParameter(CONDITION_PARAM_SPEED, math.floor(haste.times * (lead - SLOWEST) + haste.plus - lead))
			end
			summon:addCondition(condition)
		end
	end
end

-- Makes a monster go after it, unless what listens to its challenges says no.
function Creature:challenge(monster)
	return parts.challenged(monster, self) and native.challenge(monster, self)
end

-- The next tile of its way to within some tiles of a place, on the same floor.
-- Nothing if there is no way, or if it is already there.
function Creature:next_step(to, within)
	local way = native.way_of(self, to.x, to.y, to.z, 0, within or 0, false)
	return way and way[1] and self:position():ahead(way[1]) or nil
end

-- Makes a monster fight from beside who it is after.
function Creature:come_near(seconds)
	return native.keep_distance(self, 1, milliseconds(seconds))
end

------------------------------------------------------------------- vocations

-- Turns on or off what a stance does to spells and fights. Which go together,
-- and what skills they change, is in data/scripts/spells/stances.lua. False if
-- there is nothing to turn on.
function Creature:set_stance(name, active)
	return old(self):setStance(name, active == true)
end

local virtues = { harmony = Virtue_Harmony, justice = Virtue_Justice, sustain = Virtue_Sustain }

function Creature:set_virtue(name)
	native.set_virtue(self, virtues[name] or error(("there is no virtue '%s'"):format(tostring(name)), 2))
end

function Creature:has_virtue(name)
	return old(self):getVirtue() == (virtues[name] or error(("there is no virtue '%s'"):format(tostring(name)), 2))
end

function Creature:fill_harmony()
	return old(self):fillHarmony()
end

function Creature:is_serene()
	return old(self):isSerene()
end

function Creature:become_serene(seconds)
	return old(self):setSerene(true, milliseconds(seconds))
end

-- Its spells that spend harmony may be cast again at once.
function Creature:end_spender_waits()
	return old(self):clearSpellCooldowns(true)
end

function Creature:harmony()
	return old(self):getHarmony()
end

-- How many times stronger its spenders are now.
function Creature:harmony_bonus()
	local _, most = old(self):getHarmonyDamage(0, 10000)
	return most / 10000
end

-- The field of Divine Empowerment counts from now on.
function Creature:feel_field()
	native.call_field(self)
end

---------------------------------------------------------------------- items

function Item:is_movable()
	local kind = native.item(self, "type")
	return kind ~= nil and native.type(kind, "movable") == true
end

function Item:is_corpse()
	local kind = native.item(self, "type")
	return kind ~= nil and native.type(kind, "role") == "corpse"
end

-- Its time counts from now on, for a type that turns into another by itself.
function Item:start_fading()
	native.resume_fading(self)
end

-- Creates something inside a container. Nothing, and the reason, if it does
-- not fit.
function Item:put_inside(kind, count)
	local item = native.create(whole(kind, "kind", 1, 65535), whole(count or 1, "count", 1, 65535))
	if not item then
		return nil, "there is no such type"
	end
	local ok, reason = native.put_inside(item, self)
	if not ok then
		return nil, reason
	end
	return native.item_renewed(item)
end

-- Moves what already is somewhere into a container, or gives the reason.
function Item:move_into(container)
	return native.put_inside(self, container)
end

-- A container with things inside, each { kind, count }: all of it, or nothing
-- and the reason.
function Creature:give_filled(container, things)
	local bag = native.create(whole(container, "container", 1, 65535), 1)
	if not bag then
		return nil, "there is no such type"
	end
	for _, thing in ipairs(things) do
		local item, reason = bag:put_inside(thing[1], thing[2])
		if not item then
			return nil, reason
		end
	end
	local ok, reason = native.hand_over(bag, self)
	if not ok then
		return nil, reason
	end
	return native.item_renewed(bag)
end

-- One more of an item with all that is inside, that is nowhere yet.
local function another(item)
	local contents = item:contents() or {}
	if #contents == 0 then
		local copy = native.copy(item) or native.create(item:type(), 1)
		if copy then
			native.set_attribute(copy, "unique_id", nil)
		end
		return copy
	end
	local copy = native.create(item:type(), 1)
	-- The last to go in is the first one there.
	for index = #contents, 1, -1 do
		local inside = another(contents[index])
		if not inside or not native.put_inside(inside, copy) then
			return nil
		end
	end
	return copy
end

local BAG, BACKPACK = 2853, 2854
local IN_BAG, IN_BACKPACK = 8, 20

-- Gives one more of everything in a container, or of the item itself if it has
-- nothing inside, with what is written on each. Several things come in a bag.
-- All of it, or nothing: returns what it got, or nothing and the reason.
function Creature:give_copy(of)
	local contents = of:contents() or {}
	local given = #contents < 2 and another(contents[1] or of)
	if not given then
		if #contents > IN_BACKPACK then
			return nil, "this is too much for a backpack"
		end
		given = native.create(#contents > IN_BAG and BACKPACK or BAG, 1)
		for index = #contents, 1, -1 do
			local inside = another(contents[index])
			if not inside or not native.put_inside(inside, given) then
				return nil, "Sorry, not possible."
			end
		end
	end
	if #contents == 0 then
		-- What marks the thing on the map is not for the one in the backpack.
		native.set_attribute(given, "action_id", nil)
	end
	local ok, reason = native.hand_over(given, self)
	if not ok then
		return nil, reason
	end
	return native.item_renewed(given)
end

-- Whether a corpse is kept for someone else for now.
function Item:is_reserved_from(creature)
	local owner = native.corpse_owner(self)
	return owner ~= nil and owner ~= native.creature(creature, "character")
end

-- Says whose it is, such as a field that only helps who made it.
function Item:belong_to(creature)
	return native.set_attribute(self, "owner", native.creature(creature, "number"))
end

--------------------------------------------------------------------- others

-- Learns a spell, by its name.
function Creature:learn(spell)
	return old(self):learnSpell(spell)
end

-- Counts as if `by` had hurt it that much, for whom it rewards as it falls.
function Creature:credit(by, amount)
	native.credit_wound(self, by, whole(amount, "amount", 0, 2 ^ 31))
end

-- Who hurt it and how much, as { by, damage }: with `credit`, another one that
-- takes its place still rewards them.
function Creature:wounds()
	local found, wounds = {}, native.wounds(self)
	for index = 1, #wounds, 3 do
		found[#found + 1] = { by = own(wounds[index]), damage = wounds[index + 1] }
	end
	return found
end

-- The players who hurt it, by themselves or with a summon, also as it dies.
function Creature:hurt_by()
	local found, seen, wounds = {}, {}, native.wounds(self)
	for index = 1, #wounds, 3 do
		local creature = own(wounds[index])
		creature = creature:master() or creature
		if creature:is_player() and creature:exists() and not seen[creature:number()] then
			seen[creature:number()] = true
			found[#found + 1] = creature
		end
	end
	return found
end

-- Those of its party within some tiles, itself too; none without a party.
function Creature:party(range)
	local party, found, here = native.party_of(self), {}, self:position()
	for _, member in ipairs(party and native.party_people(party) or {}) do
		local at = own(member):position()
		if at and math.max(math.abs(at.x - here.x), math.abs(at.y - here.y)) <= range then
			found[#found + 1] = own(member)
		end
	end
	return found
end

-- Whether it may heal or strengthen another: not who was just hurt in a war
-- it is out of.
function Creature:may_help(other)
	return native.may_help(self, other)
end

-- Who leads its party; nobody without one.
function Creature:party_leader()
	local party = native.party_of(self)
	local people = party and native.party_people(party)
	return people and own(people[1]) or nil
end

local GUESTS, SUBOWNERS = GUEST_LIST, SUBOWNER_LIST

-- Opens a list of the house it is in: "guests", "subowners" or that of the
-- door ahead. False if there is none or it may not.
function Creature:edit_house_list(what)
	local at = self:position()
	local house = native.house_at(at.x, at.y, at.z)
	local list = what == "guests" and GUESTS or what == "subowners" and SUBOWNERS
	if house and what == "door" then
		local ahead = at:ahead(self:direction())
		list = native.house_door(house, ahead.x, ahead.y, ahead.z) or native.house_door(house, at.x, at.y, at.z)
	end
	return house and list and native.house_may_edit(house, list, self) and native.house_show(self, house, list) or false
end

-- Goes out of the house it is in. False if it is in none.
function Creature:leave_house()
	local at = self:position()
	local house = native.house_at(at.x, at.y, at.z)
	return house ~= nil and native.teleport(self, native.house_entry(house))
end

-- Sends someone out of the house both are in, if it may.
function Creature:kick_from_house(other)
	local here, there = self:position(), other:position()
	local house = native.house_at(here.x, here.y, here.z)
	return house ~= nil and house == native.house_at(there.x, there.y, there.z)
		and native.house_may_edit(house, GUESTS, self) and (native.house_kick(self, other)) or false
end

-- Takes away an effect that would still go on.
function world.end_effect(at, effect)
	Position(at.x, at.y, at.z):removeMagicEffect(kinetix.effects[effect] or effect)
end

-- Creatures around a place, whoever stands there too.
function world.around(at, reach)
	return native.around(at.x, at.y, at.z, reach, reach, false)
end

-- Those that are fiendish now, and the seconds each has left.
function world.fiendish()
	local list = {}
	for _, creature in ipairs(native.fiendish()) do
		list[#list + 1] = { creature = creature, left = math.floor((native.fiendish_left(creature) or 0) / 1000) }
	end
	return list
end

-- What a charm costs and how strong it is, in percent, at each of its tiers.
function world.set_charm(name, costs, strength)
	local hundredths = {}
	for tier = 1, 3 do
		whole(costs[tier], "cost", 0, 10 ^ 6)
		local value = strength[tier]
		if type(value) ~= "number" or value < 0 or value > 1000 then
			error("strength must be from 0 to 1000", 2)
		end
		hundredths[tier] = math.floor(value * 100 + 0.5)
	end
	if not native.set_charm(name, costs, hundredths) then
		error(("there is no charm '%s'"):format(tostring(name)), 2)
	end
end

return abilities
