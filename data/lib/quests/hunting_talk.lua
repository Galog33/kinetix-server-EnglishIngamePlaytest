-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What the NPCs of Killing in the Name of... answer about a hunting task: it
-- goes on, it is done, someone was in the lair, or it could begin.
--
--     npcHandler:answers(talk.about(hunting.others.green_djinns, {
--         asks = "Will you hunt them?", agrees = "Good hunting!",
--         busy = "There are more of them.",
--         done = "Well done. There is one more.", to = 1,
--         back = "So you were there.",
--     }))
--
-- word, also  what players ask with; "task" if it does not say
-- may         may(player), for one more rule; it goes for all of it
-- asks        the question, and `agrees` and `declines` what comes after it
-- from        the states where it may begin, such as { talk.NEVER, 3 }; only who
--             never did it, if it does not say
-- state       where it goes then; 0 if it does not say
-- needs       how many to kill, if not those of the task
-- busy, done  what is said while it goes on and as enough were killed
-- to          the state after that, or to(player)
-- back        what is said to who was in the lair, state 2, which gets to
--             `back_to`, 3 if it does not say
-- pays        "done" or "back": when the reward is given
-- ran         ran(player), after it was done
local hunting = include("quests/hunting_tasks")

local talk = { NEVER = -1 }

local WAS_THERE, TOLD = 2, 3

local known = {
	word = 1, also = 1, may = 1, asks = 1, agrees = 1, declines = 1, from = 1, state = 1, needs = 1, busy = 1, done = 1,
	to = 1, back = 1, back_to = 1, pays = 1, ran = 1,
}

-- The answer to who agrees to hunt.
function talk.begins(task, agrees, state, ran)
	return {
		reset = true, text = agrees,
		action = function(player)
			player = player:own()
			hunting.start(player, task, state)
			if ran then
				ran(player)
			end
		end,
	}
end

function talk.about(task, given)
	for option in pairs(given) do
		if not known[option] then
			error(("a hunt has no option '%s'"):format(tostring(option)), 2)
		end
	end
	local state = given.state or 0

	local function row(text, rule, run)
		return {
			given.word or "task", also = given.also, text = text, reset = true,
			when = function(player)
				player = player:own()
				return rule(player) and (not given.may or given.may(player)) and true or false
			end,
			action = run and function(player)
				run(player:own())
			end or nil,
		}
	end
	local function goes_on(player)
		return hunting.is_on(player, task) and hunting.get(player, task.quest) == state
	end
	local function pay(player, moment)
		if given.pays == moment then
			hunting.reward(player, task)
		end
	end

	local rows = {
		row(given.done, function(player)
			return goes_on(player) and hunting.is_done(player, task, given.needs)
		end, function(player)
			hunting.set(player, task.quest, type(given.to) == "function" and given.to(player) or given.to)
			pay(player, "done")
			if given.ran then
				given.ran(player)
			end
		end),
		row(given.busy, goes_on),
	}
	if given.back then
		rows[#rows + 1] = row(given.back, function(player)
			return hunting.get(player, task.quest) == WAS_THERE
		end, function(player)
			hunting.set(player, task.quest, given.back_to or TOLD)
			pay(player, "back")
		end)
	end
	if given.asks then
		local ask = row(given.asks, function(player)
			local at = hunting.has_begun(player, task.quest) and hunting.get(player, task.quest) or talk.NEVER
			for _, from in ipairs(given.from or { talk.NEVER }) do
				if at == from then
					return hunting.fits(player, task)
				end
			end
			return false
		end)
		ask.reset = nil
		ask.yes = talk.begins(task, given.agrees, given.state)
		ask.no = given.declines or "Then not."
		rows[#rows + 1] = ask
	end
	return rows
end

return talk
