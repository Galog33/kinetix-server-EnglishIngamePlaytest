-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- In Service of Yalahar: what the ten missions ask for, quarter by quarter. The
-- people who send for it are in data/npcs, what they share in
-- data/lib/quests/yalahar.lua and the fight in ../fights/azerus.lua.
local quests, yalahar = include("tools/quests"), include("quests/yalahar")
local hunts, findings = include("quests/hunts"), include("quests/findings")
local passages, places, doorway = include("quests/passages"), include("quests/places"), include("doorway")

local at = world.position

local function move(player, to)
	world.effect(player:position(), "teleport")
	player:teleport(to)
	world.effect(to, "teleport")
end

------------------------------------------------------------- 1: the sewers

-- Four spots, each with its own surprise.

local TELEPORT, ENERGY, SHOCK = 11, 12, 49
local MISSION = yalahar.QUEST .. "Mission01"

local function around(player, run)
	local center = player:position()
	for x = -1, 1 do
		for y = -1, 1 do
			run(center:offset(x, y))
		end
	end
end

local spots = {
	function(player)
		world.effect(player:position(), ENERGY)
		around(player, function(at)
			world.effect(at, SHOCK)
		end)
		player:disguise("Skeleton", 3)
	end,
	function(player)
		around(player, function(at)
			if math.random(2) == 2 and world.monster("Rat", at) then
				world.effect(at, TELEPORT)
			end
		end)
	end,
	function(player)
		player:say("You have used the crowbar on a grate.")
	end,
	function(player)
		player:disguise("Bog Raider", 5)
		player:say("You have used the crowbar on a knot.")
	end,
}

for number, surprise in ipairs(spots) do
	local done = yalahar.QUEST .. "SewerPipe0" .. number
	quests.want("crowbar", {
		unique_id = 3070 + number,
		run = function(use)
			local player = use.player
			-- From 1, when Palimuth asks for it, to 5.
			local mission = player:quest(MISSION)
			if mission < 1 or mission > 4 or player:quest(done) >= 1 then
				return false
			end
			player:set_quest(done, 1)
			player:set_quest(MISSION, mission + 1)
			surprise(player)
		end,
	})
end

------------------------------------------------------------------- the gates

-- The centre gates, two mechanisms each: where they lead and since when Azerus
-- lets the guards allow it.
local gates = {
	[3091] = { at(32744, 31161, 5), 20 }, -- the alchemist quarter
	[3092] = { at(32744, 31164, 5), 20 },
	[3093] = { at(32833, 31269, 5), 23 }, -- the trade quarter
	[3094] = { at(32833, 31266, 5), 23 },
	[3095] = { at(32729, 31200, 5), 28 }, -- the arena quarter
	[3096] = { at(32734, 31200, 5), 28 },
	[3097] = { at(32776, 31141, 5), 35 }, -- the cemetery quarter
	[3098] = { at(32776, 31145, 5), 35 },
	[3099] = { at(32874, 31202, 5), 40 }, -- the sunken quarter
	[3100] = { at(32869, 31202, 5), 40 },
	[3101] = { at(32856, 31251, 5), 44 }, -- the factory quarter
	[3102] = { at(32854, 31248, 5), 44 },
	[1018] = { at(32773, 31116, 7), 0 }, -- open to all
	[1019] = { at(32780, 31115, 7), 0 },
}

for unique_id, gate in pairs(gates) do
	on.use({
		unique_id = unique_id,
		run = function(use)
			local player = use.player
			if yalahar.at(player) < gate[2] then
				return player:message("The gate mechanism won't move. You probably have to find a way around until you figure out how to operate the gate.")
			end
			move(player, gate[1])
		end,
	})
end

--------------------------------------------------------- 3: the alchemists

local PLAGUE = { ["Diseased Bill"] = "DiseasedBill", ["Diseased Dan"] = "DiseasedDan", ["Diseased Fred"] = "DiseasedFred" }
local FORMULA, BURNED = 8818, 2
local OVENS = { [2535] = 1, [2536] = 1, [2537] = 1, [2538] = 1, [2539] = 1, [2540] = 1, [2541] = 1, [2542] = 1, [8997] = 1 }

local function slays(names, passes, slain)
	for monster, name in pairs(names) do
		hunts.each({
			monster = monster,
			run = function(player)
				if not passes(player) or yalahar.get(player, name) >= 1 then
					return
				end
				yalahar.set(player, { [name] = 1 })
				player:say(("You slayed %s."):format(monster))
				for _, other in pairs(names) do
					if yalahar.get(player, other) < 1 then
						return
					end
				end
				slain(player)
			end,
		})
	end
end

slays(PLAGUE, function() return true end, function(player)
	-- The door to the notes opens.
	if not player:has_begun(yalahar.QUEST .. "AlchemistFormula") then
		yalahar.set(player, { AlchemistFormula = 0 })
	end
end)

on.use({
	type = FORMULA,
	run = function(use)
		if not use.target or not use.target:is_item() or not OVENS[use.target:type()] then
			return false
		end
		local place = use.target:position()
		if use.item:remove(1) then
			yalahar.set(use.player, { AlchemistFormula = BURNED })
			world.effect(place, "green magic")
			use.player:say("You burned the alchemist formula.")
		end
	end,
})

------------------------------------------------------------- 4: Mr. West

-- He gives in to who fought through his people, and makes friends with who did
-- not hurt any of them, whichever way they came.
local TRADE_QUARTER = world.region({ areas = { { 32725, 31250, 32875, 31375, 5, 8 } } })

for _, monster in ipairs({ "Bandit", "Smuggler", "Gang Member", "Mad Scientist", "Gladiator" }) do
	hunts.each({
		monster = monster,
		within = TRADE_QUARTER,
		run = function(player)
			if yalahar.at(player) == 24 then
				yalahar.set(player, { MrWestDoor = yalahar.AZERUS })
			end
		end,
	})
end

-- From the sewers and at the top of his house. They shut behind who goes in.
local SEALED = "The door seems to be sealed against unwanted intruders."
for unique_id, door in pairs({ [3081] = { 5287, 5288 }, [3082] = { 6260, 6261 } }) do
	local shut, open = unpack(door)
	on.use({
		unique_id = unique_id,
		run = function(use)
			local player, item = use.player, use.item
			if item:type() == open then
				doorway.close(item, shut)
			elseif yalahar.at(player) >= 24 then
				doorway.open(item, open)
				player:teleport(item:position())
			else
				player:message(SEALED)
			end
		end,
	})
	on.step_in({
		unique_id = unique_id,
		run = function(step)
			local player = step.creature
			if player:is_player() and yalahar.at(player) < 24 then
				player:message(SEALED)
				player:teleport(step.from)
			end
		end,
	})
	on.step_out({
		unique_id = unique_id,
		run = function(step)
			if step.item:type() == open and #world.tile(step.position):creatures() == 0 then
				doorway.close(step.item, shut)
			end
		end,
	})
end

---------------------------------------------------------------- 5: Morik

local MORIK, MORIKS_HELMET = "Morik the Gladiator", 8820

on.use({
	unique_id = 1015,
	run = function(use)
		local player = use.player
		if yalahar.at(player) ~= 31 or player:carries(MORIKS_HELMET) > 0 or #world.creatures_named(MORIK) > 0 then
			return
		end
		local morik = world.monster(MORIK, player:position())
		if morik then
			world.effect(morik:position(), "teleport")
			yalahar.set(player, { MorikSummon = 1 })
		end
	end,
})

------------------------------------------------------------- 6: the ghosts

-- On the carving the charm calls ghosts, and four residues of them charge it.
local CHARM, CHARGED_CHARM, RESIDUE, GHOST = 8822, 8827, 8826, "Tormented Ghost"
local CARVING, CARVING_AT = 596, at(32776, 31062, 7)
local CHARGES = { 8823, 8824, 8825, 8859 }

local function ghosts(place)
	for _ = 1, 2 do
		local ghost = world.monster(GHOST, place)
		if ghost then
			world.effect(ghost:position(), "teleport")
		end
	end
end

local function placed_charm()
	for step, kind in ipairs(CHARGES) do
		local charm = places.find(kind, CARVING_AT)
		if charm then
			return charm, step
		end
	end
end

on.use({
	type = CHARM,
	run = function(use)
		local player, carving = use.player, use.target
		if not carving or not carving:is_item() or carving:type() ~= CARVING or carving:position() ~= CARVING_AT then
			return false
		end
		local step = yalahar.at(player)
		if step ~= 35 and step ~= 36 or placed_charm() or not use.item:remove(1) then
			return
		end
		world.create(CHARGES[1], 1, CARVING_AT)
		world.effect(CARVING_AT, "biting plant")
		ghosts(player:position())
	end,
})

on.use({
	type = RESIDUE,
	run = function(use)
		local charm, step = placed_charm()
		if not charm or not use.target or not use.target:is_item() or use.target:type() ~= charm:type() then
			return false
		end
		local player = use.player
		local mission = yalahar.at(player)
		local is_last = CHARGES[step + 1] == nil
		-- Only who still needs it takes it away.
		if is_last and mission ~= 35 and mission ~= 36 then
			return
		end
		if not use.item:remove(1) then
			return
		end
		world.effect(CARVING_AT, "energy hit")
		player:say("The ghost charm is charging.")
		ghosts(player:position())
		if not is_last then
			charm:become(CHARGES[step + 1])
		elseif charm:remove(1) then
			player:hand(CHARGED_CHARM, 1)
			yalahar.set(player, { Questline = 37, Mission06 = 3 })
		end
	end,
})

-------------------------------------------------------------- 7: the quara

local HELMETS = { [5460] = true, [11585] = true, [13995] = true }
local HEAD = 1

passages.open({
	action_id = 7812,
	to = at(32950, 31181, 9),
	effect = "energy hit",
	may = function(player)
		local helmet = player:worn(HEAD)
		return helmet ~= nil and HELMETS[helmet:type()] == true, "You must wear an underwater exploration helmet in order to dive."
	end,
	passed = function(player)
		player:say("The vortex throws you out in this vicious place.")
	end,
})

slays({ Inky = "QuaraInky", Sharptooth = "QuaraSharptooth", Splasher = "QuaraSplasher" }, function(player)
	return yalahar.at(player) == 41
end, function(player)
	yalahar.set(player, { Mission07 = 4 })
end)

------------------------------------------------------------ 8: the factory

-- What the machine makes from then on: food for Palimuth, weapons for Azerus.
local CONTROLS = { [842] = true, [843] = true }
local MATRIXES = { [8829] = yalahar.PALIMUTH, [8828] = yalahar.AZERUS }

on.use({
	type = { 8828, 8829 },
	run = function(use)
		local player, controls = use.player, use.target
		if not controls or not controls:is_item() or not CONTROLS[controls:type()] or controls:action_id() ~= 100 then
			return false
		end
		local matrix, place = MATRIXES[use.item:type()], controls:position()
		if yalahar.at(player) ~= 45 or not use.item:remove(1) then
			return
		end
		yalahar.set(player, { MatrixState = matrix, Questline = 46, Mission08 = 3 })
		world.effect(place, "blue magic")
		player:say("The machine was activated.")
	end,
})

------------------------------------------------------- 10: the way to Azerus

on.step_in({
	unique_id = 3087,
	run = function(step)
		local player = step.creature
		if player:is_player() and yalahar.at(player) == 51 then
			yalahar.set(player, { Questline = 52, Mission10 = 3 })
			player:say("It seems by defeating Azerus you have stopped this army from entering your world! Better leave this ghastly place forever.")
			world.effect(player:position(), "blue magic")
		end
	end,
})

-- One reward for each, in the room behind Palimuth's door. The map has three of
-- the chests; the one for monks stands beside them.
-- ASSUMED(15.40): the place of the fourth chest.
local CHEST, MONK_CHEST, MONK_CHEST_AT = 2472, 30091, at(32778, 31209, 7)

on.startup(function()
	local chest = places.put(CHEST, MONK_CHEST_AT)
	if chest then
		chest:set_attribute("unique_id", MONK_CHEST)
	end
end)

for unique_id, reward in pairs({
	[3088] = { 8862, "a yalahari armor" },
	[3089] = { 8864, "a yalahari mask" },
	[3090] = { 8863, "a yalahari leg piece" },
	[MONK_CHEST] = { 50289, "a pair of yalahari footwraps" },
}) do
	findings.add({
		unique_id = unique_id,
		quest = yalahar.QUEST .. "Questline", from = 53, to = 54,
		gives = { { reward[1], 1 } },
		found = ("You have found %s."):format(reward[2]),
		empty = "The chest is empty.",
		taken = function(player)
			yalahar.set(player, { Mission10 = 5 })
		end,
	})
end

------------------------------------------------ what lies aside of the quest

-- Two rows of machines below the factory. Four gear wheels keep one going for
-- an hour, and with it the way down to the war golems.
local GEAR_WHEEL, WHEELS, RUNS_FOR = 8775, 4, 60 * 60
local machines = {
	[23700] = { way = 23699, to = at(32881, 31312, 11), column = 32882, rows = { 31323, 31320, 31318, 31316 } },
	[23701] = { way = 23698, to = at(32869, 31312, 11), column = 32869, rows = { 31322, 31320, 31318, 31316 } },
}

for action_id, machine in pairs(machines) do
	on.use({
		action_id = action_id,
		run = function(use)
			local player = use.player
			if machine.runs then
				return
			elseif player:carries(GEAR_WHEEL) < WHEELS or not player:take(GEAR_WHEEL, WHEELS) then
				return player:message("You don't have enough gear wheels to activate the machine.")
			end
			machine.runs = true
			after(RUNS_FOR * 1000, function() machine.runs = false end)
			for _, row in ipairs(machine.rows) do
				player:say("*CLICK*", at(machine.column, row, 10))
			end
			player:message("You insert all 4 gear wheels, them adjusting the teleporter to transport you to the deeper floor")
		end,
	})
	passages.open({
		action_id = machine.way,
		to = machine.to,
		effect = "energy hit",
		may = function()
			return machine.runs == true, "The machines are not activated."
		end,
	})
end

passages.open({ action_id = 23702, to = at(32876, 31321, 10), effect = "energy hit" })
passages.open({ action_id = 23703, to = at(32875, 31321, 10), effect = "energy hit" })

-- The flames to the demons, each fed with an elemental soil on its basin.
local SOILS = { 944, 945, 940, 941 }

for action_id, way in pairs({
	[4244] = { basin = at(32859, 31056, 9), to = at(32861, 31061, 9) },
	[4245] = { basin = at(32894, 31044, 9), to = at(32888, 31045, 9) },
}) do
	passages.open({
		action_id = action_id,
		to = way.to,
		may = function(player)
			for _, soil in ipairs(SOILS) do
				if places.take(soil, way.basin) then
					return true
				end
			end
			player:say("You may not enter without a sacrifice of a elemental soil.")
			return false
		end,
	})
end
