-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Elite Fanatics of Make Believe, between Maior Domus and Phosphorus. From
-- the wikis: the lever brings six of them, which heal each other a lot. At
-- about 40% of the health they turn to stone, and players push them. With one
-- on each ornamented floor, an orange teleport in the north leads to the lever
-- of Phosphorus.
-- ASSUMED(15.40): no source gives the numbers marked here, nor whether stones
-- can die: they do not.
local fights, bosses = include("fights"), include("bosses")
local make_believe = include("quests/make_believe")

local MIDDLE = world.position(34328, 32452, 4)
local LEVER = MIDDLE:offset(0, 7)
local FLOORS = {}
for _, y in ipairs({ -2, 2 }) do
	for _, x in ipairs({ -6, 0, 6 }) do
		FLOORS[#FLOORS + 1] = MIDDLE:offset(x, y)
	end
end

local AMOUNT = 6
local STONE_AT = 40 -- percent of the health
local HEAL = { every = 2, reach = 4, from = 500, to = 900 } -- ASSUMED(15.40)
local WAY = { kind = 37000, at = MIDDLE:offset(0, -6), to = world.position(34330, 32423, 4) }
local WAY_STAYS = 60 -- seconds, ASSUMED(15.40)
local FIGHTING, OPEN = 1, 2 -- stages

local elites, stones -- by number, of the fight going on

-- Its last points of health stay.
local function never_falls(event)
	local left = event.creature:health() - 1
	if event.damage > left then
		return left / event.damage
	end
end

local function petrify(fanatic)
	local part = fanatic:health() / fanatic:max_health()
	local number = fanatic:number()
	fanatic:become("Petrified Fanatic")
	fanatic:set_health(math.max(1, math.floor(fanatic:max_health() * part)))
	-- It does not walk, but players push it.
	fanatic:set_speed(0)
	fanatic:when("hurt", never_falls)
	elites[number], stones[number] = nil, fanatic
	world.effect(fanatic:position(), "stones")
end

local function heal_others(fight)
	for number, fanatic in pairs(fight.stage == FIGHTING and elites or {}) do
		for other_number, other in pairs(elites) do
			if other_number ~= number and other:health() < other:max_health() and fanatic:position():distance(other:position()) <= HEAL.reach then
				other:heal(math.random(HEAL.from, HEAL.to))
				world.effect(other:position(), "blue magic")
			end
		end
	end
end

local function all_on_floors()
	for _, floor in ipairs(FLOORS) do
		local taken = false
		for _, stone in pairs(stones) do
			taken = taken or stone:position() == floor
		end
		if not taken then
			return false
		end
	end
	return true
end

local function go_on(fight)
	if fight.stage ~= FIGHTING then
		return
	end
	for _, list in ipairs({ elites, stones }) do
		for number, one in pairs(list) do
			if not bosses.lives(one) then
				list[number] = nil
			end
		end
	end
	for _ = make_believe.count(elites) + make_believe.count(stones) + 1, AMOUNT do
		local place = make_believe.place_near(MIDDLE, 8, 4)
		if place then
			fight:spawn({
				"Elite Fanatic",
				at = { place },
				born = function(fanatic)
					elites[fanatic:number()] = fanatic
					fanatic:when("hurt", bosses.marks({ STONE_AT }, petrify))
					world.effect(place, "teleport")
				end,
			})
		end
	end
	if all_on_floors() then
		fight:advance()
	end
end

local function close_way()
	local tile = world.tile(WAY.at)
	local open = tile and tile:item(WAY.kind)
	if open then
		open:remove()
	end
end

local fight = fights.new({
	region = world.region({ areas = { { 34317, 32444, 34339, 32460, 4 } } }),
	warning = 0,
	every = { { 0.5, go_on }, { HEAL.every, heal_others } },
	stages = {
		{
			clears = true,
			waits = true,
			run = function(fight)
				elites, stones = {}, {}
				go_on(fight)
			end,
		},
		{
			lasts = WAY_STAYS,
			run = function()
				world.create(WAY.kind, 1, WAY.at)
				world.effect(WAY.at, "teleport")
			end,
		},
	},
	ended = close_way,
})

on.use({
	position = LEVER,
	run = function(use)
		if fight:is_on() then
			use.player:refuse("The Elite Fanatics are already here.") -- ASSUMED(15.40): the words
		else
			fight:start()
		end
	end,
})

on.step_in({
	position = WAY.at,
	run = function(step)
		if step.creature:is_player() and fight.stage == OPEN then
			step.creature:set_data(make_believe.PASSED, true)
			step.creature:teleport(WAY.to)
			world.effect(WAY.to, "teleport")
		end
	end,
})
