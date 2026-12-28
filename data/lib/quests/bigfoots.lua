-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Bigfoot's Burden: the people who fight for the gnomes. What the NPCs, the
-- tasks and the warzones have to agree on: how far a recruit is, how high in
-- rank, and the tasks that are done once a day.
local bigfoots = include("quests/storyline").new("U9_60.BigfootsBurden.", "QuestLine")

bigfoots.MEMBER = 25 -- how far who passed every test is
bigfoots.MINOR_TOKEN, bigfoots.MAJOR_TOKEN = 16128, 16129
bigfoots.PACKAGE = 15698

local TASK_WAITS = 20 * 3600 -- counted from the report

---------------------------------------------------------------------- the ranks

-- What each one takes, where the story goes and what the gnomes call it.
local RANKS = {
	{ 30, 26, "Gnome Little Helper" },
	{ 120, 27, "Gnome Friend" },
	{ 480, 28, "Gnomelike" },
	{ 1440, 30, "Honorary Gnome" },
}

function bigfoots.is_member(player)
	return bigfoots.get(player, "QuestLineComplete") >= 2
end

function bigfoots.renown(player)
	return bigfoots.get(player, "Rank")
end

-- The rank, from none to four.
function bigfoots.rank(player)
	local renown, rank = bigfoots.renown(player), 0
	for number, row in ipairs(RANKS) do
		rank = renown >= row[1] and number or rank
	end
	return rank
end

function bigfoots.gain(player, renown)
	bigfoots.set(player, { Rank = bigfoots.renown(player) + renown })
	local rose = false
	for number = 1, bigfoots.rank(player) do
		local _, step, title = unpack(RANKS[number])
		if bigfoots.at(player) < step then
			bigfoots.set(player, { QuestLine = step })
			player:achieve(title)
			rose = true
		end
	end
	if rose then
		world.effect(player:position(), "blue magic")
	end
end

---------------------------------------------------------------------- the tasks

-- rank         the least one that gets it
-- on, count, waits  names of the values: whether it is being done, how much of
--              it is, and when it can be done again
-- goal         how much is asked for
-- tool         what is handed over with it and taken back
-- brings       what has to be there in the end, in place of the tool
-- renown, tokens, feat  what it is worth
bigfoots.tasks = {
	keeper = {
		rank = 0, on = "MissionCrystalKeeper", count = "RepairedCrystalCount", waits = "CrystalKeeperTimout",
		goal = 5, tool = 15703, renown = 5, tokens = 1, feat = "Crystal Keeper",
	},
	spark = {
		rank = 0, on = "MissionRaidersOfTheLostSpark", count = "ExtractedCount", waits = "RaidersOfTheLostSparkTimeout",
		goal = 7, tool = 15696, renown = 5, tokens = 1, feat = "Call Me Sparky",
	},
	extermination = {
		rank = 1, on = "MissionExterminators", count = "ExterminatedCount", waits = "ExterminatorsTimeout",
		goal = 10, renown = 5, tokens = 1, feat = "One Foot Vs. Many",
	},
	digging = {
		rank = 1, on = "MissionMushroomDigger", count = "MushroomCount", waits = "MushroomDiggerTimeout",
		goal = 3, tool = 15828, renown = 5, tokens = 1, feat = "The Picky Pig",
	},
	matchmaker = {
		rank = 2, on = "MissionMatchmaker", count = "MatchmakerStatus", waits = "MatchmakerTimeout",
		goal = 1, tool = 15802, renown = 10, tokens = 2, feat = "Crystals in Love",
	},
	repair = {
		rank = 2, on = "MissionTinkersBell", count = "GolemCount", waits = "TinkerBellTimeout",
		goal = 4, tool = 15832, renown = 5, tokens = 2, feat = "Substitute Tinker",
	},
	spore = {
		rank = 3, on = "MissionSporeGathering", count = "SporeCount", waits = "SporeGatheringTimeout",
		goal = 4, tool = 15817, brings = 15821, renown = 10, tokens = 2, feat = "Spore Hunter",
	},
	grindstone = {
		rank = 3, on = "MissionGrindstoneHunt", count = "GrindstoneStatus", waits = "GrindstoneTimeout",
		goal = 1, brings = 15826, renown = 10, tokens = 2, feat = "Grinding Again",
	},
}

-- How much of a task was done, or nothing for who is not at it.
function bigfoots.progress(player, name)
	local task = bigfoots.tasks[name]
	if bigfoots.get(player, task.on) == 1 then
		return bigfoots.get(player, task.count)
	end
end

function bigfoots.set_progress(player, name, amount)
	bigfoots.set(player, { [bigfoots.tasks[name].count] = amount })
end

-- One more. Tells how much it is by then, or nothing if no more was needed.
function bigfoots.advance(player, name)
	local done = bigfoots.progress(player, name)
	if done and done < bigfoots.tasks[name].goal then
		bigfoots.set_progress(player, name, done + 1)
		return done + 1
	end
end

local function is_done(player, name)
	local task, done = bigfoots.tasks[name], bigfoots.progress(player, name)
	return done ~= nil and done >= task.goal and (not task.brings or player:carries(task.brings) > 0)
end

local function begin(player, name)
	local task = bigfoots.tasks[name]
	bigfoots.set(player, { [task.on] = 1, [task.count] = 0 })
	if task.tool then
		player:hand(task.tool, 1)
	end
end

local function finish(player, name)
	local task = bigfoots.tasks[name]
	local back = task.brings or task.tool
	if back and player:carries(back) > 0 then
		player:take(back, 1)
	end
	bigfoots.set(player, { [task.on] = 0, [task.waits] = time() + TASK_WAITS })
	player:forget_quest(bigfoots.QUEST .. task.count)
	player:hand(bigfoots.MINOR_TOKEN, task.tokens)
	player:hand(bigfoots.PACKAGE, 1)
	player:achieve(task.feat)
	bigfoots.gain(player, task.renown)
end

-- What an NPC says of its tasks. `given` has, for each of them, what is said as
-- it is taken, and
--
-- order     the names, as they are to be heard
-- missions  missions(rank), what there is for that rank, or nothing
-- reports   reports(rank), what may be reported
-- thanks    said for a task that was done
-- unfinished  by name, what is said in place of the common "not done yet"
function bigfoots.duties(given)
	local unfinished = given.unfinished or {}

	local function of(name, reporting)
		local task = bigfoots.tasks[name]
		local function row(when, text, run)
			return {
				name,
				text = text,
				reset = true,
				when = function(player)
					return when(player:own()) and true or false
				end,
				action = run and function(player)
					run(player:own(), name)
				end or nil,
			}
		end
		local not_yet = reporting and (unfinished[name] or "You are not done yet.")
			or "You already have accepted this mission. Don't forget to {report} to me when you are done."
		return {
			row(function(player)
				return not bigfoots.is_member(player) or bigfoots.rank(player) < task.rank
			end, "Sorry, you do not have the required rank to undertake this mission."),
			row(function(player) return is_done(player, name) end, given.thanks, finish),
			row(function(player) return bigfoots.progress(player, name) end, not_yet),
			row(function(player)
				return bigfoots.get(player, task.waits) > time()
			end, "Sorry, you will have to wait before you can undertake this mission again."),
			row(function() return true end, given[name], begin),
		}
	end

	local function all(reporting)
		local rows = {}
		for _, name in ipairs(given.order) do
			for _, row in ipairs(of(name, reporting)) do
				rows[#rows + 1] = row
			end
		end
		return rows
	end

	local function told(texts)
		return function(player)
			player = player:own()
			return bigfoots.is_member(player) and texts(bigfoots.rank(player)) ~= nil
		end, function(player)
			return texts(bigfoots.rank(player:own()))
		end
	end

	local rows = all(false)
	local may_ask, missions = told(given.missions)
	local may_report, reports = told(given.reports)
	table.insert(rows, 1, { "mission", when = may_ask, text = missions, reset = true })
	table.insert(rows, 2, { "report", when = may_report, text = reports, answers = all(true) })
	return rows
end

return bigfoots
