-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- A Piece of Cake, as the wiki tells. First cake golems raid five cities every
-- hour: their sugar goes to the bakers, and many have to be lured alive into the
-- machines. With enough of both a bridge to Cake Keep Isle is built, south of
-- Cormaya. There a cake of four layers waits: every half hour a layer that was
-- eaten makes way for the next one, or it grows back. When all is eaten Brutus
-- The Baker comes at the next server save, with a mission, and for a week
-- everyone recovers a quarter faster and premium players learn more.
-- ASSUMED(15.40): how many golems come, the texts of the messages but for that
-- of an eaten layer, and that the isle stays while the reward lasts.
local cake, gathering, cities = include("events/piece_of_cake"), include("events/gathering"), include("events/cities")
local rules = system("events/parties").a_piece_of_cake
local quest, at = cake.quest, world.position
local MINUTE, HOUR = 60, 60 * 60

local GOLEM, BOOK = "Cake Golem", 2821
local BRUTUS_AT = at(33304, 32063, 7)
local CHECK_EVERY, ROUND, LOOK_EVERY = 10 * MINUTE, 30 * MINUTE, 20

local function book(place, text)
	local it = world.create(BOOK, 1, place)
	if it then
		it:set_attribute("text", text)
	end
end

------------------------------------------------------- the golems of the cities

-- The machine of Liberty Bay is not on the map: a copy of that of Edron.
local EDRON, EDRON_END, LIBERTY_BAY = at(33247, 31801, 7), at(33252, 31804, 7), at(32373, 32799, 7)

local function build_machine()
	for _, place in ipairs(world.between(EDRON, EDRON_END)) do
		local model = world.tile(place)
		local types = model and model:types() or {}
		local target = world.tile(at(LIBERTY_BAY.x + place.x - EDRON.x, LIBERTY_BAY.y + place.y - EDRON.y, EDRON.z))
		local there = target and target:types() or {}
		if there[1] and types[1] then
			for index = #there, 2, -1 do
				target:item(there[index]):remove()
			end
			target:item(there[1]):become(types[1])
			for index = 2, #types do
				world.create(types[index], 1, target.position)
			end
		end
	end
end

local golems = {} -- by the name of the city

local function raid()
	for _, city in ipairs(cake.cities) do
		local streets, left = cities.streets(cities.named(city.name)), gathering.left(golems[city.name] or {})
		for _ = #left + 1, #streets > 0 and rules.golems_in_a_city or 0 do
			left[#left + 1] = world.monster(GOLEM, streets[math.random(#streets)])
		end
		golems[city.name] = left
	end
	gathering.announce("Cake golems are raiding Thais, Carlin, Edron, Darashia and Liberty Bay!")
end

for _, city in ipairs(cake.cities) do
	on.step_in({
		position = world.between(city.grille, at(city.grille.x + 2, city.grille.y + 1, city.grille.z)),
		run = function(step)
			local creature = step.creature
			if creature:is_player() then
				if cake.feed(creature, city) then
					world.effect(step.position, "cream")
					creature:message(("The machine extracts the cake mass from you. You have fed %d of %d machines. %s"):format(
						cake.machines_fed(creature), #cake.cities,
						cake.has_fed_all(creature) and "Return to Brutus The Baker for your reward." or "Go back to Cake Keep Isle for more."
					))
				end
			elseif creature:name() == GOLEM and quest.is_on and not cake.has_bridge() then
				quest:set("golems", quest:get("golems") + 1)
				after(1, function()
					if creature:exists() then
						world.effect(creature:position(), "cream")
						creature:vanish()
					end
				end)
			end
		end,
	})
end

----------------------------------------------------------- Cake Keep Isle

local PIECE = 12085 -- the only one that can be eaten: the others are the edges
local UPPER = { [12147] = true, [12148] = true, [12152] = true, [12153] = true, [12154] = true, [12155] = true }
local BASE = { 12090, 12091, 12092, 12093, 12094, 12095 }
local PLANK, SHORE = 12112, { [4633] = true, [4635] = true }
local BRIDGE, BRIDGE_END = at(33302, 32053, 7), at(33304, 32058, 7)
local CAKE, CAKE_END, SAFETY = at(33283, 32067, 7), at(33334, 32108, 7), at(33302, 32060, 7)
local TOP_FLOOR, FLOORS = 4, 3 -- above the ground
local BITE = 4 * MINUTE -- of food

local isle = world.region({ areas = { { CAKE.x - 1, CAKE.y - 1, CAKE_END.x + 1, CAKE_END.y + 1, CAKE.z } } })
local pieces -- the places of those of a layer

local function each_floor_item(from, to, floor, run)
	for _, place in ipairs(world.between(at(from.x, from.y, floor), at(to.x, to.y, floor))) do
		local tile = world.tile(place)
		for _, type in ipairs(tile and tile:types() or {}) do
			run(tile, type)
		end
	end
end

local function build_bridge()
	for _, place in ipairs(world.between(BRIDGE, BRIDGE_END)) do
		local tile = world.tile(place)
		local water = tile and tile:item(tile:types()[1])
		if water then
			water:become(PLANK)
		end
	end
	-- The borders of the water at both ends would be in the way.
	for _, y in ipairs({ BRIDGE.y - 1, BRIDGE_END.y + 1 }) do
		each_floor_item(at(BRIDGE.x, y, 7), at(BRIDGE_END.x, y, 7), BRIDGE.z, function(tile, type)
			if SHORE[type] then
				tile:item(type):remove()
			end
		end)
	end
end

local function pieces_left()
	local left = 0
	for _, place in ipairs(pieces) do
		left = left + (world.tile(place):item(PIECE) and 1 or 0)
	end
	return left
end

local function set_layer(grows)
	for _, place in ipairs(pieces) do
		local piece = world.tile(place):item(PIECE)
		if grows and not piece then
			world.create(PIECE, 1, place)
		elseif not grows and piece then
			piece:remove()
		end
	end
end

-- Each eaten layer takes away the highest of the floors above the ground.
local function lower_tower()
	for floor = TOP_FLOOR, TOP_FLOOR - 1 + math.min(quest:progress(), FLOORS) do
		each_floor_item(CAKE, CAKE_END, floor, function(tile, type)
			if UPPER[type] then
				tile:item(type):remove()
			end
		end)
	end
end

local function open_isle()
	build_bridge()
	pieces = {}
	each_floor_item(CAKE, CAKE_END, CAKE.z, function(tile, type)
		if type == PIECE then
			pieces[#pieces + 1] = tile.position
		end
	end)
	lower_tower()
	if quest:is_done() then
		set_layer(false)
	end
	book(at(33303, 32060, 7), "The cake has several layers. Many hungry players have to eat a complete layer within half an hour, or it grows back. Some edges cannot be eaten and do not count. When the time is over everybody is moved to safety, and when a layer was eaten the upper ones come down. You do not get hungry while you are logged out.")
end

local function end_round()
	if #pieces == 0 then
		return -- a map without the cake
	end
	local is_eaten = pieces_left() <= math.floor(#pieces * (100 - rules.eaten) / 100)
	for _, player in ipairs(isle:players()) do
		player:teleport(SAFETY)
		world.effect(SAFETY, "teleport")
	end
	if not is_eaten then
		set_layer(true)
		return gathering.announce("The layer of the cake-tower was not eaten in time. It has grown back!")
	end
	local is_last = quest:add(1)
	lower_tower()
	set_layer(not is_last)
	gathering.announce(is_last and "The whole cake-tower has been eaten! Brutus The Baker will arrive at Cake Keep Isle after the next server save."
		or "One layer of the cake-tower has been eaten!")
end

on.use({
	type = PIECE,
	run = function(use)
		local player = use.player
		if not quest.is_on or not cake.has_bridge() then
			return false
		elseif not player:feed(BITE) then
			return player:refuse("You are full.")
		end
		local place = use.item:position() or player:position()
		use.item:remove()
		player:say("Yum.")
		world.effect(place, "cream")
	end,
})

on.step_in({
	type = BASE,
	run = function(step)
		local player = step.creature
		if not player:is_player() or not quest.is_on and not quest:has_reward() then
			return
		end
		player:achieve("Cake Conqueror")
		if cake.stick(player) then
			player:message("Some cake mass sticks to you. Bring it to a cake extraction machine.")
		end
	end,
})

------------------------------------------------------- the event and its end

local next_check, next_round, last_raid = 0, 0, nil

local function open(_, is_new)
	if is_new then
		cake.begin()
	end
	if not quest.is_on and not quest:has_reward() then
		return
	end
	build_machine()
	for _, city in ipairs(cake.cities) do
		gathering.visitor(city.baker, city.stands)
		book(city.book, "In the first stage cake golems attack the cities. Slay them and give the sweet and sugary substance to a baker next to a machine. But many of them also have to be lured alive into the machines, where they vanish. It is easier to kill them, so begin with the luring. When there is enough of both, a bridge is built south of Cormaya.")
	end
	if cake.has_bridge() then
		open_isle()
	end
	if quest:has_reward() then
		gathering.visitor("Brutus The Baker", BRUTUS_AT)
	end
	next_check, next_round = time() + CHECK_EVERY, time() + ROUND
end
quest:on_open(open)
quest:on_end(open)

local function check()
	next_check = time() + CHECK_EVERY
	if quest:get("mass") < rules.mass or quest:get("golems") < rules.golems then
		return
	end
	quest:set("bridge", 1)
	for _, some in pairs(golems) do
		gathering.disperse(some)
	end
	golems = {}
	open_isle()
	next_round = time() + ROUND
	gathering.announce("The bridge to Cake Keep Isle, south of Cormaya, has been built! Come hungry and eat the cake!")
end

on.every(LOOK_EVERY, function()
	local now = time()
	if not quest.is_on then
		return
	elseif cake.has_bridge() then
		if not quest:is_done() and now >= next_round then
			next_round = now + ROUND
			end_round()
		end
		return
	end
	-- On every hour, but not at the server save.
	local clock, hour = date("*t", now), math.floor(now / HOUR)
	if clock.hour ~= tonumber(setting("globalServerSaveTime"):match("^%d+")) and clock.min < 5 and last_raid ~= hour then
		last_raid = hour
		raid()
	end
	if now >= next_check then
		check()
	end
end)

-- A quarter more of what food gives: the same, but every fourth time. It is
-- given for as long as the food lasts, and not again before it ends: starting
-- over each time, it would never get to give anything.
local RECOVERY, MOST, FOURTH = { { slot = 8700, health = 1 }, { slot = 8702, mana = 2 } }, 5 * MINUTE, 4
local recovers = {} -- until when, by character

on.every(LOOK_EVERY, function()
	if not quest:has_reward() then
		return
	end
	for _, player in ipairs(world.players()) do
		local left, character = math.min(player:food_left(), MOST), player:character()
		if left > 0 and time() >= (recovers[character] or 0) then
			recovers[character] = time() + left
			local vocation = world.vocation(player:vocation())
			for _, gain in ipairs(RECOVERY) do
				player:regenerate({
					slot = gain.slot, health = gain.health, mana = gain.mana, lasts = left,
					every = FOURTH * (gain.health and vocation.health_every or vocation.mana_every),
				})
			end
		end
	end
end)
