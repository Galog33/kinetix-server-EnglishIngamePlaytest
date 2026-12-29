-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The soulpit: soul cores, what changes them, the fight and the mastery it
-- gives. The engine knows how strong its monsters are and what mastery adds.
local kinetix, parts = ...
local native, classes = kinetix.native, parts.classes

local soulpit = {}

local OMINOUS, PRISM, EXALTED = 49163, 49164, 37110
-- The stacks of who comes last, alone in its might.
local LAST = 40
local GLOW = {
	[1] = CONST_ME_TELEPORT, [5] = CONST_ME_ORANGETELEPORT, [15] = CONST_ME_REDTELEPORT, [LAST] = CONST_ME_PURPLETELEPORT,
}

local rules, chances -- of `soulpit.toml`, unless the server goes without it
local place, zone -- the pit

local function at(corner)
	return Position(corner[1], corner[2], corner[3])
end

function soulpit.read(folder)
	local told = native.read_settings(folder .. "/systems/soulpit/soulpit.toml", true)
	if next(told) == nil then
		return
	end
	rules, chances = told.fight, told.chances
	for _, wave in ipairs(rules.waves) do
		for _, band in ipairs(wave) do
			if not GLOW[band.stacks] or band.monsters < 1 then
				error("soulpit.toml: a wave needs monsters with 1, 5, 15 or 40 stacks", 0)
			end
		end
	end
	place = {
		from = at(told.pit.from), to = at(told.pit.to), exit = at(told.pit.exit), last = at(told.pit.last_monster),
		obelisk = at(told.obelisk.at), resting = told.obelisk.resting, burning = told.obelisk.burning, entrances = {},
	}
	for index, it in ipairs(told.pit.entrances) do
		place.entrances[index] = { from = at(it.from), to = at(it.to) }
	end
end

---------------------------------------------------------------------- cores

-- These share a name in the client with others of another color. Which is
-- which comes from the lists of Canary.
local ALIKE = {
	[47490] = "Purple Butterfly", [47503] = "Butterfly", [47504] = "Red Butterfly",
	[47558] = "Nomad", [48965] = "Nomad Blue", [48966] = "Nomad Female",
	[48961] = "Horse", [48962] = "Brown Horse", [48963] = "Grey Horse",
}

local kind_of, core_of, by_stars -- known once the monsters are

local function all_cores()
	local list = {}
	for _, id in ipairs(native.types_ending(" soul core")) do
		if id ~= OMINOUS then
			list[#list + 1] = id
		end
	end
	return list
end

local function index_cores()
	kind_of, core_of, by_stars = {}, {}, {}
	for _, id in ipairs(all_cores()) do
		local kind = MonsterType(ALIKE[id] or ItemType(id):getName():match("^(.-) soul core$"))
		if kind and kind:raceId() > 0 and kind.bestiary_class then
			kind_of[id], core_of[kind:raceId()] = kind, id
			local stars = kind:BestiaryStars()
			by_stars[stars] = by_stars[stars] or {}
			table.insert(by_stars[stars], id)
		end
	end
end

function soulpit.cores()
	if not kind_of then
		index_cores()
	end
	return kind_of, core_of, by_stars
end

local function any_core()
	local ids = {}
	for id in pairs((soulpit.cores())) do
		ids[#ids + 1] = id
	end
	table.sort(ids)
	return ids[math.random(#ids)]
end

-- Another core of a difficulty, or of the same one when there is none.
local function core_near(kind, step)
	local _, core_of, by_stars = soulpit.cores()
	local stars, own = kind:BestiaryStars(), core_of[kind:raceId()]
	local found = {}
	for _, id in ipairs(by_stars[stars + step] or by_stars[stars]) do
		if id ~= own then
			found[#found + 1] = id
		end
	end
	return found[math.random(#found)] or own
end

-- Takes both things and gives one in their place, or changes nothing.
local function turn_into(player, item, target, result)
	if item.uid == target.uid then
		if item:getCount() < 2 or not item:remove(2) then
			return false
		end
	else
		local id = item:getId()
		if not item:remove(1) then
			return false
		end
		if not target:remove(1) then
			player:addItem(id, 1)
			return false
		end
	end
	player:addItem(result, 1)
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
	local kind = ItemType(result)
	-- ASSUMED(15.40): the words of Canary, corrected.
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, ("You have received %s %s."):format(kind:getArticle(), kind:getName()))
	return true
end

local function change_core(id, step)
	local action = Action()
	function action.onUse(player, item, _, target)
		local kind = target and target.isItem and target:isItem() and soulpit.cores()[target:getId()]
		if not kind then
			if id == EXALTED then
				return false
			end
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You can only use a soul prism with a soul core.")
			return true
		end
		local result = core_near(kind, step)
		if id == PRISM and math.random(100) <= chances.ominous_core then
			result = OMINOUS
		end
		return turn_into(player, item, target, result)
	end
	action:id(id)
	action:register()
end

local function drop_cores()
	local callback = EventCallback("KinetixSoulCores")
	function callback.monsterOnDropLoot(monster, corpse)
		if monster:getMonsterForgeClassification() ~= FORGE_FIENDISH_MONSTER then
			return
		end
		local player = Player(corpse:getCorpseOwner())
		if not player or not player:canReceiveLoot() then
			return
		end
		local kind, _, core_of = monster:getType(), soulpit.cores()
		local own, luck = core_of[kind:raceId()], math.random(100)
		if own and luck <= chances.own_core then
			corpse:addItem(own, 1)
		elseif luck > chances.own_core and luck <= chances.own_core + chances.other_core then
			local others = {}
			for _, other in ipairs(Game.getMonstersByRace(kind:Bestiaryrace())) do
				local core = core_of[other:raceId()]
				if core and core ~= own and other:BestiaryOccurrence() > 0 then
					others[#others + 1] = core
				end
			end
			if #others > 0 then
				corpse:addItem(others[math.random(#others)], 1)
			end
		end
		if math.random(100) <= chances.prism then
			corpse:addItem(PRISM, 1)
		end
	end
	callback:register()
end

---------------------------------------------------------------------- fight

local fight -- the one going on, if any
local ground -- places a monster may come to

-- Only what can be reached from where the last one comes: a monster behind a
-- wall would keep the wave from ending.
local function find_ground()
	local found, start = {}, place.last
	local seen, waiting = { [start.x * 65536 + start.y] = true }, { Position(start) }
	while #waiting > 0 do
		local here = table.remove(waiting)
		found[#found + 1] = here
		for x = here.x - 1, here.x + 1 do
			for y = here.y - 1, here.y + 1 do
				local place = Position(x, y, here.z)
				local tile = not seen[x * 65536 + y] and zone:isInZone(place) and Tile(place)
				seen[x * 65536 + y] = true
				if tile and tile:isWalkable(true, false, true, true, true) then
					waiting[#waiting + 1] = place
				end
			end
		end
	end
	return found
end

local function is_free()
	return not fight and table.empty(zone:getPlayers())
end

local function show_obelisk(active)
	local from, to = place.resting, place.burning
	if not active then
		from, to = to, from
	end
	place.obelisk:transformItem(from, to)
end

local function finish()
	fight = nil
	zone:removeMonsters()
	zone:removePlayers()
	show_obelisk(false)
end

local function win()
	local race, count = fight.race, 0
	for _, player in ipairs(zone:getPlayers()) do
		if fight.fighters[player:getId()] and player:getHealth() > 0 then
			native.master_soul(player, race)
			-- Some prizes ask for how many were won.
			local kept = player:kv():scoped("soulpit")
			kept:set("won", (kept:get("won") or 0) + 1)
			parts.feats.check_souls(player)
			count = count + 1
		end
	end
	native.log("debug", ("the soul of race %d was defeated by %d"):format(race, count))
	finish()
end

local function come(number, place, stacks)
	if not fight or fight.number ~= number then
		return
	end
	local monster = Game.createMonster(fight.name, place, true)
		or Game.createMonster(fight.name, place.last, false, true)
	if not monster then
		return
	end
	local might
	if stacks == LAST then
		might = ({ "overpower", "enrage", "oppress" })[math.random(3)]
	end
	native.embrace(monster, stacks, might)
	if might == "oppress" then
		-- ASSUMED(15.40): how often comes from Canary.
		native.teach_spell(monster, "soulpit oppression", 2000, 25)
		native.teach_spell(monster, "soulpit powerless", 2000, 30)
	end
end

local function begin_wave(number)
	fight.wave = fight.wave + 1
	fight.starts = native.now() + rules.countdown * 1000
	for _, band in ipairs(rules.waves[fight.wave]) do
		local stacks, count = band.stacks, band.monsters
		for _ = 1, count do
			local place = stacks == LAST and place.last or ground[math.random(#ground)]
			for second = 1, rules.countdown do
				kinetix.after(second * 1000, function()
					if fight and fight.number == number then
						place:sendMagicEffect(GLOW[stacks])
					end
				end)
			end
			kinetix.after(rules.countdown * 1000, come, number, place, stacks)
		end
	end
end

local function souls_left()
	for _, monster in ipairs(zone:getMonsters()) do
		if native.is_soul(monster) and monster:getHealth() > 0 then
			return true
		end
	end
	return false
end

-- Looks once a second at how the fight goes, so that nothing that happens
-- there can leave the pit taken.
local function watch(number)
	if not fight or fight.number ~= number then
		return
	end
	local now = native.now()
	if now >= fight.ends or table.empty(zone:getPlayers()) then
		return finish()
	end
	if now > fight.starts + 500 and not souls_left() then
		if fight.wave == #rules.waves then
			return win()
		end
		begin_wave(number)
	end
	kinetix.after(1000, watch, number)
end

local last_number = 0

-- Opens the pit for players, each going to a place of its own.
local function start(kind, players)
	ground = ground or find_ground()
	zone:removeMonsters()
	last_number = last_number + 1
	local fighters = {}
	for index, player in ipairs(players) do
		local entrance = place.entrances[index]
		player:teleportTo(entrance.to)
		entrance.to:sendMagicEffect(CONST_ME_TELEPORT)
		fighters[player:getId()] = true
	end
	fight = {
		number = last_number, name = kind.key, race = kind:raceId(), wave = 0, fighters = fighters,
		ends = native.now() + rules.minutes * 60 * 1000,
	}
	show_obelisk(true)
	begin_wave(last_number)
	kinetix.after(1000, watch, last_number)
end

local function use_core(player, item, _, target)
	if not target or not target.isItem or not target:isItem() then
		return false
	end
	local cores, id = soulpit.cores(), target:getId()
	if cores[id] and cores[item:getId()] then
		return turn_into(player, item, target, any_core())
	elseif id ~= place.resting and id ~= place.burning then
		return false
	elseif id == place.burning or not is_free() then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Someone is fighting in the soulpit!")
		return true
	end
	local kind, players, is_there = cores[item:getId()], {}, false
	for _, entrance in ipairs(place.entrances) do
		local tile = Tile(entrance.from)
		local other = tile and tile:getTopCreature()
		if other and other:isPlayer() then
			players[#players + 1] = other
			is_there = is_there or other:getId() == player:getId()
		end
	end
	if not kind or not is_there or not item:remove(1) then
		return false
	end
	start(kind, players)
	return true
end

local function use_obelisk(player, item)
	if item:getId() == place.burning or not is_free() then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Someone is fighting in the soulpit!")
	else
		if not native.open_pit(player) then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Soulpit encounters are not available on this server.")
		end
	end
	return true
end

-- Who chose a race in the window begins the fight, unless it is told why not.
-- No level is needed.
function kinetix.hooks.pit(who, race)
	local player = classes.old(who)
	if not rules then
		return "Soulpit encounters are not available on this server."
	end
	local kinds, cores = soulpit.cores()
	local kind = kinds[cores[race] or 0]
	if not kind then
		return "That creature is not available in the Soulpit."
	end
	local here, there = player:getPosition(), place.obelisk
	if here.z ~= there.z or here:getDistance(there) > 3 then
		return "The Soulpit entrance is no longer authorized."
	elseif not is_free() then
		return "Someone is fighting in the soulpit!"
	end
	start(kind, { player })
end

------------------------------------------------------------------- for others

function Player:addAnimusMastery(name)
	local kind = MonsterType(name)
	return kind ~= nil and native.set_animus(self, kind:raceId(), true)
end

function Player:removeAnimusMastery(name)
	local kind = MonsterType(name)
	return kind ~= nil and native.set_animus(self, kind:raceId(), false)
end

function Player:hasAnimusMastery(name)
	local kind = MonsterType(name)
	return kind ~= nil and native.has_animus(self, kind:raceId())
end

function soulpit.arrive(player)
	if not rules then
		return
	end
	-- Whoever left during a fight does not come back to it.
	if zone:isInZone(player:getPosition()) then
		player:teleportTo(place.exit)
	end
end

function soulpit.after_library()
	if not rules then
		return
	end
	zone = Zone("soulpit")
	zone:addArea(place.from, place.to)
	zone:setRemoveDestination(place.exit)
	zone:blockFamiliars()
	zone:trapMonsters()

	local action = Action()
	action.onUse = use_core
	for _, id in ipairs(all_cores()) do
		action:id(id)
	end
	action:register()
	local obelisk = Action()
	obelisk.onUse = use_obelisk
	obelisk:id(place.resting, place.burning)
	obelisk:register()
	change_core(PRISM, 1)
	change_core(EXALTED, -1)
	drop_cores()
end

-- The 3 is who casts it.
local FEAR_AREA = {
	{ 0, 1, 1, 1, 0 },
	{ 1, 1, 1, 1, 1 },
	{ 1, 1, 3, 1, 1 },
	{ 1, 1, 1, 1, 1 },
	{ 0, 1, 1, 1, 0 },
}
local ROOT_AREA = {
	{ 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0 },
	{ 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0 },
	{ 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0 },
	{ 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0 },
	{ 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0 },
	{ 0, 1, 1, 1, 1, 1, 0, 0, 0, 1, 1, 1, 1, 1, 0 },
	{ 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0 },
	{ 1, 1, 1, 1, 1, 0, 0, 3, 0, 0, 1, 1, 1, 1, 1 },
	{ 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0 },
	{ 0, 1, 1, 1, 1, 1, 0, 0, 0, 1, 1, 1, 1, 1, 0 },
	{ 0, 0, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 0, 0 },
	{ 0, 0, 0, 1, 1, 1, 0, 1, 1, 1, 1, 1, 0, 0, 0 },
	{ 0, 0, 0, 0, 1, 1, 0, 1, 1, 1, 1, 0, 0, 0, 0 },
	{ 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0 },
	{ 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0 },
}

-- Rooted, feared and hexed at once. ASSUMED(15.40): areas, times and how
-- strong the hex is come from Canary, which casts the hex by itself.
function soulpit.after_scripts()
	if not rules then
		return
	end
	local combats = {}
	for index, it in ipairs({
		{ CONST_ME_ROOTS, ROOT_AREA, CONDITION_ROOTED },
		{ CONST_ME_BLUE_GHOST, FEAR_AREA, CONDITION_FEARED },
	}) do
		local combat = Combat()
		combat:setParameter(COMBAT_PARAM_EFFECT, it[1])
		combat:setArea(createCombatArea(it[2]))
		local bound = Condition(it[3])
		bound:setParameter(CONDITION_PARAM_TICKS, 3000)
		combat:addCondition(bound)
		local hex = Condition(CONDITION_INTENSEHEX)
		hex:setParameter(CONDITION_PARAM_BUFF_DAMAGEDEALT, 50)
		hex:setParameter(CONDITION_PARAM_BUFF_HEALINGRECEIVED, 50)
		hex:setParameter(CONDITION_PARAM_TICKS, 3000)
		combat:addCondition(hex)
		combats[index] = combat
	end
	local spell = Spell("instant")
	function spell.onCastSpell(creature, variant)
		for _, combat in ipairs(combats) do
			combat:execute(creature, variant)
		end
		return true
	end
	spell:name("soulpit oppression")
	spell:words("###kinetix_soulpit")
	spell:blockWalls(true)
	spell:needLearn(true)
	spell:isAggressive(true)
	spell:register()
end

return soulpit
