-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What the whole world does together during an event of the year, and what it
-- has for it afterwards.
--
-- An event begins, and ends, as the server starts. While it is on, everyone
-- adds to one count. If that got to `needed`, the reward begins as the server
-- starts after the event, and lasts for `days`.
local world_quest = {}

local Quest = {} -- what every one of them can do

local DAY = 24 * 60 * 60
-- After this long without the event, the next time is another edition of it.
local FORGOTTEN = 3 * DAY
local LOOK_EVERY = 60

local function tell(quest, what, ...)
	for _, run in ipairs(quest.runs[what]) do
		run(quest, ...)
	end
end

local function start(quest)
	local given, seen = quest.given, quest:get("seen")
	local is_new = false
	quest.is_on = world.has_event(given.event)
	if quest.is_on then
		is_new = time() - seen > FORGOTTEN
		if is_new then
			quest:set("edition", quest:edition() + 1)
			quest:set("progress", 0)
			quest:set("until", 0)
		end
		quest:set("seen", time())
	elseif given.finish and quest:edition() > 0 and quest:get("until") == 0 then
		given.finish(quest)
	end
	if (not quest.is_on or given.early) and quest:is_done() and quest:get("until") == 0 and quest:is_recent() then
		quest:set("until", time() + given.days * DAY)
	end
	quest.gives = quest:has_reward()
	if quest.gives and given.experience then
		world.give_experience(quest.name, given.experience)
	end
	tell(quest, quest.is_on and "open" or "ended", is_new, seen)
end

local function look(quest)
	if quest.is_on then
		quest:set("seen", time())
	end
	if quest.gives and not quest:has_reward() then
		quest.gives = false
		world.end_experience(quest.name)
		tell(quest, "over")
	end
end

-- { event = "Bewitched", needed = 12, days = 10, experience = { percent = 150 } }:
-- the event as events.toml calls it and, if the world learns more for it, what
-- `world.give_experience` takes. With `early` the reward does not wait for the
-- end of the event, only for the next start. `finish(quest)` runs before the
-- count is looked at, once the event is not on.
function world_quest.new(name, given)
	assert(type(given.needed) == "number" and given.needed >= 1, name .. " needs a count to get to")
	assert(type(given.days) == "number", name .. " needs the days of the reward")
	local quest = {
		name = name, given = given, is_on = false, gives = false, runs = { open = {}, ended = {}, over = {} },
	}
	for word, run in pairs(Quest) do
		quest[word] = run
	end
	on.startup(function() start(quest) end)
	on.every(LOOK_EVERY, function() look(quest) end)
	return quest
end

-- Runs as the server starts with the event on: run(quest, is_new, seen), where
-- `is_new` tells that another edition began and `seen` when it was last on.
function Quest:on_open(run)
	table.insert(self.runs.open, run)
end

-- Runs as the server starts without the event.
function Quest:on_end(run)
	table.insert(self.runs.ended, run)
end

-- Runs when the days of the reward are over.
function Quest:on_over(run)
	table.insert(self.runs.over, run)
end

------------------------------------------------------------ what the world did

-- A number kept about it; zero if there is none.
function Quest:get(key)
	return world.data(("world_quest.%s.%s"):format(self.name, key)) or 0
end

function Quest:set(key, value)
	world.set_data(("world_quest.%s.%s"):format(self.name, key), value)
end

function Quest:edition()
	return self:get("edition")
end

function Quest:progress()
	return self:get("progress")
end

function Quest:is_done()
	return self:progress() >= self.given.needed
end

-- Adds to the count. True if the world got there with this.
function Quest:add(amount)
	local before = self:progress()
	self:set("progress", before + amount)
	return before < self.given.needed and before + amount >= self.given.needed
end

-- Whether the world has the reward now.
function Quest:has_reward()
	return (not self.is_on or self.given.early == true) and time() < self:get("until")
end

-- Whether the last edition was not long ago, for who still claims something.
function Quest:is_recent()
	return self:edition() > 0 and time() - self:get("seen") < self.given.days * DAY
end

----------------------------------------------------------- what each player did

local function all_of(quest, player)
	return player:data("world_quest." .. quest.name) or {}
end

local function keep(quest, player, all)
	player:set_data("world_quest." .. quest.name, all)
end

-- Something about the player in this edition, or nothing.
function Quest:mark(player, key)
	local all = all_of(self, player)
	return all.edition == self:edition() and all.marks and all.marks[key] or nil
end

function Quest:set_mark(player, key, value)
	local all = all_of(self, player)
	if all.edition ~= self:edition() or not all.marks then
		all.edition, all.marks = self:edition(), {}
	end
	all.marks[key] = value
	keep(self, player, all)
end

-- A number about the player for all the years.
function Quest:total(player, key)
	local totals = all_of(self, player).totals
	return totals and totals[key] or 0
end

function Quest:set_total(player, key, value)
	local all = all_of(self, player)
	all.totals = all.totals or {}
	all.totals[key] = value
	keep(self, player, all)
end

function Quest:add_total(player, key, amount)
	local total = self:total(player, key) + amount
	self:set_total(player, key, total)
	return total
end

return world_quest
