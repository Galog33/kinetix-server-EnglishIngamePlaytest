-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Rookie Guard: how far a player is in each of its missions, the tiles
-- that show new players the way, and the chests.
local findings = include("quests/findings")
local QUEST = "U9_1.TheRookieGuard."

local guard = { QUEST = QUEST }

function guard.get(player, name)
	return player:quest(QUEST .. name)
end

function guard.set(player, name, value)
	player:set_quest(QUEST .. name, value)
end

-- By the number of the mission.
function guard.at(player, mission)
	return guard.get(player, ("Mission%02d"):format(mission))
end

function guard.advance(player, mission, to)
	guard.set(player, ("Mission%02d"):format(mission), to)
end

-- Several things kept in one value, each a bit of it: 1, 2, 4, 8...
function guard.has(player, name, flag)
	return bit.band(guard.get(player, name), flag) ~= 0
end

function guard.add(player, name, flag)
	guard.set(player, name, bit.bor(guard.get(player, name), flag))
end

---------------------------------------------------------------------- the way

local PAUSE = 4 -- seconds until another tile speaks
local ARROW = 56

local spoke = {} -- when, by the number of the player
on.logout(function(player)
	spoke[player:number()] = nil
end)

-- Tells something, and may point at a place, that only this player sees.
-- Whoever runs over many of these tiles hears one of them.
function guard.tell(player, text, arrow)
	local number = player:number()
	if (spoke[number] or 0) > time() then
		return
	end
	spoke[number] = time() + PAUSE
	player:message(text)
	if arrow then
		world.effect(world.position(unpack(arrow)), ARROW, player)
	end
end

local known = {
	mission = 1, from = 1, to = 1, when = 1, text = 1, arrow = 1, advances = 1, moves = 1, sends = 1, back = 1,
}

local function applies(player, row)
	local at = guard.at(player, row.mission)
	return at >= row.from and at <= (row.to or row.from) and (not row.when or row.when(player))
end

-- A tile, by its mark, and what it does for whoever is that far. The first row
-- that serves is taken:
--
-- mission, from, to  the mission and how far it is; without `to`, just there
-- when               when(player), for one more rule
-- text, arrow        what it says and where it points, as { x, y, z }
-- advances           how far the mission is then
-- moves              { x, y } tiles away from there
-- sends              to another place, as { x, y, z }
-- back               back(from, at) tells whether to send them back
function guard.guide(mark, rows)
	for _, row in ipairs(rows) do
		for option in pairs(row) do
			assert(known[option], option)
		end
	end
	mark.run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		end
		for _, row in ipairs(rows) do
			if applies(player, row) then
				guard.tell(player, row.text, row.arrow)
				if row.advances then
					guard.advance(player, row.mission, row.advances)
				end
				if row.moves then
					player:teleport(step.position:offset(row.moves[1], row.moves[2]))
				elseif row.sends then
					player:teleport(world.position(unpack(row.sends)))
				elseif row.back and row.back(step.from, step.position) then
					player:teleport(step.from)
				end
				return
			end
		end
	end
	on.step_in(mark)
end

-------------------------------------------------------------------- the chests

local function described(kind_of, count)
	if count > 1 then
		return ("%d %s"):format(count, kind(kind_of, "plural"))
	end
	return ("%s %s"):format(kind(kind_of, "article"), kind(kind_of, "name"))
end

-- A chest that each player opens once: { unique_id, kind, count, mission, from,
-- to }, where the `value` that remembers it may be shared, each with its `flag`.
function guard.chest(given)
	local kind_of, count = given.kind, given.count or 1
	findings.add({
		unique_id = given.unique_id,
		may = function(player)
			local at = guard.at(player, given.mission)
			return at >= given.from and at <= (given.to or 99) and not guard.has(player, given.value, given.flag or 1)
		end,
		gives = { { kind_of, count } },
		found = ("You have found %s."):format(described(kind_of, count)),
		empty = "It is empty.",
		taken = function(player)
			guard.add(player, given.value, given.flag or 1)
			if given.taken then
				given.taken(player)
			end
		end,
	})
end

return guard
