-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Colours of Magic: the three wizards, their followers and the points. The
-- powders are in scripts/events/the_colours_of_magic.lua, and what the three
-- fans say in events/wizard_fans.lua.
local world_quest = include("events/world_quest")
local rules = system("events/parties").the_colours_of_magic

local magic = {}

-- What each powder is: `full` is used on oneself and becomes `rest`, which is
-- used on somebody else.
magic.powders = {
	red = { full = 12226, rest = 12206 },
	yellow = { full = 12227, rest = 12207 },
	blue = { full = 12228, rest = 12208 },
}
magic.wizards = {
	green = { name = "Fern of Nature", mix = { "blue", "yellow" } },
	orange = { name = "Furb of Fun", mix = { "red", "yellow" } },
	violet = { name = "Feiz of Power", mix = { "red", "blue" } },
}
local WIZARDS = { "green", "orange", "violet" }

magic.PRICES = { luck = 5, select = 20, queen = 60 }
magic.EXCHANGED, magic.EXCHANGES = 5, 10 -- powders for a point, and how often in each contest
local MARKED, JOINED = 10, 10 -- points

-- { name, jade, obsidian, how often each came in 786 trials in the wiki }
local QUEEN = { "queen", 18327, 18333, 9, 7 }
local PIECES = {
	QUEEN, { "king", 18328, 18334, 31, 43 }, { "bishop", 18329, 18335, 58, 41 }, { "knight", 18330, 18336, 75, 69 },
	{ "rook", 18331, 18337, 101, 105 }, { "pawn", 18332, 18338, 127, 120 },
}
local JADE, OBSIDIAN, CHESS_BOX = 1, 2, 18339
local COLORS = { "jade", "obsidian" }

magic.quest = world_quest.new("colours_of_magic", { event = "The Colours of Magic", needed = 1, days = rules.days })
local quest = magic.quest

------------------------------------------------------------------ the contest

local function votes(color)
	return quest:get("votes." .. color)
end

function magic.begin()
	for _, color in ipairs(WIZARDS) do
		quest:set("votes." .. color, 0)
	end
end

-- The colours, from the one with the most followers to that with the least.
function magic.ranking()
	local list = { unpack(WIZARDS) }
	table.sort(list, function(one, other)
		if votes(one) ~= votes(other) then
			return votes(one) > votes(other)
		end
		return one < other
	end)
	return list
end

-- The colour of the wizard who rewards the world now, or nothing.
function magic.winner()
	return quest:has_reward() and magic.ranking()[1] or nil
end

-- The colour of the wizard that a player follows, or nothing.
function magic.wizard_of(player)
	return quest:mark(player, "wizard")
end

function magic.points(player)
	return quest:total(player, "points")
end

-- A player uses a powder on itself. True and what to say, or false and why not.
function magic.mark(player, color)
	if quest:mark(player, "color") then
		return false, "You can use the magic powder on yourself only once."
	end
	quest:set_mark(player, "color", color)
	quest:add_total(player, "points", MARKED)
	return true, ("You are now marked with the colour %s. Use the rest of the powder on a player marked with another colour."):format(color)
end

local function mixed(one, other)
	for _, color in ipairs(WIZARDS) do
		local first, second = unpack(magic.wizards[color].mix)
		if first == one and second == other or first == other and second == one then
			return color
		end
	end
end

-- A player uses the rest of a powder on another one, with the same answers.
function magic.paint(player, target, color)
	local theirs = quest:mark(target, "color")
	if target == player then
		return false, "Use the rest of the powder on another player."
	elseif magic.wizard_of(player) then
		return false, ("You already joined %s."):format(magic.wizards[magic.wizard_of(player)].name)
	elseif quest:mark(player, "color") ~= color then
		return false, "You have to use a powder of this colour on yourself first."
	elseif not theirs then
		return false, "This player is not marked with a colour."
	elseif magic.wizard_of(target) then
		return false, "This player already joined a wizard."
	elseif theirs == color then
		return false, "This player is marked with the same colour as you."
	end
	local wizard = mixed(color, theirs)
	quest:set_mark(player, "wizard", wizard)
	quest:set("votes." .. wizard, votes(wizard) + 1)
	quest:add(1)
	quest:add_total(player, "points", JOINED)
	player:achieve("I Did My Part")
	player:count_toward("True Colours", 3)
	return true, ("The colours mix to %s. You have joined %s!"):format(wizard, magic.wizards[wizard].name)
end

------------------------------------------------------------------- the prizes

-- Takes the powders of the colours of its wizard, some for each point. Returns
-- how many points it got.
function magic.exchange(player)
	local wizard = magic.wizards[magic.wizard_of(player)]
	if not wizard then
		return 0
	end
	local first, second = magic.powders[wizard.mix[1]].full, magic.powders[wizard.mix[2]].full
	local done, points = quest:mark(player, "exchanges") or 0, 0
	while done + points < magic.EXCHANGES and player:carries(first) + player:carries(second) >= magic.EXCHANGED do
		local of_first = math.min(magic.EXCHANGED, player:carries(first))
		if of_first > 0 and not player:take(first, of_first)
			or of_first < magic.EXCHANGED and not player:take(second, magic.EXCHANGED - of_first) then
			break
		end
		points = points + 1
	end
	if points > 0 then
		quest:set_mark(player, "exchanges", done + points)
		quest:add_total(player, "points", points)
	end
	return points
end

local function drawn()
	local all = 0
	for _, piece in ipairs(PIECES) do
		all = all + piece[4] + piece[5]
	end
	local draw = math.random(all)
	for _, piece in ipairs(PIECES) do
		for color = JADE, OBSIDIAN do
			draw = draw - piece[3 + color]
			if draw <= 0 then
				return piece, color
			end
		end
	end
end

-- Buys a figurine: "luck" gives any, "select" the piece `choice` in one of the
-- colours, and "queen" a queen of the colour `choice`. Tells what the fan says.
function magic.buy(player, kind, choice)
	local price = magic.PRICES[kind]
	if magic.points(player) < price then
		return "You do not have enough bonus points."
	end
	local piece, color = QUEEN, choice == COLORS[JADE] and JADE or OBSIDIAN
	if kind == "luck" then
		piece, color = drawn()
	elseif kind == "select" then
		color = math.random(JADE, OBSIDIAN)
		for _, other in ipairs(PIECES) do
			piece = other[1] == choice and other or piece
		end
	end
	if not player:give(piece[1 + color]) then
		return "You cannot carry the figurine."
	end
	quest:add_total(player, "points", -price)
	return ("Here is your figurine: the %s %s!"):format(COLORS[color], piece[1])
end

-- One box for each player.
function magic.give_box(player)
	if quest:total(player, "box") > 0 or not player:give(CHESS_BOX) then
		return false
	end
	quest:set_total(player, "box", 1)
	return true
end

return magic
