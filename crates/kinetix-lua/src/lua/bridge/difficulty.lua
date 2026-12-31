-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The difficulty a team chooses for a boss: what each player opened, the
-- window where the leader chooses and what a victory gives. The engine makes
-- the fight harder; the numbers are in `systems/boss-difficulty`.
local kinetix, parts = ...
local native, classes = kinetix.native, parts.classes

local difficulty = {}

local FIRST = 1
local MOST = 65535 -- there is no last level, but this is what fits in the packet

local rules
local bosses = {} -- by name, in small letters

function difficulty.read(folder)
	rules = native.read_settings(folder .. "/systems/boss-difficulty/boss-difficulty.toml", true)
	if next(rules) == nil then
		return
	end
	for _, name in ipairs({
		"opens_ahead", "damage_per_level", "health_per_level", "loot_per_level", "learning_damage",
		"bad_luck_per_victory",
	}) do
		if type(rules[name]) ~= "number" or rules[name] < 0 then
			error(("boss-difficulty.toml: '%s' must be a number"):format(name), 0)
		end
	end
	bosses = {}
	for _, boss in ipairs(rules.boss or {}) do
		if type(boss.name) ~= "string" then
			error("boss-difficulty.toml: a boss has no name", 0)
		end
		for _, list in ipairs({ "changes", "items", "titles" }) do
			boss[list] = boss[list] or {}
			for _, it in ipairs(boss[list]) do
				if type(it.level) ~= "number" then
					error(("boss-difficulty.toml: something in '%s' of %s has no level"):format(list, boss.name), 0)
				end
			end
		end
		bosses[boss.name:lower()] = boss
	end
end

function difficulty.knows(name)
	return bosses[name:lower()] ~= nil
end

------------------------------------------------------------------ what counts

local function above_first(level)
	return math.max(0, level - FIRST)
end

-- What the engine changes in the room, in hundredths of the usual.
function difficulty.trial(level)
	if level == 0 then
		return rules.learning_damage, 100
	end
	return 100 + rules.damage_per_level * above_first(level), 100 + rules.health_per_level * above_first(level)
end

function difficulty.loot_times(level)
	return 1 + rules.loot_per_level * above_first(level) / 100
end

local function kept(player)
	return player:kv():scoped("boss-difficulty")
end

local function race_of(name)
	local kind = MonsterType(name)
	return kind and kind:raceId() or error("there is no boss '" .. tostring(name) .. "'", 3)
end

-- The highest level a player may choose.
local function opened(player, race)
	local beaten = kept(player):get("cleared." .. race)
	return beaten and math.min(MOST, beaten + rules.opens_ahead) or FIRST
end

local function has_title(player, number)
	return native.titles(player)[number] ~= nil
end

-- The luck of who had none, in percent.
local function bad_luck(player, race, boss)
	if not boss.best_pieces or kept(player):get("pity-done." .. race) then
		return 0
	end
	return kept(player):get("pity." .. race) or 0
end

local function percent_of(item, level)
	return item.chance + item.more * (level - item.level)
end

-- How many times more often each item comes for a player.
function difficulty.odds(player, name, race, level)
	local boss, items, times = bosses[name:lower()], {}, {}
	local function add(item, odds)
		items[#items + 1], times[#times + 1] = item, odds
	end
	local luck = bad_luck(player, race, boss)
	if luck > 0 then
		for _, item in ipairs(boss.best_pieces) do
			add(item, 1 + luck / 100)
		end
	end
	for _, it in ipairs(boss.items) do
		if level < it.level then
			add(it.item, 0)
		elseif it.chance then
			add(it.item, percent_of(it, level) / it.chance)
		end
	end
	return items, times
end

-- Bad luck grows until one of the best pieces comes.
function difficulty.note_loot(player, name, race, found)
	local boss, data = bosses[name:lower()], kept(player)
	if not boss.best_pieces or data:get("pity-done." .. race) then
		return
	end
	local best = {}
	for _, item in ipairs(boss.best_pieces) do
		best[item] = true
	end
	for _, item in ipairs(found) do
		if best[item] then
			data:set("pity." .. race, 0)
			if boss.luck_ends then
				data:set("pity-done." .. race, true)
			end
			return
		end
	end
	data:set("pity." .. race, (data:get("pity." .. race) or 0) + rules.bad_luck_per_victory)
end

-- ASSUMED(15.40): what is opened is told in these words, on the screen.
function difficulty.won(player, name, race, level)
	local data, before = kept(player), opened(player, race)
	if level > (data:get("cleared." .. race) or -1) then
		data:set("cleared." .. race, level)
	end
	local boss = bosses[name:lower()]
	if boss and level >= FIRST then
		for _, title in ipairs(boss.titles) do
			if level >= title.level and not has_title(player, title.number) then
				player:addTitle(title.number)
			end
		end
		if boss.is_record and level > (native.data(player, "totals.phosphorus_record") or 0) then
			native.set_data(player, "totals.phosphorus_record", level)
		end
	end
	local now = opened(player, race)
	if now > before then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, ("You unlocked difficulty %d against %s."):format(now, name))
	end
end

-- The highest level a player won; zero for none.
local function beaten(player, name)
	return kept(player):get("cleared." .. race_of(name)) or 0
end

-- For the rooms of bosses and for the own API.
kinetix.difficulty = {
	beaten = function(player, name) return beaten(classes.old(player), name) end,
	trial = difficulty.trial,
	ask = function(...) return difficulty.ask(...) end,
	won = function(player, name, level)
		difficulty.won(classes.old(player), name, race_of(name), level)
	end,
}

-- For the scripts of quests.
BossDifficulty = {}

function BossDifficulty.opened(player, name)
	return opened(player, race_of(name))
end

-- For the staff.
function kinetix.hooks.open_difficulty(who, name, beaten)
	local kind = MonsterType(name)
	if not kind or not bosses[name:lower()] then
		return nil
	end
	local player = classes.old(who)
	kept(player):set("cleared." .. kind:raceId(), beaten)
	return opened(player, kind:raceId())
end

------------------------------------------------------------------- the window

-- 0x2F, to the client: 0 = whole window, 1 = close, 2 = what changed.
-- 0xC2, from the client: 0 = start, 1 = cancel, 2 = another level.
local WINDOW, ANSWER = 0x2F, 0xC2
local WHOLE, CLOSE, CHANGED = 0, 1, 2
local START, CANCEL, SELECT = 0, 1, 2
local PLACES = 5 -- names that the packet has room for
local LOOKS_EVERY = 1000 -- milliseconds: whoever steps away closes it

local windows = {} -- by number of the player
local open = {} -- by name of the boss

-- What a level brings: against the team and in favor of it.
local function describe(boss, level, player)
	if level == 0 then
		local less = 100 - rules.learning_damage
		return { "No Boss Loot.", "No Bosstiary Progress." },
			{ ("All characters and their summons receive %d%% less damage."):format(less) }
	end
	local against, favor = {}, {}
	if level > FIRST then
		local harm, health = difficulty.trial(level)
		against[1] = ("All characters and their summons receive %d%% more damage."):format(harm - 100)
		against[2] = ("Hit points of monsters increased by %d%%."):format(health - 100)
		favor[1] = ("%d%% more loot."):format(rules.loot_per_level * above_first(level))
	end
	for _, it in ipairs(boss.changes) do
		if level >= it.level then
			against[#against + 1] = it.text
		end
	end
	for _, it in ipairs(boss.items) do
		if level >= it.level then
			favor[#favor + 1] = it.chance and it.text:format(tostring(percent_of(it, level))) or it.text
		end
	end
	for _, title in ipairs(boss.titles) do
		if level >= title.level and not has_title(player, title.number) then
			favor[#favor + 1] = ("Title '%s' unlocked."):format(title.name)
		end
	end
	return against, favor
end

local function add_texts(message, texts)
	message:addByte(#texts)
	for _, text in ipairs(texts) do
		message:addString(text)
	end
end

local function show(player, window, mode)
	local message = NetworkMessage()
	message:addByte(WINDOW)
	message:addByte(mode)
	if mode == WHOLE then
		message:addU32(window.race) -- comes back in the answer
		message:addByte(player:getId() == window.leader and 0 or 1)
		message:addU16(window.race)
		message:addU16(0) -- the lowest level
		message:addU16(window.most)
		message:addU16(opened(player, window.race))
		message:addU32(bad_luck(player, window.race, window.boss) * 1000)
		for place = 1, PLACES do
			message:addString(window.names[place] or "")
		end
	end
	message:addU16(window.level)
	local against, favor = describe(window.boss, window.level, player)
	add_texts(message, against)
	add_texts(message, favor)
	message:sendToPlayer(player)
end

local function each(window, run)
	for _, number in ipairs(window.players) do
		local player = Player(number)
		if player then
			run(player)
		end
	end
end

local function close(window)
	if open[window.name] ~= window then
		return
	end
	open[window.name] = nil
	kinetix.end_room_offer(window.leader)
	for _, number in ipairs(window.players) do
		windows[number] = nil
	end
	each(window, function(player)
		local message = NetworkMessage()
		message:addByte(WINDOW)
		message:addByte(CLOSE)
		message:sendToPlayer(player)
	end)
end

local function same_team(window)
	local there = window.room:team()
	if #there ~= #window.players then
		return false
	end
	for index, player in ipairs(there) do
		if player:number() ~= window.players[index] then
			return false
		end
	end
	return true
end

local function look(window)
	if open[window.name] ~= window then
		return
	elseif not same_team(window) then
		return close(window)
	end
	kinetix.after(LOOKS_EVERY, look, window)
end

-- Opens it for everyone before the lever of a room.
function difficulty.ask(room, leader, team)
	local name, players = room:name():lower(), {}
	if open[name] then
		close(open[name])
	end
	local window = {
		name = name, boss = bosses[name], race = race_of(name), room = room,
		leader = leader:number(), players = {}, names = {}, level = FIRST, most = MOST,
	}
	for index, member in ipairs(team) do
		local player = classes.old(member)
		players[index] = player
		if windows[player:getId()] then
			close(windows[player:getId()])
		end
		window.players[index], window.names[index] = player:getId(), player:getName()
		-- Who opened the least holds the others back.
		window.most = math.min(window.most, opened(player, window.race))
	end
	open[window.name] = window
	for _, player in ipairs(players) do
		windows[player:getId()] = window
		show(player, window, WHOLE)
	end
	kinetix.after(LOOKS_EVERY, look, window)
end

parts.answer_packet(ANSWER, function(player, message)
	if message:getUnreadBytes() < 5 then
		return
	end
	local race, action = message:getU32(), message:getByte()
	local window = windows[player:getId()]
	if not window or window.race ~= race then
		return
	end
	-- ASSUMED(15.40): whoever cancels does it for all.
	if action == CANCEL then
		return close(window)
	elseif player:getId() ~= window.leader or message:getUnreadBytes() < 2 then
		return
	end
	-- More than the team may choose becomes the most it may.
	local level = math.min(message:getU16(), window.most)
	if action == SELECT then
		window.level = level
		each(window, function(one)
			show(one, window, CHANGED)
		end)
	elseif action == START then
		local same, copy = same_team(window), kinetix.end_room_offer(window.leader) or false
		close(window)
		if same then
			window.room:pull(native.numbered(player:getId()), level, copy)
		end
	end
end)

return difficulty
