-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Ancient Tombs: how one comes to each pharaoh of Ankrahmun, and the
-- helmet made of what they leave.
local places = include("quests/places")

local TOMBS = "U7_4.TheAncientTombs."
local MINUTE = 60 * 1000
local at = world.position

-- The quest log goes on to a step, never back.
local function advance(player, treasure, step)
	if player:quest(TOMBS .. treasure) < step then
		player:set_quest(TOMBS .. treasure, step)
	end
end

local function go(player, to)
	player:teleport(to)
	world.effect(player:position(), "teleport")
end

--------------------------------------------------------------- the coal basins

-- A scarab coin in the basin takes who stands on the flame beside it deeper.
local SCARAB_COIN = 3042
local BASINS = {
	[9033] = { flame = at(33097, 32816, 13), to = at(33093, 32824, 13) },
	[9034] = { flame = at(33293, 32742, 13), to = at(33299, 32742, 13) },
	[9035] = { flame = at(33073, 32590, 13), to = at(33080, 32588, 13), treasure = "DiphtrahsTreasure" },
	[9036] = { flame = at(33240, 32856, 13), to = at(33246, 32850, 13), treasure = "MahrdisTreasure" },
	[9037] = { flame = at(33276, 32553, 14), to = at(33271, 32553, 14) },
	[9038] = { flame = at(33234, 32692, 13), to = at(33234, 32687, 13) },
	[9039] = { flame = at(33135, 32683, 12), to = at(33130, 32683, 12) },
	[9040] = { flame = at(33162, 32831, 10), to = at(33158, 32832, 10) },
}

for unique_id, basin in pairs(BASINS) do
	on.laid({
		unique_id = unique_id,
		run = function(event)
			local player
			for _, creature in ipairs(world.tile(basin.flame):creatures()) do
				player = creature:is_player() and creature or player
			end
			-- The coin stays if nobody is there to go.
			if event.moved:type() ~= SCARAB_COIN or not player then
				world.effect(event.position, "poff")
				return
			end
			event.moved:remove(1)
			world.effect(event.position, "burning")
			player:set_quest(TOMBS .. "DefaultStart", 1)
			if basin.treasure then
				advance(player, basin.treasure, 1)
			end
			go(player, basin.to)
		end,
	})
end

------------------------------------------------------------------ the switches

-- Levers that together open a portal. `lasts` is for how many minutes each one
-- stays pulled; without it they stay until all are, and `open_for` tells how
-- long that lasts.
local function switches(given)
	local pulled, count = {}, 0
	local group = {}

	local function back(place)
		if pulled[tostring(place)] then
			pulled[tostring(place)], count = nil, count - 1
			places.change(places.PULLED, places.LEVER, place)
		end
	end

	function group.reset()
		for _, place in pairs(pulled) do
			places.change(places.PULLED, places.LEVER, place)
		end
		pulled, count = {}, 0
	end

	function group.open()
		return count >= given.all
	end

	on.use({
		action_id = given.action_id,
		run = function(use)
			if use.item:type() ~= places.LEVER then
				return false
			end
			local place = use.item:position()
			use.item:become(places.PULLED)
			if not pulled[tostring(place)] then
				pulled[tostring(place)], count = place, count + 1
			end
			if given.lasts then
				after(given.lasts * MINUTE, back, place)
			elseif given.open_for and group.open() then
				after(given.open_for * MINUTE, group.reset)
			end
		end,
	})
	return group
end

local THALAS = switches({ action_id = 12121, all = 8, lasts = 4 })
-- ASSUMED(15.40): how long the way to Dipthrah stays open, and that the
-- switches of Ashmunrah go back once someone passes, as each has to pull them.
local DIPTHRAH = switches({ action_id = 12122, all = 11, open_for = 20 })
local ASHMUNRAH = switches({ action_id = 12123, all = 6 })

------------------------------------------------------------------- the portals

-- By mark: where each portal leads, who may pass and what comes of it.
local PORTALS = {
	-- Thalas
	[50135] = { to = at(33367, 32805, 14), may = THALAS.open, treasure = "ThalasTreasure", step = 1 },
	-- Dipthrah: beyond the switches, and beyond the plaques
	[50137] = { to = at(33083, 32568, 14), may = DIPTHRAH.open, treasure = "DiphtrahsTreasure", step = 2 },
	[40083] = {
		to = at(33092, 32590, 15), treasure = "DiphtrahsTreasure", step = 3,
		may = function(player)
			return player:quest(TOMBS .. "Diprath_sign8") >= 1
		end,
	},
	-- Mahrdis
	[40084] = { to = at(33190, 32947, 15), treasure = "MahrdisTreasure", step = 2 },
	-- Morguthis
	[40085] = { to = at(33259, 32707, 13), treasure = "MorguthisTreasure", step = 1 },
	[50146] = {
		to = at(33163, 32694, 14), treasure = "MorguthisTreasure", step = 2,
		may = function(player)
			for flame = 1, 7 do
				if player:quest(TOMBS .. "MorguthisBlueFlameStorage" .. flame) < 1 then
					return false
				end
			end
			return true
		end,
	},
	-- Omruc: the maze, and the pharaoh
	[40086] = { to = at(33205, 32955, 14), treasure = "OmrucsTreasure", step = 1 },
	[40087] = { to = at(33207, 33002, 14), treasure = "OmrucsTreasure", step = 2 },
	-- Rahemos: the hats, and the pharaoh
	[40088] = { to = at(33124, 32760, 14), treasure = "RahemosTreasure", step = 1 },
	[40089] = { to = at(33086, 32781, 14), treasure = "RahemosTreasure", step = 2 },
	-- Vashresamun: the instruments, and the pharaoh
	[40090] = { to = at(33194, 32665, 15), treasure = "VashresamunsTreasure", step = 1 },
	[40091] = { to = at(33129, 32657, 15), treasure = "VashresamunsTreasure", step = 3 },
	-- Ashmunrah
	[50138] = { to = at(33198, 32885, 11), may = ASHMUNRAH.open, passed = ASHMUNRAH.reset },
}

-- Nobody gets that deep without a coin in a basin.
local function has_begun(player)
	return player:quest(TOMBS .. "DefaultStart") >= 1
end

for unique_id, portal in pairs(PORTALS) do
	on.step_in({
		unique_id = unique_id,
		run = function(step)
			local player = step.creature
			if not player:is_player() then
				return
			elseif not has_begun(player) or (portal.may and not portal.may(player)) then
				go(player, step.from)
				return
			end
			go(player, portal.to)
			if portal.treasure then
				advance(player, portal.treasure, portal.step)
			end
			if portal.passed then
				portal.passed()
			end
		end,
	})
end

-- The way out of the room of each pharaoh: with what he left behind to his
-- treasure, and without it out of the tomb.
local LEAVES = {
	[3950] = { pass = 3237, treasure = at(33182, 32714, 14), out = at(33231, 32705, 8) }, -- Morguthis
	[3951] = { pass = 3238, treasure = at(33174, 32934, 15), out = at(33282, 32744, 8) }, -- Thalas
	[3952] = { pass = 3240, treasure = at(33126, 32591, 15), out = at(33250, 32832, 8) }, -- Mahrdis
	[3953] = { pass = 3239, treasure = at(33145, 32665, 15), out = at(33025, 32868, 8) }, -- Omruc
	[3954] = { pass = 3235, treasure = at(33041, 32774, 14), out = at(33133, 32642, 8) }, -- Rahemos
	[3955] = { pass = 3241, treasure = at(33349, 32827, 14), out = at(33131, 32566, 8) }, -- Dipthrah
	[3956] = { pass = 3236, treasure = at(33186, 33012, 14), out = at(33206, 32592, 8) }, -- Vashresamun
}
for unique_id, way in pairs(LEAVES) do
	on.step_in({
		unique_id = unique_id,
		run = function(step)
			if step.creature:is_player() then
				go(step.creature, step.creature:take(way.pass, 1) and way.treasure or way.out)
			end
		end,
	})
end

------------------------------------------------------------- what is on the way

-- Omruc: only the right tiles let one through the maze.
on.step_in({
	action_id = 12101,
	run = function(step)
		if step.creature:is_player() then
			go(step.creature, step.from)
		end
	end,
})

-- Thalas: the tile that marks one for the cobra.
-- ASSUMED(15.40): how much the poison hurts.
local TILE_DOWN, POISON_EVERY, POISON = 420, 6, { 20, 15, 10, 5 }
on.step_in({
	unique_id = 50136,
	run = function(step)
		if step.creature:is_player() then
			step.creature:afflict("poison", POISON_EVERY, POISON)
			world.effect(step.position, "green rings")
			step.item:become(TILE_DOWN)
		end
	end,
})

-- Dipthrah: eight plaques to be read in their order.
for index = 1, 8 do
	on.use({
		action_id = 40031 + index,
		run = function(use)
			local player = use.player
			if index == 1 or player:quest(TOMBS .. "Diprath_sign" .. index - 1) >= 1 then
				advance(player, "Diprath_sign" .. index, 1)
			end
			return false -- it is read as any other
		end,
	})
end

-- Morguthis: two ornaments move a wall, and seven blue flames mark one.
local WALL, WALL_AT = 1306, at(33211, 32698, 13)
on.use({
	position = { at(33212, 32693, 13), at(33209, 32701, 13) },
	run = function()
		if not places.take(WALL, WALL_AT) then
			places.clear(WALL_AT, WALL_AT:offset(0, 1))
			places.put(WALL, WALL_AT)
		end
	end,
})
for flame = 1, 7 do
	on.step_in({
		unique_id = 50138 + flame,
		run = function(step)
			if step.creature:is_player() then
				advance(step.creature, "MorguthisBlueFlameStorage" .. flame, 1)
				world.effect(step.position, "blue magic")
			end
		end,
	})
end

-- Rahemos: under one of three hats is a carrot. Who finds it goes through the
-- door, and it closes behind them.
local CARROT, SHUT, OPEN, DOOR = 3595, 1662, 1663, at(33122, 32765, 14)
local HATS, DOOR_STAYS, CARROT_STAYS = 3, 30, 4

local function shut_door()
	if #world.tile(DOOR):creatures() == 0 then
		places.change(OPEN, SHUT, DOOR)
	end
end

on.use({
	action_id = 12107,
	run = function(use)
		local player, kind = use.player, use.item:type()
		if kind == SHUT then
			player:message("You first must find the Carrot under one of the three hats to get the access!")
			return
		elseif kind ~= places.LEVER then
			return false
		elseif math.random(HATS) > 1 then
			player:message("You guessed wrong! Take this! Carrot changed now the Hat!")
			player:wound({ element = "physical", from = 200, to = 200, effect = "poff" })
			return
		end
		local lever = use.item:position()
		local hat = lever:offset(-1, 0)
		world.effect(hat, "green magic")
		world.effect(DOOR, "green magic")
		places.put(CARROT, hat)
		use.item:become(places.PULLED)
		player:message("You found the carrot! The door is open!")
		places.change(SHUT, OPEN, DOOR)
		after(CARROT_STAYS * 1000, function()
			places.take(CARROT, hat)
			places.change(places.PULLED, places.LEVER, lever)
		end)
		after(DOOR_STAYS * 1000, shut_door)
	end,
})
on.step_out({ position = DOOR, run = shut_door })

-- Vashresamun: five instruments in their order open the door to her.
local instruments = include("items/instruments")
local INSTRUMENTS, PLAYED = { [3255] = 1, [3261] = 2, [3258] = 3, [3260] = 4, [3257] = 5 }, TOMBS .. "VashresamunInstruments"
on.use({
	action_id = 12106,
	run = function(use)
		local player, note = use.player, INSTRUMENTS[use.item:type()]
		if note ~= math.max(player:quest(PLAYED), 0) % 5 + 1 then
			player:set_quest(PLAYED, 0)
			player:message("You played it wrong, now you must begin with the first again!")
			player:wound({ element = "physical", from = 20, to = 20, effect = "groundshaker" })
			return
		end
		player:set_quest(PLAYED, note)
		world.effect(use.item:position(), "blue sound")
		instruments.toward_minstrel(player, note == 5)
		if note == 5 then
			player:set_quest(TOMBS .. "VashresamunsDoor", 1)
			advance(player, "VashresamunsTreasure", 2)
			player:message("You played them in the correct order and got access through the door!")
		end
	end,
})

---------------------------------------------------------------------- the helmet

-- On the table behind Ashmunrah the seven pieces become one, and a small ruby
-- wakes its power.
local PIECES = { 3235, 3236, 3237, 3238, 3239, 3240, 3241 }
local HELMET, ENCHANTED, RUBY = 3229, 3230, 3030
on.laid({
	action_id = 40040,
	run = function(event)
		local tile = world.tile(event.position)
		local helmet = tile:item(HELMET)
		if event.moved:type() == RUBY then
			if helmet and event.moved:remove(1) and helmet:become(ENCHANTED) then
				helmet:start_fading()
				world.effect(event.position, "fire area")
			end
			return
		end
		local pieces = {}
		for index, kind in ipairs(PIECES) do
			pieces[index] = tile:item(kind)
			if not pieces[index] then
				return
			end
		end
		for _, piece in ipairs(pieces) do
			piece:remove(1)
		end
		world.create(HELMET, 1, event.position)
		world.effect(event.position, "fire area")
	end,
})
