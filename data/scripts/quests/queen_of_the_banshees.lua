-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Queen of the Banshees: seven seals, each with a flame at its end that
-- opens one more door to her treasure.
local places, passages = include("quests/places"), include("quests/passages")
local LEVER, PULLED = places.LEVER, places.PULLED

local QUEST = "U7_2.TheQueenOfTheBanshees."
local at = world.position

-- The flame at the end of a seal, for who did not break it yet.
local function flame(given)
	local seal = QUEST .. given.seal
	passages.open({
		position = given.position,
		to = given.to,
		effect = given.effect,
		may = function(player)
			return player:quest(seal) < 1 and (not given.may or given.may(player))
		end,
		passed = function(player)
			player:set_quest(seal, 1)
			player:set_quest(seal .. "Door", 1)
			if given.passed then
				given.passed(player)
			end
		end,
	})
end

--------------------------------------------------------- 1: the hidden seal

local MAGIC_WALL, HOLE, OLD_LEVER = 2129, 369, 27260
local STAYS_OPEN = 100 -- seconds

-- Behind each wall a tile closes it again.
local walls = {
	{ lever = at(32315, 31910, 12), wall = at(32259, 31891, 10), behind = at(32258, 31887, 10) },
	{ lever = at(32212, 31888, 12), wall = at(32259, 31890, 10), behind = at(32257, 31887, 10) },
}

for _, gate in ipairs(walls) do
	local function close()
		if gate.timer then
			cancel(gate.timer)
			gate.timer = nil
		end
		places.put(MAGIC_WALL, gate.wall)
		places.change(PULLED, LEVER, gate.lever)
	end

	on.use({
		position = gate.lever,
		run = function(use)
			if use.item:type() == PULLED then
				close()
			elseif use.item:type() == LEVER then
				places.take(MAGIC_WALL, gate.wall)
				use.item:become(PULLED)
				gate.timer = after(STAYS_OPEN * 1000, close)
			else
				return false
			end
		end,
	})

	on.step_in({
		position = gate.behind,
		run = function(step)
			if step.creature:is_player() then
				close()
			end
		end,
	})
end

-- The third wall gives way to a hole, until someone falls into it.
local hole, hole_lever = at(32266, 31860, 11), at(32266, 31861, 11)

local function close_hole()
	places.take(HOLE, hole)
	places.put(MAGIC_WALL, hole)
	places.change(PULLED, OLD_LEVER, hole_lever)
end

on.use({
	position = hole_lever,
	run = function(use)
		if use.item:type() == PULLED then
			close_hole()
		elseif use.item:type() == OLD_LEVER then
			places.take(MAGIC_WALL, hole)
			places.put(HOLE, hole)
			use.item:become(PULLED)
		else
			return false
		end
	end,
})

on.step_in({
	position = at(32266, 31860, 12),
	run = function(step)
		if step.creature:is_player() then
			close_hole()
		end
	end,
})

passages.open({
	position = { at(32265, 31898, 12), at(32266, 31898, 12), at(32267, 31898, 12) },
	to = at(32266, 31886, 12),
	effect = false,
})

flame({
	seal = "FirstSeal",
	position = at(32278, 31903, 13),
	to = at(32266, 31849, 15),
	passed = function()
		world.monster("Ghost", at(32276, 31902, 13))
		world.monster("Ghost", at(32274, 31902, 13))
		world.monster("Demon Skeleton", at(32276, 31904, 13))
	end,
})

-------------------------------------------------------- 2: the seal of plague

local altars = {
	{ at = at(32173, 31871, 15), pearl = 3026 }, -- white
	{ at = at(32180, 31871, 15), pearl = 3027 }, -- black
}
local BEYOND = -6 -- tiles to the south

local function pearls()
	local found = {}
	for _, altar in ipairs(altars) do
		local pearl = places.find(altar.pearl, altar.at)
		if not pearl then
			return nil
		end
		found[#found + 1] = pearl
	end
	return found
end

passages.open({
	position = { at(32176, 31869, 15), at(32177, 31869, 15) },
	may = function(player)
		return player:quest(QUEST .. "SecondSeal") < 1 and pearls() ~= nil
	end,
	to = function(player)
		for _, pearl in ipairs(pearls()) do
			pearl:remove(1)
		end
		return player:position():offset(0, BEYOND)
	end,
})

flame({ seal = "SecondSeal", position = at(32171, 31853, 15), to = at(32272, 31849, 15) })

--------------------------------------------------- 3: the seal of demonrage

local BASIN, LIT_BASIN = 2114, 2113
local basins = { at(32214, 31850, 15), at(32215, 31850, 15), at(32216, 31850, 15) }

-- In the order they are pulled, with the sparks of each one: { x, y }.
local switches = {
	{ y = 31843, sparks = { { 0, 45 }, { 1, 45 }, { 2, 45 }, { 3, 45 }, { 0, 43 }, { 1, 42 }, { 2, 41 } } },
	{ y = 31845, sparks = { { 0, 44 }, { 1, 44 }, { 2, 43 }, { 3, 45 }, { 2, 45 } } },
	{ y = 31844, sparks = { { 0, 42 }, { 2, 43 }, { 2, 45 }, { 1, 44 }, { 0, 44 }, { 0, 45 } } },
	{ y = 31842, sparks = { { 0, 45 }, { 1, 46 }, { 1, 44 }, { 2, 45 }, { 3, 46 } } },
	{ y = 31846, sparks = { { 2, 41 }, { 2, 42 }, { 2, 46 }, { 0, 43 }, { 0, 44 }, { 0, 45 }, { 1, 43 }, { 1, 45 } } },
}

-- How many were pulled. The map forgets it as the server closes, and so does this.
local pulled = 0

for number, switch in ipairs(switches) do
	switch.at = at(32220, switch.y, 15)
	on.use({
		position = switch.at,
		run = function(use)
			if use.item:type() ~= PULLED or use.player:quest(QUEST .. "ThirdSeal") >= 1 then
				return false
			elseif number ~= pulled + 1 then
				world.effect(switch.at, "energy hit")
				return
			end
			use.item:become(LEVER)
			pulled = number
			world.effect(switch.at, "blue magic")
			for _, spark in ipairs(switch.sparks) do
				world.effect(at(32217 + spark[1], 31800 + spark[2], 14), "energy hit")
			end
			if pulled == #switches then
				for _, basin in ipairs(basins) do
					places.change(BASIN, LIT_BASIN, basin)
				end
			end
		end,
	})
end

on.step_in({
	position = { at(32215, 31838, 15), at(32216, 31838, 15) },
	run = function(step)
		local player, met = step.creature, QUEST .. "ThirdSealWarlocks"
		if player:is_player() and player:quest(met) < 1 then
			player:set_quest(met, 1)
			world.effect(step.position, "red magic")
			world.monster("Warlock", at(32215, 31835, 15))
			world.monster("Warlock", at(32215, 31840, 15))
		end
	end,
})

flame({
	seal = "ThirdSeal",
	position = at(32215, 31849, 15),
	to = at(32271, 31857, 15),
	may = function()
		return pulled == #switches
	end,
	passed = function()
		pulled = 0
		for _, basin in ipairs(basins) do
			places.change(LIT_BASIN, BASIN, basin)
		end
		for _, switch in ipairs(switches) do
			places.change(LEVER, PULLED, switch.at)
		end
	end,
})

---------------------------------------------------- 4: the seal of sacrifice

local altar, POOL, BLOOD = at(32243, 31892, 14), 2886, 5

local function blood()
	for _, item in ipairs(world.tile(altar):items()) do
		if item:type() == POOL and item:count() == BLOOD then
			return item
		end
	end
end

flame({
	seal = "FourthSeal",
	position = at(32250, 31892, 14),
	to = at(32261, 31849, 15),
	effect = "red magic",
	may = function()
		return blood() ~= nil
	end,
	passed = function()
		blood():remove()
		world.effect(altar, "red magic")
	end,
})

-------------------------------------------------- 5: the seal of the true path

local STEPS, ALL_STEPS = QUEST .. "FifthSealTile", 9
local ENTRANCE = at(32185, 31939, 14)

-- "x" is the way. Each step on it counts one; any other begins again.
local path = {
	". . . . .",
	"x x . . .",
	". x x . x",
	". . x . x",
	". . . x .",
}

for row, line in ipairs(path) do
	local column = 0
	for mark in line:gmatch("%S") do
		local is_way = mark == "x"
		on.step_in({
			position = at(32187 + column, 31935 + row, 14),
			run = function(step)
				local player = step.creature
				if not player:is_player() then
					return
				end
				world.effect(step.position, is_way and "green magic" or "red magic")
				if not is_way then
					player:set_quest(STEPS, 1)
				else
					local steps = player:quest(STEPS)
					if steps >= 1 and steps < ALL_STEPS then
						player:set_quest(STEPS, steps + 1)
					end
				end
			end,
		})
		column = column + 1
	end
end

on.step_in({
	position = at(32192, 31938, 14),
	run = function(step)
		local player, seal = step.creature, QUEST .. "FifthSeal"
		if not player:is_player() then
			return
		elseif player:quest(seal) < 1 and player:quest(STEPS) == ALL_STEPS then
			player:set_quest(STEPS, 1)
			player:set_quest(seal, 1)
			player:set_quest(seal .. "Door", 1)
			player:teleport(at(32268, 31856, 15))
		else
			player:teleport(ENTRANCE)
		end
		world.effect(player:position(), "teleport")
	end,
})

-------------------------------------------------------- 6: the seal of logic

local FIRE, ASHES = 1996, 1998
local fires = {} -- { at, how it has to be }
for x, wanted in pairs({ [32309] = FIRE, [32311] = FIRE, [32313] = ASHES }) do
	for y = 31975, 31976 do
		local fire = { at = at(x, y, 13), wanted = wanted }
		fires[#fires + 1] = fire
		on.use({
			position = at(x + 1, y, 13),
			run = function(use)
				if use.item:type() == LEVER then
					places.change(ASHES, FIRE, fire.at)
					use.item:become(PULLED)
				elseif use.item:type() == PULLED then
					places.change(FIRE, ASHES, fire.at)
					use.item:become(LEVER)
				else
					return false
				end
			end,
		})
	end
end

flame({
	seal = "SixthSeal",
	position = at(32311, 31978, 13),
	to = at(32261, 31856, 15),
	may = function()
		for _, fire in ipairs(fires) do
			if not places.find(fire.wanted, fire.at) then
				return false
			end
		end
		return true
	end,
})

--------------------------------------------------- the end: no door opens again

local doors = { "First", "Second", "Third", "Fourth", "Fifth", "Sixth", "Last" }

passages.open({
	position = at(32219, 31913, 15),
	to = at(32269, 31853, 15),
	passed = function(player)
		for _, number in ipairs(doors) do
			player:forget_quest(QUEST .. number .. "SealDoor")
		end
		player:set_quest(QUEST .. "FinalBattle", 1)
	end,
})
