-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- In Service of Yalahar: where a player is in it, the two sides that pull at
-- them and the guards between the quarters.
--
-- The whole quest is one number, `Questline`, from 3 as Palimuth takes a helper
-- to 55 with the addon. The numbers of the missions are only for the quest log.
local yalahar = include("quests/storyline").new("U8_4.InServiceOfYalahar.")

-- What `SideDecision` tells: with Palimuth, or with Azerus and his Yalahari.
yalahar.PALIMUTH, yalahar.AZERUS = 1, 2

local SIDES = { [yalahar.PALIMUTH] = "GoodSide", [yalahar.AZERUS] = "BadSide" }

-- A mission that ended as one of the sides wanted.
function yalahar.helped(player, side)
	local name = SIDES[side]
	yalahar.set(player, { [name] = yalahar.get(player, name) + 1 })
end

-- The ninth mission. Who always worked for one side and then joins the other
-- gets no achievement at all.
function yalahar.choose(player, side)
	yalahar.set(player, { Questline = 50, SideDecision = side, Mission09 = 2, Mission10 = 1 })
	local with_palimuth = yalahar.get(player, SIDES[yalahar.PALIMUTH]) > 0
	local with_azerus = yalahar.get(player, SIDES[yalahar.AZERUS]) > 0
	if with_palimuth and with_azerus then
		player:achieve("Turncoat")
	elseif side == yalahar.PALIMUTH and not with_azerus then
		player:achieve("Follower of Palimuth")
	elseif side == yalahar.AZERUS and not with_palimuth then
		player:achieve("Follower of Azerus")
	end
end

-- Answers may also have `helps`, the side that a mission helped.
local step, moves = yalahar.step, yalahar.moves

local function with_side(given)
	local told, helps, run = {}, given.helps, given.run
	for option, value in pairs(given) do
		told[option] = value
	end
	told.helps = nil
	if helps then
		told.run = function(player)
			yalahar.helped(player, helps)
			if run then
				run(player)
			end
		end
	end
	return told
end

function yalahar.step(given)
	return step(with_side(given))
end

function yalahar.moves(given)
	return moves(with_side(given))
end

-- The four spots of the first mission, crossed on the map of the player.
local CROSS = 4
local SEWERS = { { 32823, 31161 }, { 32795, 31152 }, { 32842, 31250 }, { 32796, 31192 } }

function yalahar.mark_the_sewers(player)
	for number, spot in ipairs(SEWERS) do
		player:mark_map(world.position(spot[1], spot[2], 8), CROSS, "Sewer Problem " .. number)
	end
end

-- What Palimuth and the Yalahari give after the last fight.
function yalahar.dress(player)
	player:give_outfit("Yalaharian", 0)
	world.effect(player:position(), "blue magic")
end

-- Palimuth wants a vampiric crest for the addon of the side that was chosen.
local CREST = 9041
local addons = { [yalahar.PALIMUTH] = "Yalahari of Wisdom", [yalahar.AZERUS] = "Yalahari of Power" }

function yalahar.give_addon(player)
	local side = yalahar.get(player, "SideDecision")
	if yalahar.at(player) ~= 54 or not addons[side] or not player:take(CREST, 1) then
		return
	end
	yalahar.set(player, { Questline = 55 })
	player:give_outfit("Yalaharian", side)
	player:achieve(addons[side])
	world.effect(player:position(), "blue magic")
end

------------------------------------------------------------------- the guards

-- Second mission: each of the seven guards reports once, in any order.
local FIRST_REPORT, ALL_REPORTS = 7, 14
local REPORTS = "yalahar.reports"

local function has_reported(player, name)
	return (player:data(REPORTS) or {})[name] == true
end

function yalahar.report(name, text)
	return {
		"report",
		text = text,
		when = function(player)
			player = player:own()
			local at = yalahar.at(player)
			return at >= FIRST_REPORT and at < ALL_REPORTS and not has_reported(player, name)
		end,
		action = function(player)
			player = player:own()
			local reports = player:data(REPORTS) or {}
			reports[name] = true
			player:set_data(REPORTS, reports)
			yalahar.set(player, { Questline = yalahar.at(player) + 1, Mission02 = yalahar.get(player, "Mission02") + 1 })
		end,
	}
end

-- The answers of a guard at a gate: the report, and the way to the two quarters
-- beside it, each a { word, name, position }.
function yalahar.guard(name, report, one, other)
	local ways = {}
	for index, quarter in ipairs({ one, other }) do
		ways[index] = { quarter[1], travel = quarter[3], reset = true }
	end
	return {
		yalahar.report(name, report),
		{
			"pass",
			text = ("You can {pass} either to the {%s Quarter} or {%s Quarter}. Which one will it be?"):format(one[2], other[2]),
			answers = ways,
		},
	}
end

return yalahar
