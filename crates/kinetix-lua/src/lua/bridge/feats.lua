-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What earns the achievements that ask for a collection, for kills, for trips
-- or for a quest. The rules are in `systems/achievements/rules.toml`; the ones
-- of a single action are in the script of it.
local kinetix, parts = ...
local native, classes = kinetix.native, parts.classes
local old = classes.old

local feats = {}

local rules
local kills, sets, last_blows = {}, {}, {} -- by the name of a monster
local steps, repeated = {}, {} -- by the number of a quest value
local ANYONE = "" -- a trip with any NPC
local trips = {} -- by the name of an NPC

local KINDS = {
	outfit = { "looks", "addons" },
	mount = { "mounts" },
	bestiary = { "count" },
	kill = { "monsters", "times" },
	each = { "monsters" },
	trip = { "times" },
	quest = { "steps" },
	repeated = { "quests", "times" },
}

local function add(list, key, value)
	list[key] = list[key] or {}
	table.insert(list[key], value)
end

function feats.read(folder)
	rules = native.read_settings(folder .. "/systems/achievements/rules.toml", true)
	for kind, list in pairs(rules) do
		local needed = KINDS[kind]
		if not needed then
			error(("achievements/rules.toml: there is no rule '%s'"):format(kind), 0)
		end
		for _, rule in ipairs(list) do
			local ok, info = pcall(Game.getAchievementInfoByName, rule.achievement)
			if not ok then
				error("achievements/rules.toml: there is no achievement '" .. tostring(rule.achievement) .. "'", 0)
			end
			rule.number = info.id
			for _, field in ipairs(needed) do
				if rule[field] == nil then
					error(("achievements/rules.toml: '%s' lacks '%s'"):format(rule.achievement, field), 0)
				end
			end
		end
	end
	for kind in pairs(KINDS) do
		rules[kind] = rules[kind] or {}
	end
	for _, rule in ipairs(rules.kill) do
		for _, name in ipairs(rule.monsters) do
			add(kills, name:lower(), rule)
		end
	end
	for _, rule in ipairs(rules.each) do
		for _, name in ipairs(rule.monsters) do
			add(sets, name:lower(), rule)
		end
	end
	for _, rule in ipairs(rules.trip) do
		for _, name in ipairs(rule.npcs or { ANYONE }) do
			add(trips, name:lower(), rule)
		end
	end
end

-- Once the quests of the server are known.
function feats.after_library()
	for _, rule in ipairs(rules.kill) do
		rule.value = rule.quest and parts.storages.number_of(rule.quest)
	end
	for _, rule in ipairs(rules.quest) do
		for _, step in ipairs(rule.steps) do
			step.number = parts.storages.number_of(step.quest)
			add(steps, step.number, rule)
		end
		if rule.monster then
			add(last_blows, rule.monster:lower(), rule)
		end
	end
	for _, rule in ipairs(rules.repeated) do
		for _, quest in ipairs(rule.quests) do
			add(repeated, parts.storages.number_of(quest), rule)
		end
	end
end

---------------------------------------------------------------- what is counted

-- One more time of what an achievement asks for.
function Player:addAchievementProgress(achievement, total)
	local info = Game.getAchievementInfoById(achievement)
	local kept, name = self:kv():scoped("achievements"), info.name .. "-progress"
	local count = (kept:get(name) or 0) + 1
	if count > total then
		return
	end
	if count == total then
		self:addAchievement(info.id)
	end
	kept:set(name, count)
end

-- One of the different things an achievement asks for.
function Player:addAchievementPart(achievement, part, total)
	local info = Game.getAchievementInfoById(achievement)
	if self:hasAchievement(info.id) then
		return
	end
	local kept = self:kv():scoped("achievements"):scoped("parts-" .. info.id)
	if kept:get(part) then
		return
	end
	kept:set(part, true)
	local count = (kept:get("count") or 0) + 1
	kept:set("count", count)
	if count >= total then
		self:addAchievement(info.id)
	end
end

------------------------------------------------------------------- what is owned

local function has_any(player, rule)
	for _, look in ipairs(rule.looks or {}) do
		if player:hasOutfit(look, rule.addons) then
			return true
		end
	end
	for _, mount in ipairs(rule.mounts or {}) do
		if player:hasMount(mount) then
			return true
		end
	end
	return false
end

local function check_owned(player, list)
	-- The staff wears everything.
	if player:getGroup():getAccess() then
		return
	end
	for _, rule in ipairs(list) do
		if not player:hasAchievement(rule.number) and has_any(player, rule) then
			player:addAchievement(rule.number)
		end
	end
end

local function check_beasts(player)
	for _, rule in ipairs(rules.bestiary) do
		if not player:hasAchievement(rule.number) and native.beasts_known(player, rule.stars) >= rule.count then
			player:addAchievement(rule.number)
		end
	end
end

function kinetix.hooks.gained(who, what)
	local player = old(who)
	if what == "beast" then
		check_beasts(player)
	else
		check_owned(player, rules[what])
	end
end

-- One soul mastered in every class of the bestiary.
local SOUL_CRUSHER = "Soul Crusher"
local classes_of_beasts

function feats.check_souls(player)
	if player:hasAchievement(SOUL_CRUSHER) then
		return
	end
	if not classes_of_beasts then
		classes_of_beasts = {}
		for stars = 0, 5 do
			for _, kind in ipairs(Game.getMonstersByBestiaryStars(stars)) do
				if kind:raceId() > 0 and kind:Bestiaryrace() > 0 then
					add(classes_of_beasts, kind:Bestiaryrace(), kind:name())
				end
			end
		end
	end
	for _, names in pairs(classes_of_beasts) do
		local mastered = false
		for _, name in ipairs(names) do
			if player:hasAnimusMastery(name) then
				mastered = true
				break
			end
		end
		if not mastered then
			return
		end
	end
	if next(classes_of_beasts) then
		player:addAchievement(SOUL_CRUSHER)
	end
end

-------------------------------------------------------------------- the quests

local function killed_for_quests(player)
	return player:kv():scoped("achievements"):scoped("quest-kills")
end

local function check_quest(player, rule)
	if player:hasAchievement(rule.number) then
		return
	end
	for _, step in ipairs(rule.steps) do
		if player:getStorageValue(step.number) < step.value then
			return
		end
	end
	if rule.monster and not killed_for_quests(player):get(rule.monster:lower()) then
		return
	end
	player:addAchievement(rule.number)
end

-- A value of a quest changed.
function feats.note(player, key)
	-- What the server gives for free is not a finished quest.
	if parts.quests.granting then
		return
	end
	for _, rule in ipairs(steps[key] or {}) do
		check_quest(player, rule)
	end
	for _, rule in ipairs(repeated[key] or {}) do
		local kept = player:kv():scoped("achievements"):scoped("parts-" .. rule.number)
		for time = 1, rule.times do
			local part = key .. "-" .. time
			if not kept:get(part) then
				player:addAchievementPart(rule.number, part, #rule.quests * rule.times)
				break
			end
		end
	end
end

--------------------------------------------------------------------- the kills

-- Of Goshnar, kept by `lib/quests/taints.lua`.
local function taints_of(player)
	local kept = player:own():data("soul_war.taints")
	return kept and #kept.bosses or 0
end

function feats.killed(player, monster)
	if monster:getMaster() then
		return
	end
	local name = monster:getType():name():lower()
	for _, rule in ipairs(kills[name] or {}) do
		local counts = (not rule.value or player:getStorageValue(rule.value) >= 1)
			and (not rule.hazard or player:getHazardSystemPoints() >= rule.hazard)
		if counts then
			player:addAchievementProgress(rule.number, rule.times)
		end
	end
	for _, rule in ipairs(sets[name] or {}) do
		if not rule.taints or taints_of(player) >= rule.taints then
			player:addAchievementPart(rule.number, name, #rule.monsters)
		end
	end
	for _, rule in ipairs(last_blows[name] or {}) do
		if not player:hasAchievement(rule.number) then
			killed_for_quests(player):set(name, true)
			check_quest(player, rule)
		end
	end
end

function kinetix.hooks.travelled(who, npc)
	for _, name in ipairs({ ANYONE, npc:lower() }) do
		for _, rule in ipairs(trips[name] or {}) do
			old(who):addAchievementProgress(rule.number, rule.times)
		end
	end
end

-- What the character already had, if a rule is new.
kinetix.listen("login", function(who)
	local player = old(who)
	check_owned(player, rules.outfit)
	check_owned(player, rules.mount)
	check_beasts(player)
	for _, rule in ipairs(rules.quest) do
		if not rule.is_free then
			check_quest(player, rule)
		end
	end
end, function() end)

return feats
