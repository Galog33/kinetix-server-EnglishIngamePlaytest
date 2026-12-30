-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The war against the hive: what Orockle asks for, what it is worth and how far
-- everyone together has weakened the hive. Told by players (TibiaWiki, War
-- Against the Hive Quest).
--
--   1. The hive is closed.
--   2. The eastern tower is open.
--   3. Both are, for some days.
local world_changes = include("world_changes")
local hive = {}

hive.ACTIONS = 200 -- missions done in one day, by everyone, for the next stage
hive.OPEN_DAYS = 5
hive.QUIT_REST = 30 * 60
hive.PHEROMONE_COST, hive.PHEROMONE_LASTS = 50, 7 * 24 * 60 * 60

local QUEST = "U9_4.TheHive."
local WAR, FAVOUR = QUEST .. "WarExperience", QUEST .. "Favour"
local PHEROMONE, QUIT = "hive.pheromone", "hive.quit"
local ANTENNAE = "hive.antennae"
local ON, DONE, IDLE = 1, 2, 3

------------------------------------------------------------------- the missions

hive.missions = {
	Blind = {
		stage = 1, wanted = 8, items = { 13974 }, -- strange powder
		achievements = { { "Minor Disturbance", 10 }, { "Dazzler", 50 }, { "Hive Blinder", 100 } },
	},
	Digestion = {
		stage = 1, wanted = 7, items = { 13976 }, -- blob bomb
		achievements = { { "Hickup", 10 }, { "Heartburn", 50 }, { "Stomach Ulcer", 100 } },
	},
	Acid = {
		stage = 1, wanted = 8, items = { 14052, 14052, 14052, 14052, 14052, 14052, 14052, 14052, 14253 }, -- dissolvers, drum
		achievements = { { "Gatherer", 10 }, { "Supplier", 50 }, { "Chitin Bane", 100 } },
	},
	Disable = {
		stage = 1, wanted = 7, items = { 14051 }, -- gooey substance
		achievements = { { "Planter", 10 }, { "Pimple", 50 }, { "Suppressor", 100 } },
	},
	Kill = {
		stage = 2, wanted = 9, items = {},
		achievements = { { "Guard Killer", 10 }, { "Hive Infiltrator", 50 }, { "Exterminator", 100 } },
	},
	Break = {
		stage = 2, wanted = 5, items = { 14054 }, -- reagent flask
		achievements = { { "Headache", 10 }, { "Confusion", 50 }, { "Manic", 100 } },
	},
}
hive.names = { "Blind", "Digestion", "Acid", "Disable", "Kill", "Break" }

local worth = { { war = 1, experience = 1000 }, { war = 2, experience = 1500 } } -- by the stage of the mission

local function state(name) return QUEST .. name end
local function count(name) return QUEST .. name .. "Count" end
local function times(name) return QUEST .. name .. "Times" end

function hive.is_on(player, name)
	return player:quest(state(name)) == ON
end

function hive.is_done(player, name)
	return player:quest(state(name)) == DONE
end

function hive.may_take(player, name)
	return hive.stage() >= hive.missions[name].stage and not hive.is_on(player, name) and not hive.is_done(player, name)
end

function hive.take(player, name)
	if not player:has_begun(WAR) then
		player:set_quest(WAR, 0)
		player:set_quest(FAVOUR, 0)
	end
	player:set_quest(state(name), ON)
	player:set_quest(count(name), player:quest(count(name)))
	for _, item in ipairs(hive.missions[name].items) do
		player:hand(item)
	end
end

-- One more of what the mission asks for.
function hive.advance(player, name)
	if not hive.is_on(player, name) then
		return false
	end
	local mission, now = hive.missions[name], player:quest(count(name)) + 1
	player:set_quest(count(name), now)
	-- ASSUMED(15.40): the words.
	if now >= mission.wanted then
		player:set_quest(state(name), DONE)
		player:message("You have done enough. Return to Orockle.")
	else
		player:message(("%d of %d done."):format(now, mission.wanted))
	end
	return true
end

-- What was done so far stays for the next time.
function hive.quit(player)
	if player:wait_left(QUIT) > 0 then
		return false
	end
	for _, name in ipairs(hive.names) do
		if hive.is_on(player, name) then
			player:set_quest(state(name), IDLE)
		end
	end
	player:start_wait(QUIT, hive.QUIT_REST)
	return true
end

function hive.has_mission(player)
	for _, name in ipairs(hive.names) do
		if hive.is_on(player, name) then
			return true
		end
	end
	return false
end

------------------------------------------------------------------ what it earns

-- Every antenna counts once for the same mission.
function hive.blind(player, at)
	if not hive.is_on(player, "Blind") then
		return false
	end
	local blinded, key = player:data(ANTENNAE) or {}, ("%d,%d,%d"):format(at.x, at.y, at.z)
	if blinded[key] then
		return false
	end
	blinded[key] = true
	player:set_data(ANTENNAE, blinded)
	return hive.advance(player, "Blind")
end

local outfits = { { 300, 0 }, { 500, 1 }, { 1000, 2 } }

local function honour(player)
	local war = player:quest(WAR)
	if war >= 300 then
		player:achieve("Hive Fighter")
	end
	if war >= 500 then
		player:achieve("Hive War Veteran")
	end
	for _, row in ipairs(outfits) do
		if war >= row[1] and not player:has_outfit("Insectoid", row[2]) then
			player:give_outfit("Insectoid", row[2])
		end
	end
end

local actions = world_changes.counter("hive.actions")
hive.actions = actions.get

-- Tells how many missions were reported.
function hive.report(player)
	local reported = 0
	for _, name in ipairs(hive.names) do
		if hive.is_done(player, name) then
			local mission = hive.missions[name]
			local given = worth[mission.stage]
			reported = reported + 1
			local done = player:quest(times(name)) + 1
			player:set_quest(state(name), IDLE)
			player:set_quest(count(name), 0)
			player:set_quest(times(name), done)
			if name == "Blind" then
				player:set_data(ANTENNAE, nil)
			end
			player:set_quest(WAR, player:quest(WAR) + given.war)
			player:set_quest(FAVOUR, player:quest(FAVOUR) + given.war)
			player:gain_experience(given.experience)
			for _, row in ipairs(mission.achievements) do
				if done >= row[2] then
					player:achieve(row[1])
				end
			end
			actions.add()
		end
	end
	if reported > 0 then
		honour(player)
	end
	return reported
end

function hive.favour(player)
	return player:quest(FAVOUR)
end

function hive.buy_pheromone(player)
	if hive.favour(player) < hive.PHEROMONE_COST then
		return false
	end
	player:set_quest(FAVOUR, hive.favour(player) - hive.PHEROMONE_COST)
	player:start_wait(PHEROMONE, hive.PHEROMONE_LASTS)
	return true
end

function hive.smells_of_it(player)
	return player:wait_left(PHEROMONE) > 0
end

-------------------------------------------------------------------- the stages

local stage = world_changes.counter("hive.stage")
local days = world_changes.counter("hive.days")

function hive.stage()
	return stage.get() + 1
end

-- Seen as each day ends.
function hive.end_day()
	local enough = actions.get() >= hive.ACTIONS
	actions.set(0)
	if hive.stage() < 3 then
		if enough then
			stage.add()
			days.set(0)
		end
	elseif days.add() >= hive.OPEN_DAYS then
		stage.set(enough and 1 or 0)
		days.set(0)
	end
end

return hive
