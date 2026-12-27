-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Skills trained while away, on the statues of the training rooms. The time
-- for it, up to 12 hours, comes back as the player is away without training.
-- ASSUMED(15.40): how much is learned is as in Canary.
local SHORTEST = 10 * 60 -- seconds
local LONGEST = 12 * 60 -- minutes
local MOST_AWAY = 21 * 24 * 60 -- minutes; more than this changes nothing

-- An attack of common weapons takes 2 seconds, and only some of them count.
local seconds_for_a_try = { fist = 4, club = 4, sword = 4, axe = 4, distance = 8, shielding = 4 }
local MANA_AT_ONCE = 2

-- Without premium they learn slower, and only up to a level (tibia.com). For
-- fists only the level is official.
local limits = { distance = { part = 0.10, level = 50 }, magic = { part = 0.40, level = 30 } }
for _, skill in ipairs({ "fist", "club", "sword", "axe", "shielding" }) do
	limits[skill] = { part = 0.15, level = 50 }
end

local function learn(player, skill, tries)
	local limit = not player:is_premium() and limits[skill]
	if limit then
		player:learn_away(skill, tries * limit.part, limit.level)
	else
		player:learn_away(skill, tries)
	end
end

local function amount(count, name)
	return ("%d %s%s"):format(count, name, count == 1 and "" or "s")
end

local function in_words(minutes)
	local hours, rest = math.floor(minutes / 60), minutes % 60
	if hours == 0 then
		return amount(rest, "minute")
	end
	return amount(hours, "hour") .. (rest > 0 and " and " .. amount(rest, "minute") or "")
end

on.login(function(player)
	local away = player:time_away()
	local minutes, skill = math.min(math.floor(away / 60), MOST_AWAY), player:trains_away()
	if not skill then
		return player:add_training_time(minutes)
	end
	player:end_training_away()
	if away < SHORTEST then
		return player:message("You must be logged out for more than 10 minutes to start offline training.", "training")
	end
	local trained = math.min(minutes, LONGEST, player:training_time())
	player:add_training_time(minutes - trained - trained)
	if trained < 1 then
		return
	end
	player:message(("During your absence you trained for %s."):format(in_words(trained)), "training")

	local seconds, tries = trained * 60, nil
	if skill == "magic" then
		local vocation = world.vocation(player:vocation())
		-- Promoted or not, it learns as who is.
		vocation = vocation.promotion and world.vocation(vocation.promotion) or vocation
		tries = seconds * MANA_AT_ONCE / math.max(1, vocation.mana_every)
	else
		tries = seconds / seconds_for_a_try[skill]
	end
	learn(player, skill, tries * setting("rateOfflineTrainingSpeed"))
	learn(player, "shielding", seconds / 4)
end)
