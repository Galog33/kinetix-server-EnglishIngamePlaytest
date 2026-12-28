-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Percht Queen. She starts frozen, and only four warm fires lured to her
-- thaw her. Cold is the enemy: who stays away from a lit bonfire, or goes north
-- without burning, is thrown out.
--
--   1. A torch from the warm bonfire lights the one below.
--   2. The vortex turns someone into a leaf golem, and a tree grows near them;
--      its branches feed the fire until it blazes and a warm fire comes.
--   3. The blazing fire makes whoever uses it burn, to lead the warm fire to her.
--
-- ASSUMED(15.40): what is marked so in the numbers, and that ice makes her need
-- all the warm fires again.
local places, quests = include("quests/places"), include("tools/quests")
local at = world.position
local MINUTE, HOUR = 60, 3600

local QUEEN, WARM_FIRE, MINION = "The Percht Queen", "Warm Fire", "Percht Minion"
local THRONE, EXIT = at(33758, 31050, 9), at(33790, 31104, 9)
local SNOW = 31058 -- hers is from this row to the north
local WARM_BONFIRE, TORCHES, VORTEX = at(33743, 31061, 8), at(33744, 31061, 8), at(33745, 31059, 8)
local BONFIRE, FIRE_COMES = at(33758, 31074, 9), at(33758, 31073, 9)
local TREE, BRANCHES = at(33769, 31062, 9), at(33768, 31062, 9)

local OUT, SMOLDERING, BLAZING, BURNS_SOUTH = 30252, 30253, 30254, 30251
local TORCH, BRANCH, RUSH_WOOD = 30214, 30226, 30224
local FROZEN, THAWED = 30340, 30341
local LEAF_GOLEM, ON_FIRE = 567, 49 -- ASSUMED(15.40): the look of who burns

local WARM_FOR, COLD_WARNING = 60, 20
local BURNS_FOR, BLAZES_FOR = 60, 120 -- ASSUMED(15.40): the second
local BRANCHES_WANTED, BRANCHES_OF_A_TREE = 20, 5
local TREE_AGAIN = 5 -- ASSUMED(15.40)
local FIRES_WANTED, FIRE_REACHES = 4, 3 -- ASSUMED(15.40): the second
local MINIONS_EVERY, MINIONS_EACH, MOST_MINIONS = 20, 2, 6 -- ASSUMED(15.40)
local MOST_TORCHES = 5

local room
local state -- of the fight going on

local function distance(one, other)
	return one.z == other.z and math.max(math.abs(one.x - other.x), math.abs(one.y - other.y)) or 255
end

local function bonfire()
	for _, kind in ipairs({ OUT, SMOLDERING, BLAZING, BURNS_SOUTH }) do
		local item = places.find(kind, BONFIRE)
		if item then
			return item
		end
	end
end

local function set_bonfire(kind)
	local item = bonfire()
	if item and item:type() ~= kind then
		item:become(kind)
	end
end

local function sweep(place, kind)
	while places.take(kind, place) do
	end
end

-- She is also an item of the map, which would stand there together with her.
local function tidy()
	set_bonfire(OUT)
	sweep(TREE, RUSH_WOOD)
	for _, place in ipairs(room.region:tiles()) do
		sweep(place, BRANCH)
		sweep(place, TORCH)
	end
end

on.startup(function()
	sweep(THRONE, FROZEN)
	tidy()
end)

local function of(player)
	local mine = state.players[player:number()]
	if not mine then
		mine = { warm_until = time() + WARM_FOR, burns_until = 0, is_leaf = false, warned = false }
		state.players[player:number()] = mine
	end
	return mine
end

local function look(player, looks, seconds)
	player:end_disguise()
	if looks then
		player:disguise_as(looks, seconds)
	end
end

local function freeze(player, text)
	world.effect(player:position(), "giant ice")
	player:teleport(EXIT)
	world.effect(EXIT, "teleport")
	player:message(text)
end

local function set_frozen(queen, frozen)
	state.frozen, state.fires = frozen, 0
	queen:set_immune(frozen)
	queen:set_look_item(frozen and FROZEN or THAWED)
	world.effect(THRONE, frozen and "giant ice" or "fire area")
end

local function is_warm(place)
	if distance(place, WARM_BONFIRE) <= 2 then
		return true
	end
	local fire = distance(place, BONFIRE) <= 2 and bonfire()
	return fire and fire:type() ~= OUT
end

local function watch(player, now)
	local mine = of(player)
	if mine.burns_until > 0 and now >= mine.burns_until then
		mine.burns_until = 0
		look(player, mine.is_leaf and LEAF_GOLEM or nil)
	end
	local place, burns = player:position(), mine.burns_until > 0
	if burns or is_warm(place) then
		mine.warm_until, mine.warned = now + WARM_FOR, false
	end
	if place.z == THRONE.z and place.y <= SNOW and not burns then
		freeze(player, "The cold of the Percht Queen has frozen you. Only who burns can get close to her.")
	elseif now >= mine.warm_until then
		freeze(player, "You were too long away from the warm bonfire and froze.")
	elseif not mine.warned and mine.warm_until - now <= COLD_WARNING then
		mine.warned = true
		player:message("You are cold.")
	end
end

local function warm(queen)
	for _, fire in ipairs(room.region:monsters(WARM_FIRE)) do
		local place = fire:position()
		if distance(place, THRONE) <= FIRE_REACHES then
			world.effect(place, "fire area")
			fire:vanish()
			if state.frozen then
				state.fires = state.fires + 1
				world.effect(THRONE, "burning")
				if state.fires >= FIRES_WANTED then
					set_frozen(queen, false)
				end
			end
		end
	end
end

local function grow(players, now)
	if state.tree_has > 0 or now < state.tree_at then
		return
	end
	for _, player in ipairs(players) do
		if of(player).is_leaf and distance(player:position(), TREE) <= 3 and places.put(RUSH_WOOD, TREE) then
			state.tree_has = BRANCHES_OF_A_TREE
			world.effect(TREE, "green rings")
			return
		end
	end
end

local function call_minions(players)
	local most = math.min(#players * MINIONS_EACH, MOST_MINIONS)
	for _ = #room.region:monsters(MINION) + 1, most do
		local place = players[math.random(#players)]:position()
		local minion = place.z == THRONE.z and room:bring(MINION, place)
		if minion then
			world.effect(minion:position(), "teleport")
		end
	end
end

room = world.boss_room({
	boss = QUEEN, at = THRONE,
	lever = at(33790, 31097, 9),
	places = world.between(at(33790, 31098, 9), at(33790, 31102, 9)),
	arrives = {
		at(33744, 31062, 8), at(33743, 31062, 8), at(33744, 31063, 8), at(33743, 31063, 8),
		at(33744, 31060, 8),
	},
	area = { 33742, 31048, 33772, 31076, 8, 9 }, exit = EXIT,
	portal = at(33744, 31065, 8),
	wait = 20 * HOUR, time = 25 * MINUTE,
	began = function(room, fight)
		tidy()
		local queen = fight.boss
		state = { players = {}, branches = 0, blazes_until = 0, tree_has = 0, tree_at = 0 }
		set_frozen(queen, true)
		queen:when("hurt", function(event)
			if not state.frozen and event.element == "ice" then
				set_frozen(queen, true)
				return 0
			end
		end)
		room:every(1, function()
			-- After her death the cold is gone and the loot can be taken.
			if not state or not queen:exists() or queen:health() < 1 then
				return
			end
			local now = time()
			for _, player in ipairs(room.region:players()) do
				watch(player, now)
			end
			warm(queen)
			grow(room.region:players(), now)
			if state.blazes_until > 0 and now >= state.blazes_until then
				state.blazes_until = 0
				set_bonfire(OUT)
			end
		end)
		room:every(MINIONS_EVERY, function()
			local players = room.region:players()
			if #players > 0 and queen:exists() and queen:health() > 0 then
				call_minions(players)
			end
		end)
	end,
	fell = function(room, players)
		for _, name in ipairs({ MINION, WARM_FIRE }) do
			for _, monster in ipairs(room.region:monsters(name)) do
				monster:vanish()
			end
		end
		for _, player in ipairs(players) do
			-- One part of the outfit for each year in which someone defeats her. The
			-- event goes from December to January, and both count as the same year.
			local year = date("*t", time() - 60 * 24 * HOUR).year
			if player:data("percht_queen.year") ~= year then
				local parts = (player:data("percht_queen.parts") or 0) + 1
				player:set_data("percht_queen.year", year)
				player:set_data("percht_queen.parts", parts)
				if parts == 1 then
					player:give_outfit("Percht Raider")
					player:message("You received the Percht Raider outfit.")
				elseif parts <= 3 then
					player:give_outfit("Percht Raider", parts - 1)
					player:message("You received an addon of the Percht Raider outfit.")
				end
			end
		end
	end,
	ended = function(room)
		for _, player in ipairs(state and room.region:players() or {}) do
			local mine = of(player)
			if mine.is_leaf or mine.burns_until > 0 then
				look(player)
			end
		end
		state = nil
		tidy()
	end,
})

-- Nobody leaves as a leaf golem or burning.
room.region:on_leave(function(player)
	local mine = state and player:is_player() and state.players[player:number()]
	if mine then
		state.players[player:number()] = nil
		if mine.is_leaf or mine.burns_until > 0 then
			look(player)
		end
	end
end)

------------------------------------------------------------ what players do

on.use({
	position = WARM_BONFIRE,
	run = function()
		local lie, tile = 0, world.tile(TORCHES)
		for _, kind in ipairs(tile and tile:types() or {}) do
			lie = lie + (kind == TORCH and 1 or 0)
		end
		if state and lie < MOST_TORCHES then
			world.create(TORCH, 1, TORCHES):start_fading()
			world.effect(TORCHES, "burning")
		end
	end,
})

quests.use_on(TORCH, {
	position = BONFIRE,
	run = function(use, fire)
		if not state or not fire or fire:type() ~= OUT then
			return false
		end
		use.item:remove()
		state.branches = 0
		set_bonfire(SMOLDERING)
		world.effect(BONFIRE, "burning")
	end,
})

quests.use_on(BRANCH, {
	position = BONFIRE,
	run = function(use, fire)
		if not state or not fire or fire:type() ~= SMOLDERING then
			return false
		end
		use.item:remove()
		state.branches = state.branches + 1
		world.effect(BONFIRE, "burning")
		use.player:refuse(("Branches in the bonfire: %d of %d."):format(state.branches, BRANCHES_WANTED))
		if state.branches >= BRANCHES_WANTED then
			set_bonfire(BLAZING)
			state.blazes_until = time() + BLAZES_FOR
			room:bring(WARM_FIRE, FIRE_COMES)
		end
	end,
})

on.use({
	type = BLAZING,
	run = function(use)
		if not state or use.item:position() ~= BONFIRE then
			return false
		end
		of(use.player).burns_until = time() + BURNS_FOR
		look(use.player, ON_FIRE)
		world.effect(use.player:position(), "burning")
	end,
})

on.use({
	type = RUSH_WOOD,
	run = function(use)
		if not state or state.tree_has < 1 then
			return false
		end
		world.create(BRANCH, 1, BRANCHES)
		world.effect(BRANCHES, "green rings")
		state.tree_has = state.tree_has - 1
		if state.tree_has == 0 then
			state.tree_at = time() + TREE_AGAIN
			use.item:remove()
		end
	end,
})

on.step_in({
	position = VORTEX,
	run = function(step)
		local player = step.creature
		if not state or not player:is_player() then
			return
		end
		local mine = of(player)
		mine.is_leaf = true
		if mine.burns_until == 0 then
			look(player, LEAF_GOLEM)
		end
		world.effect(VORTEX, "small plants")
	end,
})
