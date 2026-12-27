-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What the tables of monster spells do when a monster casts them. The blows of
-- a spell are only made as it is first cast: most monsters are far from anyone.
local kinetix, parts = ...
local native, classes = kinetix.native, parts.classes
local old = classes.old
local members, world = kinetix.members.creature, kinetix.members.world

local SEEN = 20 -- tiles around in which the free monsters it called are counted

------------------------------------------------------------- what weakens and so on

local percent = {
	melee = CONDITION_PARAM_SKILL_MELEEPERCENT, distance = CONDITION_PARAM_SKILL_DISTANCEPERCENT,
	shielding = CONDITION_PARAM_SKILL_SHIELDPERCENT, magic = CONDITION_PARAM_STAT_MAGICPOINTSPERCENT,
}
local points = {
	melee = CONDITION_PARAM_SKILL_MELEE, distance = CONDITION_PARAM_SKILL_DISTANCE,
	shielding = CONDITION_PARAM_SKILL_SHIELD, magic = CONDITION_PARAM_STAT_MAGICPOINTS,
}

local function weakness(told, skills, share)
	local condition = Condition(CONDITION_ATTRIBUTES)
	condition:setTicks(told.lasts)
	for _, name in ipairs(skills) do
		condition:setParameter(told.by and points[name] or percent[name], told.by and -told.by or share)
	end
	return condition
end

-- In the order they get worse. In percent of what it was: what heals and what
-- it hurts; and how much health it may have.
-- ASSUMED(15.40): the numbers are of Canary; the client only tells the names.
local HEX_LASTS = 10000
local hexes = { "lesser", "intense", "greater" }
local hex_kinds = { lesser = CONDITION_LESSERHEX, intense = CONDITION_INTENSEHEX, greater = CONDITION_GREATERHEX }
local hex_does = {
	lesser = { [CONDITION_PARAM_BUFF_HEALINGRECEIVED] = 50 },
	intense = { [CONDITION_PARAM_BUFF_HEALINGRECEIVED] = 50, [CONDITION_PARAM_BUFF_DAMAGEDEALT] = 50 },
	greater = {
		[CONDITION_PARAM_BUFF_HEALINGRECEIVED] = 50, [CONDITION_PARAM_BUFF_DAMAGEDEALT] = 50,
		[CONDITION_PARAM_STAT_MAXHITPOINTSPERCENT] = 40,
	},
}

local function hex(name)
	local condition = Condition(hex_kinds[name])
	condition:setTicks(HEX_LASTS)
	for parameter, value in pairs(hex_does[name]) do
		condition:setParameter(parameter, value)
	end
	return condition
end

-- The hex after the one it has now, which ends.
local function worse_hex(target)
	for index = #hexes, 1, -1 do
		local kind = hex_kinds[hexes[index]]
		if target:hasCondition(kind) then
			if index == #hexes then
				return hexes[index]
			end
			target:removeCondition(kind)
			return hexes[index + 1]
		end
	end
	return hexes[1]
end

-- What stays on who is reached. `drawn` is the number chosen this time.
local function conditions_of(told, drawn)
	local list = {}
	local function add(kind, lasts)
		local condition = Condition(kind)
		if lasts then
			condition:setTicks(lasts)
		end
		list[#list + 1] = condition
		return condition
	end
	local over_time, weakens = told.over_time, told.weakens
	if told.slows then
		local by = told.slows.by
		add(CONDITION_PARALYZE, told.slows.lasts):setFormula(-by[1], 0, -by[2], 0)
	end
	if over_time then
		local condition = add(over_time.condition)
		condition:setParameter(CONDITION_PARAM_DELAYED, 1)
		if over_time.first then
			local hit, times = drawn, over_time.times
			for _ = 1, math.random(times[1], times[2]) do
				condition:addDamage(1, over_time.every, -hit)
				hit = hit * over_time.grows
			end
		else
			for _, hit in ipairs(over_time.hits) do
				condition:addDamage(1, over_time.every, hit)
			end
		end
	end
	if weakens and weakens.skills.everybody then
		list[#list + 1] = weakness(weakens, weakens.skills.everybody, drawn)
	end
	if told.roots then
		add(CONDITION_ROOTED, told.roots)
	end
	if told.frightens then
		add(CONDITION_FEARED, told.frightens)
	end
	if hex_kinds[told.hexes] then
		list[#list + 1] = hex(told.hexes)
	end
	return list
end

------------------------------------------------------------------------ blows

local vocations = { "sorcerer", "druid", "paladin", "knight", [9] = "monk" }

local function changes(creature, amounts, sign)
	local name = creature:getName():lower()
	local leads = creature:getMaster() or creature
	local amount = amounts[name] or amounts[leads:isPlayer() and "player" or "monster"]
	if amount then
		creature:addHealth(sign * math.random(amount[1], amount[2]))
	end
end

-- What is done to each one on the tiles reached, whoever it is: monsters leave
-- each other alone otherwise.
local function on_tiles(told, drawn)
	local by_vocation = told.weakens and not told.weakens.skills.everybody and told.weakens
	if not (told.hurts or told.heals or by_vocation) then
		return nil
	end
	local weak = {}
	for vocation, skills in pairs(by_vocation and by_vocation.skills or {}) do
		weak[vocation] = weakness(by_vocation, skills, drawn)
	end
	return function(_, position)
		for _, other in ipairs(native.tile_creatures(position.x, position.y, position.z)) do
			other = old(other)
			if other and not other:isNpc() then
				if told.hurts then
					changes(other, told.hurts, -1)
				end
				if told.heals then
					changes(other, told.heals, 1)
				end
				if by_vocation and other:isPlayer() then
					local condition = weak[vocations[other:getVocation():getBaseId()]]
					if condition then
						other:addCondition(condition)
					end
				end
			end
		end
	end
end

-- What only heals, or hurts some by their names, starts no fight with players.
local function is_peaceful(told)
	local hurts = told.hurts
	return (told.heals or hurts) and not told.element and not (hurts and (hurts.player or hurts.monster))
end

local function blow_of(told, drawn)
	local blow = Combat()
	if is_peaceful(told) then
		blow:setParameter(COMBAT_PARAM_AGGRESSIVE, 0)
	end
	local chain = told.chain
	for parameter, value in pairs({
		[COMBAT_PARAM_TYPE] = told.element or false,
		[COMBAT_PARAM_EFFECT] = told.effect or false,
		[COMBAT_PARAM_DISTANCEEFFECT] = told.missile or false,
		[COMBAT_PARAM_DISPEL] = told.cures or false,
		[COMBAT_PARAM_CHAIN_EFFECT] = chain and chain.effect or false,
	}) do
		if value then
			blow:setParameter(parameter, value)
		end
	end
	if told.damage then
		blow:setFormula(COMBAT_FORMULA_DAMAGE, -told.damage[1], 0, -told.damage[2], 0)
	end
	if told.area then
		blow:setArea(createCombatArea(told.area, told.area.diagonal))
	end
	for _, condition in ipairs(conditions_of(told, drawn)) do
		blow:addCondition(condition)
	end
	local each = on_tiles(told, drawn)
	if each then
		blow:setCallback(CALLBACK_PARAM_TARGETTILE, each)
	end
	if told.reached then
		blow:setCallback(CALLBACK_PARAM_TARGETCREATURE, function(caster, other)
			told.reached(native.as_class(caster, 0), native.as_class(other, 0))
		end)
	end
	if chain then
		blow:setCallback(CALLBACK_PARAM_CHAINVALUE, function()
			return chain.targets, chain.reach, false
		end)
		if chain.picks then
			blow:setCallback(CALLBACK_PARAM_CHAINPICKER, function(_, other)
				return chain.picks(native.as_class(other, 0))
			end)
		end
	end
	return blow
end

local LONGEST_WAY = 8 -- steps

-- The effect on each step of the way to the target; false if there is no way.
local function leaves_trail(caster, variant, effect)
	local target = Creature(variant.number)
	local position = caster:getPosition()
	local way = target and position:getPathTo(target:getPosition(), 0, 0, true, true, LONGEST_WAY)
	if not way or #way == 0 then
		return false
	end
	for _, direction in ipairs(way) do
		position = parts.next_to(position, direction)
		position:sendMagicEffect(effect)
	end
	return true
end

-- One blow as its table tells, made as it is needed. Those that choose a number
-- each time have one for each.
local function striker(told)
	local range = told.weakens and told.weakens.to or told.over_time and told.over_time.first
	local varies = told.over_time and told.over_time.first and told.over_time.times[1] ~= told.over_time.times[2]
	local ready, worse = {}, {}
	return function(caster, variant)
		if told.trail and not leaves_trail(caster, variant, told.trail) then
			return false
		end
		local drawn = 0
		if range then
			drawn = range[1] == range[2] and range[1] or math.random(range[1], range[2])
		end
		if told.hexes == "worse" then
			local target = Creature(variant.number)
			if not target or not target:isPlayer() then
				return false
			end
			local name = worse_hex(target)
			if not worse[name] then
				worse[name] = blow_of(setmetatable({ hexes = name }, { __index = told }))
			end
			return worse[name]:execute(caster, variant)
		end
		local blow = ready[drawn] or blow_of(told, drawn)
		if not varies then
			ready[drawn] = blow
		end
		return blow:execute(caster, variant)
	end
end

---------------------------------------------------------------------- summons

local function is_named(creature, names)
	local name = creature:getName():lower()
	for _, wanted in ipairs(names) do
		if wanted:lower() == name then
			return true
		end
	end
	return false
end

local function call(told, caster)
	local here, wanted = caster:getPosition(), told.count or told.most
	if told.most then
		local living = 0
		for _, other in ipairs(told.free and native.around(here.x, here.y, here.z, SEEN, SEEN, false) or native.summons(caster)) do
			if is_named(old(other), told.monster) then
				living = living + 1
			end
		end
		wanted = math.min(wanted, told.most - living)
	end
	local near, within = told.near or 0, told.within
	for _ = 1, wanted do
		local name = #told.monster == 1 and told.monster[1] or told.monster[math.random(#told.monster)]
		local x, y, z = here.x, here.y, here.z
		if within then
			x, y, z = math.random(within[1].x, within[2].x), math.random(within[1].y, within[2].y), within[1].z
		elseif near > 0 then
			x, y = x + math.random(-near, near), y + math.random(-near, near)
		end
		-- Beside that tile if somebody is there. None comes where it is full.
		local summon = native.create_monster(name, x, y, z, not told.free and caster or nil, true)
		if summon and told.saying then
			old(summon):say(told.saying, TALKTYPE_MONSTER_SAY)
		end
	end
end

------------------------------------------------------------------------ casts

local function speak(told, caster, index)
	if told.says and told.says[index] then
		caster:say(told.says[index], TALKTYPE_MONSTER_SAY)
	end
	if told.shouts and told.shouts[index] then
		caster:say(told.shouts[index], TALKTYPE_MONSTER_YELL)
	end
end

local waiting = {} -- by spell, the numbers of the monsters that wait

-- Whether it may do this now; then it has to wait for the next time.
local function is_ready(caster, spell, wait)
	local list, number = waiting[spell] or {}, caster:getId()
	waiting[spell] = list
	if list[number] then
		return false
	end
	list[number] = true
	kinetix.after(wait, function()
		list[number] = nil
	end)
	return true
end

-- A blow of a list has what the spell says, but for what is its own.
local function with(told, own)
	local mixed = {}
	for option, value in pairs(told) do
		mixed[option] = value
	end
	for option, value in pairs(own) do
		mixed[option] = value
	end
	return mixed
end

local strike_options = { at = true, area = true }

local function runner(told)
	local choices, more, drawn = {}, {}, {}
	for index, own in ipairs(told.either or { {} }) do
		choices[index] = striker(with(told, own))
	end
	for index, own in ipairs(told.also or {}) do
		more[index] = striker(own)
	end

	local function strike(caster, variant)
		for _, summons in ipairs(told.summons or {}) do
			call(summons, caster)
		end
		local done = choices[#choices == 1 and 1 or math.random(#choices)](caster, variant)
		for _, blow in ipairs(more) do
			blow(caster, variant)
		end
		if told.vanishes then
			caster:remove()
		end
		return done
	end

	local function on_area(area)
		if not drawn[area] then
			local good, wanted = kinetix.checks.drawing(area)
			if not good then
				error("'area' must be " .. wanted, 0)
			end
			drawn[area] = striker(with(told, { area = good }))
		end
		return drawn[area]
	end

	-- What the function of a spell receives.
	local function casting(caster, variant)
		local target = variant.number and Creature(variant.number)
		if target == caster then
			target = nil
		end
		local place = variant.pos or (target or caster):getPosition()
		local now = {
			caster = native.as_class(caster, 0), target = target and native.as_class(target, 0) or nil,
			at = kinetix.position(place.x, place.y, place.z),
		}
		-- Does what the table says, now or later, somewhere else or on another
		-- area.
		function now.strike(_, given)
			given = given or {}
			for option in pairs(given) do
				if not strike_options[option] then
					error(("strike has no option '%s'"):format(tostring(option)), 2)
				end
			end
			if not native.creature(caster, "kind") then
				return false
			end
			local there = given.at and Variant(given.at) or variant
			return (given.area and on_area(given.area) or strike)(caster, there)
		end
		-- Whether it did not do this in the last seconds.
		function now.ready(_, wait)
			return is_ready(caster, told, math.floor(wait * 1000))
		end
		return now
	end

	return function(caster, variant)
		if told.wait and not is_ready(caster, told, told.wait) then
			return false
		end
		speak(told, caster, 1)
		if told.cast then
			return told.cast(casting(caster, variant)) ~= false
		elseif not told.delay then
			return strike(caster, variant)
		end
		local amount = parts.combat.amount
		kinetix.after(told.delay, function()
			if (native.creature(caster, "health") or 0) == 0 then
				return
			end
			speak(told, caster, 2)
			-- Around where it is by then.
			local before = parts.combat.amount
			parts.combat.amount = amount
			local ok, reason = pcall(strike, caster, variant)
			parts.combat.amount = before
			if not ok then
				error(reason, 0)
			end
		end)
		return true
	end
end

for _, told in ipairs(kinetix.monster_spells) do
	local spell, cast = Spell("instant"), nil
	spell.ours = true
	spell.facts = {
		name = told.name, isSelfTarget = told.aim == "self", needTarget = told.aim == "target", needDirection = told.aim == "ahead",
	}
	spell.run = function(caster, variant)
		cast = cast or runner(told)
		return cast(caster, variant)
	end
	spell:register()
end

------------------------------------------- what the own spells ask of monsters

-- A text over its head, or a roar heard from afar.
function members:roar(text)
	return old(self):say(text, TALKTYPE_MONSTER_YELL)
end

-- Gives health back.
function members:recover(amount)
	return old(self):addHealth(amount)
end

-- Who it is after now.
function members:foe()
	return native.target_of(self)
end

function members:vanish()
	return old(self):remove()
end

-- Keeps it where it is, until told.
function members:hold(held)
	native.hold(self, held)
end

local function condition_named(name)
	return kinetix.checks.conditions[name] or error(("there is no condition '%s'"):format(tostring(name)), 3)
end

function members:has_condition(name)
	return native.condition(self, condition_named(name)) ~= nil
end

-- Its number, which no other creature has while the server is on.
function members:number()
	return native.creature(self, "number")
end

-- Whether staff made itself unseen.
function members:is_unseen()
	return native.hidden(self)
end

-- Looks like something else for some seconds.
function members:look_as(look, seconds)
	local condition = Condition(CONDITION_OUTFIT)
	condition:setOutfit({ lookType = look })
	condition:setTicks(math.floor(seconds * 1000))
	return old(self):addCondition(condition)
end

-- Goes on being hurt: { every = seconds, times = 11, each = 20 }.
function members:suffer(name, given)
	local condition = Condition(condition_named(name))
	condition:setParameter(CONDITION_PARAM_DELAYED, 1)
	condition:addDamage(given.times, math.floor(given.every * 1000), -given.each)
	return old(self):addCondition(condition)
end

-- Walks slower for some seconds, by a part between two: slow(0.3, 0.45, 20).
function members:slow(least, most, seconds)
	local condition = Condition(CONDITION_PARALYZE)
	condition:setTicks(math.floor(seconds * 1000))
	condition:setFormula(-least, 0, -most, 0)
	return old(self):addCondition(condition)
end

-- Hurt by an element, which what it wears protects from.
function members:wound(element, amount)
	local kind = kinetix.checks.elements[element] or error(("there is no element '%s'"):format(tostring(element)), 2)
	amount = math.floor(amount)
	return doTargetCombatHealth(0, old(self), kind, -amount, -amount, CONST_ME_NONE)
end

function world.missile(from, to, name)
	local missile = kinetix.checks.missiles[name] or error(("there is no missile '%s'"):format(tostring(name)), 2)
	native.missile(from.x, from.y, from.z, to.x, to.y, to.z, missile)
end
