-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Achievements are values kept about a player, under the names Canary uses.
local kinetix, parts = ...
local native, classes = kinetix.native, parts.classes

local by_id, by_name = {}, {}

local achievements = {}

-- The list of `systems/achievements/achievements.toml`.
function achievements.read(folder)
	local list = native.read_settings(folder .. "/systems/achievements/achievements.toml", true).achievement or {}
	for _, it in ipairs(list) do
		local id, name = it.number, it.name
		if type(id) ~= "number" or type(name) ~= "string" then
			error("achievements.toml: an achievement has no number or no name", 0)
		elseif by_id[id] or by_name[name] then
			error(("achievements.toml: the achievement %d '%s' is there twice"):format(id, name), 0)
		end
		local achievement = {
			id = id, name = name, description = it.description or "",
			secret = it.is_secret == true, grade = it.grade or 0, points = it.points or 0,
		}
		by_id[id], by_name[name] = achievement, achievement
		native.note_achievement(id, name, achievement.description, achievement.secret, achievement.grade,
			achievement.points)
	end
end

local function find(value)
	local achievement = by_id[value] or by_name[value]
	if not achievement then
		error("there is no achievement '" .. tostring(value) .. "'", 3)
	end
	return achievement
end

-- A copy, so that a script does not change what the others see.
local function copy(achievement)
	local result = {}
	for name, value in pairs(achievement) do
		result[name] = value
	end
	return result
end

function Game.getAchievementInfoById(id)
	return copy(find(id))
end
Game.getAchievementInfoByName = Game.getAchievementInfoById

local function list(wanted)
	local found = {}
	for _, achievement in pairs(by_id) do
		if wanted == nil or achievement.secret == wanted then
			found[#found + 1] = copy(achievement)
		end
	end
	table.sort(found, function(one, other)
		return one.id < other.id
	end)
	return found
end

function Game.getAchievements()
	return list()
end

function Game.getSecretAchievements()
	return list(true)
end

function Game.getPublicAchievements()
	return list(false)
end

local POINTS = "achievements.points"

local function unlocked(achievement)
	return "achievements.unlocked." .. achievement.name
end

function Player:hasAchievement(value)
	return native.data(self, unlocked(find(value))) ~= nil
end

function Player:getAchievementPoints()
	return native.data(self, POINTS) or 0
end

function Player:addAchievementPoints(points)
	return native.set_data(self, POINTS, self:getAchievementPoints() + math.max(0, points))
end

function Player:removeAchievementPoints(points)
	return native.set_data(self, POINTS, math.max(0, self:getAchievementPoints() - math.max(0, points)))
end

function Player:addAchievement(value, silent)
	local achievement = find(value)
	if self:hasAchievement(value) or not native.set_data(self, unlocked(achievement), os.time()) then
		return false
	end
	self:addAchievementPoints(achievement.points)
	native.celebrate_achievement(self, achievement.name)
	if silent ~= false then
		native.tell(self, "event", ('Congratulations! You earned the achievement "%s".'):format(achievement.name))
	end
	return true
end

-- Asked by the scripts of this server, which know achievements by name.
function kinetix.hooks.counted(who, name, goal)
	find(name)
	local player = classes.old(who)
	player:addAchievementProgress(name, goal)
	return true
end

function kinetix.hooks.collected(who, name, part, goal)
	classes.old(who):addAchievementPart(name, part, goal)
	return true
end

function Player:removeAchievement(value)
	local achievement = find(value)
	if not self:hasAchievement(value) then
		return false
	end
	self:removeAchievementPoints(achievement.points)
	return native.set_data(self, unlocked(achievement), nil)
end

------------------------------------------------------------------------ titles

-- False when there is no such title. Canary answers true to any number.
function Player:addTitle(id)
	return native.give_title(self, id)
end

function Player:getTitles()
	local found = {}
	for id, texts in pairs(native.titles(self)) do
		found[#found + 1] = { id = id, name = texts[1], description = texts[2] }
	end
	table.sort(found, function(one, other)
		return one.id < other.id
	end)
	return found
end

-- False when there is no such badge or the player already has it.
function Player:addBadge(id)
	return native.give_badge(self, id)
end

function Player:getLoyaltyPoints()
	return (native.loyalty(self))
end

function Player:getLoyaltyBonus()
	return (select(2, native.loyalty(self)))
end

function Player:getLoyaltyTitle()
	return (select(3, native.loyalty(self)))
end

function Player:setCurrentTitle(id)
	return native.show_title(self, id)
end

return achievements
