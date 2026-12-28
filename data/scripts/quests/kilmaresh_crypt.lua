-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Kilmaresh: the crypt of the heroes, where ogres live now. Six riddles guard
-- the grave of Dayyan and what lies below it.
-- ASSUMED(15.40): how often each riddle changes, where a wrong answer leads
-- after the first one, which portal takes monks, and who may use the doors.
local places, doorway = include("quests/places"), include("doorway")
local findings, passages = include("quests/findings"), include("quests/passages")
local at = world.position
local QUEST = "U12_20.KilmareshQuest."
-- 1 Saideh has a task, 2 taken, 3 has the key, 4 opened the cage, 5 saw the
-- grave, 6 told her.
local REMAINS = QUEST .. "Fourteen.Remains"
local SOLVED = QUEST .. "Tomb.Labyrinth"

local HALL = at(33822, 31645, 9)
local STEPPE = at(33846, 31638, 7)

-- The riddles only change while someone is there to see it.
local function while_watched(area, every, run)
	local region = world.region({ areas = { area } })
	on.every(every, function()
		if #region:players() > 0 then
			run(region)
		end
	end)
end

----------------------------------------------------------------- the way there

findings.add({
	position = at(33768, 31623, 8),
	quest = REMAINS, from = 2, to = 3,
	gives = { { 31379, 1 } },
	found = "You have found a wooden cage key.",
	empty = "The box is empty.",
})

local CAGE_KEY, SHUT, OPEN, cage = 31379, 5287, 5288, at(33835, 31666, 8)

on.use({
	type = CAGE_KEY,
	run = function(use)
		local player = use.player
		if use.at ~= cage or player:quest(REMAINS) ~= 3 or not use.item:remove(1) then
			return false
		end
		player:set_quest(REMAINS, 4)
		player:message("The key breaks as you turn it, but from now on the cage is open to you.")
		places.change(SHUT, OPEN, cage)
	end,
})

on.use({
	position = cage,
	run = function(use)
		if use.item:type() == OPEN then
			doorway.close(use.item, SHUT)
		elseif use.item:type() ~= SHUT then
			return false
		elseif use.player:quest(REMAINS) >= 4 then
			doorway.open(use.item, OPEN)
		else
			use.player:message("It is locked.")
		end
	end,
})

------------------------------------------------------------- 1: the vocations

-- By column: a bone club, a rod, a crossbow and a wand.
local COLUMNS = { 33829, 33831, 33833, 33835 }
local COLUMN_OF = { 4, 2, 1, 3 } -- of sorcerers, druids, paladins and knights

local function column_of(player)
	local vocation = player:vocation()
	if vocation < 1 then
		return nil
	end
	return vocation <= 8 and COLUMN_OF[(vocation - 1) % 4 + 1] or 1
end

-- Four portals in a row, of which one is right.
local function choice(y, to, wrong, is_right)
	for column, x in ipairs(COLUMNS) do
		passages.open({
			position = at(x, y, 9),
			to = function(player)
				return is_right(column, player) and to or wrong
			end,
		})
	end
end

choice(31642, at(33832, 31635, 9), STEPPE, function(column, player)
	return column_of(player) == column
end)

---------------------------------------------------------------- 2: the basins

local LIT, DARK = 171, 2114
local BASINS = { at(33830, 31628, 9), at(33832, 31628, 9), at(33834, 31628, 9) }
local lit = 0

on.startup(function()
	for _, basin in ipairs(BASINS) do
		world.create(DARK, 1, basin)
	end
end)

while_watched({ 33825, 31628, 33838, 31637, 9 }, 3, function()
	lit = 0
	for _, basin in ipairs(BASINS) do
		local burns = math.random(2) == 1
		places.change(burns and DARK or LIT, burns and LIT or DARK, basin)
		lit = lit + (burns and 1 or 0)
	end
end)

choice(31630, at(33832, 31619, 9), HALL, function(column)
	return lit == column - 1
end)

--------------------------------------------------------------- 3: the mummies

local MUMMY = "Mummy"
local cell = world.region({ areas = { { 33825, 31623, 33838, 31626, 9 } } })
local lairs = { at(33827, 31624, 9), at(33836, 31625, 9) }
-- The two squares of each black stripe.
local STRIPES = { { 33825, 33826 }, { 33829, 33830 }, { 33833, 33834 }, { 33837, 33838 } }

local function mummies()
	local found = {}
	for _, monster in ipairs(cell:monsters()) do
		if monster:name() == MUMMY then
			found[#found + 1] = monster
		end
	end
	return found
end

-- They wander up and down their cell, for they cannot reach anyone.
while_watched({ 33825, 31619, 33838, 31626, 9 }, 1, function()
	local walkers = mummies()
	for index = #walkers + 1, #lairs do
		walkers[index] = world.monster(MUMMY, lairs[index])
	end
	for _, mummy in ipairs(walkers) do
		local place = mummy:position():offset(math.random(-1, 1), math.random(-1, 1))
		local tile = cell:contains(place) and world.tile(place)
		if tile and tile:is_free() then
			mummy:teleport(place)
		end
	end
end)

choice(31620, at(33826, 31613, 9), HALL, function(column)
	for _, mummy in ipairs(mummies()) do
		local x = mummy:position().x
		if x >= STRIPES[column][1] and x <= STRIPES[column][2] then
			return true
		end
	end
	return false
end)

------------------------------------------------------------------ 4: the path

-- The first sign, from the left, tells the column for the first line, and so on.
local SIGNS = { 31317, 31318, 31319, 31320 } -- as the floor of each column
local LINES = { 31612, 31610, 31608, 31606 }
local before_path = at(33832, 31613, 9)
local safe = {}

on.startup(function()
	for line, x in ipairs(COLUMNS) do
		for column, sign in ipairs(SIGNS) do
			if places.find(sign, at(x, 31616, 9)) then
				safe[line] = column
			end
		end
	end
end)

while_watched({ 33825, 31593, 33838, 31617, 9 }, 12, function()
	for line, x in ipairs(COLUMNS) do
		local column = math.random(#SIGNS)
		if safe[line] and places.change(SIGNS[safe[line]], SIGNS[column], at(x, 31616, 9)) then
			safe[line] = column
		end
	end
end)

for line, y in ipairs(LINES) do
	for column, x in ipairs(COLUMNS) do
		on.step_in({
			position = at(x, y, 9),
			run = function(step)
				if step.creature:is_player() and safe[line] ~= column then
					step.creature:teleport(before_path)
					world.effect(before_path, "teleport")
				end
			end,
		})
	end
end

------------------------------------------------------------- the grave of Dayyan

local LEFT, RIGHT = 31668, 31669
local grave, trapped = at(33811, 31598, 9), at(33812, 31598, 9)

on.startup(function()
	world.create(LEFT, 1, grave)
	world.create(RIGHT, 1, trapped)
end)

on.use({
	position = grave,
	run = function(use)
		if use.item:type() ~= LEFT then
			return false
		end
		if use.player:quest(REMAINS) >= 2 and use.player:quest(REMAINS) < 5 then
			use.player:set_quest(REMAINS, 5)
		end
		use.player:message("This is the grave of Dayyan. It seems to be untouched, so his remains still rest in peace.")
	end,
})

on.use({
	position = trapped,
	run = function(use)
		if use.item:type() ~= RIGHT then
			return false
		end
		local half = math.floor(use.player:max_health() / 2)
		use.player:wound({ element = "fire", from = half, to = half, effect = "fire area" })
		use.player:message("As you touch the grave, a trap is sprung.")
	end,
})

----------------------------------------------------------------- 5: the board

local KINDS = { { 31300, 31312 }, { 31298, 31311 }, { 31299, 31313 }, { 31301, 31314 } } -- white, black, stone, wood
local BOARD_PORTALS = { 31617, 31618, 31620, 31621 } -- the portal of each
local OTHERS, WINNER = 14, 22 -- of the 64 squares
local beyond_board = at(33792, 31629, 9)
local squares, most = {}, nil

on.startup(function()
	for _, first in ipairs({ 33787, 33794 }) do
		for _, place in ipairs(world.between(at(first, 31616, 9), at(first + 3, 31623, 9))) do
			squares[#squares + 1] = { place = place }
		end
	end
	for _, square in ipairs(squares) do
		for _, kinds in ipairs(KINDS) do
			for _, type_id in ipairs(kinds) do
				if places.find(type_id, square.place) then
					square.now = type_id
				end
			end
		end
	end
end)

while_watched({ 33785, 31614, 33799, 31626, 9 }, 6, function()
	most = math.random(#KINDS)
	local bag = {}
	for index, kinds in ipairs(KINDS) do
		for _ = 1, index == most and WINNER or OTHERS do
			bag[#bag + 1] = kinds[math.random(#kinds)]
		end
	end
	for _, square in ipairs(squares) do
		local drawn = table.remove(bag, math.random(#bag))
		if square.now and square.now ~= drawn and places.change(square.now, drawn, square.place) then
			square.now = drawn
		end
	end
end)

for index, y in ipairs(BOARD_PORTALS) do
	passages.open({
		position = at(33792, y, 9),
		to = function()
			return most == index and beyond_board or HALL
		end,
	})
end

------------------------------------------------------------- 6: the labyrinth

-- Each passage between two chambers, or to the outside, is used exactly once.
local PASSAGES = {
	{ 33801, 31660 }, { 33805, 31660 }, { 33799, 31662 }, { 33803, 31662 }, { 33815, 31662 }, { 33801, 31664 },
	{ 33813, 31664 }, { 33817, 31664 }, { 33807, 31666 }, { 33811, 31666 }, { 33819, 31666 }, { 33801, 31668 },
	{ 33805, 31668 }, { 33799, 31670 }, { 33803, 31670 }, { 33807, 31670 }, { 33811, 31670 }, { 33819, 31670 },
	{ 33801, 31672 }, { 33805, 31672 }, { 33813, 31672 }, { 33817, 31672 },
}
local walks = {} -- what each player used so far, by number

for index, passage in ipairs(PASSAGES) do
	on.step_in({
		position = at(passage[1], passage[2], 9),
		run = function(step)
			local player = step.creature
			if not player:is_player() or player:quest(SOLVED) >= 1 then
				return
			end
			local walk = walks[player:number()] or { count = 0 }
			walks[player:number()] = walk
			if walk[index] or walk.failed then
				walk.failed = true
				return world.effect(step.position, "red sound")
			end
			walk[index] = true
			walk.count = walk.count + 1
			world.effect(step.position, "green sound")
			if walk.count == #PASSAGES then
				walks[player:number()] = nil
				player:set_quest(SOLVED, 1)
				player:message("You hear a door being unlocked in the distance.")
			end
		end,
	})
end

on.use({
	position = at(33794, 31665, 9),
	run = function(use)
		walks[use.player:number()] = nil
		world.effect(use.item:position(), "poff")
		use.player:message("Everything is as it was before you came. You may start over.")
	end,
})

on.logout(function(player)
	walks[player:number()] = nil
end)

------------------------------------------------------------------- the doors

-- Inside the crypt they open for who solved what comes before.
local CRYPT = 46991
local OUT = at(33817, 31651, 9)
local DOORS = {
	{ at(33824, 31603, 9), 31568 }, { at(33824, 31596, 9), 9567 },
	{ at(33792, 31627, 9), 9558 }, { OUT, 9567 }, { at(33812, 31655, 9), 9558 },
	{ at(33812, 31613, 10), 9558 }, { at(33812, 31639, 10), 9558 },
}

on.startup(function()
	for _, door in ipairs(DOORS) do
		local item = places.find(door[2], door[1])
		if item then
			item:set_attribute("action_id", CRYPT)
		end
	end
end)

local function anyone()
	return true
end

-- Only for the Lich Knights does one have to go further down.
local function goes_below(player)
	return player:quest(SOLVED) >= 1 and player:quest("U12_20.GraveDanger.Questline") >= 1
end

doorway.guard(CRYPT, {
	{ DOORS[1][1], anyone },
	{ DOORS[2][1], anyone },
	{
		DOORS[3][1],
		function(player)
			return player:position().y > DOORS[3][1].y
		end,
	},
	{
		OUT,
		function(player)
			return player:position().x < OUT.x or player:quest(REMAINS) >= 5
		end,
	},
	{
		DOORS[5][1],
		function(player)
			return player:position().y < DOORS[5][1].y or goes_below(player)
		end,
	},
	{ DOORS[6][1], anyone },
	{ DOORS[7][1], anyone },
})
