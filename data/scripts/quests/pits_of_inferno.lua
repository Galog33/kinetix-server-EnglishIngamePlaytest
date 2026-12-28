-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Pits of Inferno, from the grave of Goshnar to the thrones of the
-- Ruthless Seven, in the order one comes by.
local quests = include("tools/quests")
local places = include("quests/places")
local passages = include("quests/passages")

local PITS = "U7_9.ThePitsOfInferno."
local at = world.position
local STONE, RUBBLE, LAVA, SMOKE = 1791, 3141, 21477, "smoke"
local RUMBLING = "You hear a rumbling from far away."

-- A lever that opens something for some minutes. Then it is shut, once nobody
-- is in `region` if there is one, and the lever goes back.
local function timed(given)
	local function shut(lever)
		if given.region and #given.region:players() > 0 then
			after(60 * 1000, shut, lever)
			return
		end
		given.shut()
		places.change(places.PULLED, places.LEVER, lever)
	end
	on.use({
		unique_id = given.unique_id,
		action_id = given.action_id,
		run = function(use)
			if use.item:type() ~= places.LEVER then
				return false
			elseif given.refuses and given.refuses() then
				use.player:say(given.refuses())
				return
			end
			given.open(use.player)
			use.item:become(places.PULLED)
			after(given.minutes * 60 * 1000, shut, use.item:position())
		end,
	})
end

----------------------------------------------------------- the way to the pits

-- Two carvings before a magic wall let through who carries the Holy Tible.
local HOLY_TIBLE = 2836
local function carries_tible(player)
	return player:carries(HOLY_TIBLE) > 0
end
passages.open({ unique_id = 2000, to = at(32791, 32331, 10), may = carries_tible })
passages.open({ unique_id = 2001, to = at(32791, 32327, 10), may = carries_tible })

-- The well of life refreshes everyone once.
on.use({
	action_id = 8815,
	run = function(use)
		local player = use.player
		if player:data("fountain-of-life") then
			return false
		end
		player:set_data("fountain-of-life", true)
		player:set_health(player:max_health())
		player:fill_mana(player:max_mana())
		player:achieve("Fountain of Life")
		player:say("You feel very refreshed and relaxed.")
	end,
})

-- The rusty lever needs a pool of oil beneath it.
local BRIDGE, POOL, OIL, WATER, PLANKS = at(32801, 32336, 11), 2886, 7, 622, 5770
timed({
	unique_id = 1037,
	minutes = 10,
	refuses = function()
		for _, item in ipairs(world.tile(at(32800, 32339, 11)):items()) do
			if item:type() == POOL and item:count() == OIL then
				return nil
			end
		end
		return "The lever is creaking and rusty."
	end,
	open = function()
		places.change(WATER, PLANKS, BRIDGE)
	end,
	shut = function()
		places.clear(BRIDGE, BRIDGE:offset(-1, 0))
		places.change(PLANKS, WATER, BRIDGE)
	end,
})

-- Breaking a stone cools the river of lava. By row, the first and last tile of
-- each part that cools.
local COOLED = 5815
local river = {
	{ 32333, 32809, 32814 },
	{ 32334, 32807, 32814 },
	{ 32335, 32807, 32814 },
	{ 32336, 32807, 32811 },
	{ 32337, 32805, 32811 },
	{ 32338, 32805, 32811 },
	{ 32339, 32805, 32806 },
	{ 32339, 32809, 32810 },
}

quests.want("pick", {
	position = at(32808, 32334, 11),
	run = function(_, _, stone_tile)
		local stone = stone_tile:item(STONE)
		if not stone then
			return false
		end
		for _, part in ipairs(river) do
			for x = part[2], part[3] do
				places.change(LAVA, COOLED, at(x, part[1], 11))
			end
		end
		stone:become(RUBBLE)
		world.effect(stone_tile.position, SMOKE)
	end,
})

-------------------------------------------------------- the hall of the five ways

-- A path of fire for each vocation, by the first of its marks and where it
-- begins. The map has none for monks yet.
local PATHS = {
	{ first = 2040, begins = at(32830, 32338, 11) }, -- sorcerer
	{ first = 2046, begins = at(32831, 32329, 11) }, -- druid
	{ first = 2052, begins = at(32831, 32337, 11) }, -- paladin
	{ first = 2058, begins = at(32830, 32328, 11) }, -- knight
}
local OWN, WRONG, MOST = 300, 12.5, 11

for calling, path in ipairs(PATHS) do
	local marks = {}
	for index = 0, 5 do
		marks[index + 1] = path.first + index
	end
	on.step_in({
		action_id = marks,
		run = function(step)
			local player = step.creature
			if not player:is_player() then
				return
			end
			local vocation = player:vocation()
			local own = vocation > 0 and vocation <= 8 and (vocation - 1) % 4 + 1 == calling
			player:wound({ element = "fire", from = OWN, to = OWN, effect = own and "burning" or "fire attack" })
			if not own and player:exists() and player:health() > 0 then
				-- Every step of a path that is not theirs hurts twice as much.
				local place, begins = step.position, path.begins
				local field = math.abs(place.x - begins.x) + math.abs(place.y - begins.y) + 1
				local harm = math.floor(WRONG * 2 ^ (math.min(field, MOST) - 1))
				player:wound({ element = "physical", from = harm, to = harm })
			end
		end,
	})
end

-- At the end of each path a lever puts out one of the walls of fire. They burn
-- again as the stones beyond them come back.
local FIRE_WALL = 6288
local WALLS = {
	{ lever = at(32820, 32321, 10), wall = at(32831, 32333, 11) },
	{ lever = at(32820, 32345, 10), wall = at(32833, 32333, 11) },
	{ lever = at(32847, 32339, 10), wall = at(32835, 32333, 11) },
	{ lever = at(32847, 32327, 10), wall = at(32837, 32333, 11) },
}

local function light(row)
	places.clear(row.wall, at(32830, 32333, 11))
	places.put(FIRE_WALL, row.wall)
	places.change(places.PULLED, places.LEVER, row.lever)
	world.effect(row.wall, "fire area")
end

for _, row in ipairs(WALLS) do
	on.use({
		position = row.lever,
		run = function(use)
			if use.item:type() == places.LEVER then
				places.take(FIRE_WALL, row.wall)
				world.effect(row.wall, "fire area")
				use.item:become(places.PULLED)
			elseif use.item:type() == places.PULLED then
				light(row)
			else
				return false
			end
		end,
	})
end

------------------------------------------------------------- the sixteen levers

-- Fifteen in order, and the last one takes two stones out of the way. All goes
-- back some minutes after the last one pulled.
local STONES, LEVERS_LAST = { at(32851, 32333, 12), at(32852, 32333, 12) }, 15
local ORDER = {
	"first", "second", "third", "fourth", "fifth", "sixth", "seventh", "eighth", "ninth", "tenth", "eleventh",
	"twelfth", "thirteenth", "fourteenth", "fifteenth",
}
local flipped, forgetting = {}, nil

local function forget(opened)
	for _, lever in ipairs(flipped) do
		places.change(places.PULLED, places.LEVER, lever)
	end
	flipped, forgetting = {}, nil
	if opened then
		for _, place in ipairs(STONES) do
			places.clear(place, at(32850, 32333, 12))
			places.put(STONE, place)
		end
		for _, row in ipairs(WALLS) do
			light(row)
		end
	end
end

local sixteen = {}
for unique_id = 2050, 2065 do
	sixteen[#sixteen + 1] = unique_id
end

on.use({
	unique_id = sixteen,
	run = function(use)
		if use.item:type() ~= places.LEVER then
			return false
		end
		local player, number = use.player, use.item:unique_id() - 2049
		local opens = number > #ORDER
		if opens and #flipped < #ORDER then
			player:say("The final lever won't budge... yet.")
			return
		elseif not opens and number ~= #flipped + 1 then
			return false
		end
		use.item:become(places.PULLED)
		flipped[#flipped + 1] = use.item:position()
		if forgetting then
			cancel(forgetting)
		end
		forgetting = after(LEVERS_LAST * 60 * 1000, forget, opens)
		if not opens then
			player:say(("You flipped the %s lever. Hurry up and find the next one!"):format(ORDER[number]), use.item:position())
			return
		end
		for _, place in ipairs(STONES) do
			places.take(STONE, place)
			world.effect(place, "explosion")
		end
	end,
})

--------------------------------------------------------- the ladders and the spa

-- While someone stands before the stone, a bridge leads over the lava to the
-- first of two levers.
local DRAWBRIDGE, BESIDE = at(32851, 32309, 11), at(32852, 32310, 11)
local BRIDGE_FLOOR, DIRT = 1771, { 4799, 4797 }

local function lower(place)
	if places.change(LAVA, BRIDGE_FLOOR, place) then
		for _, kind in ipairs(DIRT) do
			places.take(kind, place)
		end
	end
end

local function raise(place, aside)
	if places.find(BRIDGE_FLOOR, place) then
		places.clear(place, aside)
		places.change(BRIDGE_FLOOR, LAVA, place)
		for _, kind in ipairs(DIRT) do
			places.put(kind, place)
		end
	end
end

on.step_in({
	action_id = 4002,
	run = function(step)
		if step.creature:is_player() then
			lower(DRAWBRIDGE)
		end
	end,
})
on.step_out({
	action_id = 4002,
	run = function(step)
		if #world.tile(step.position):creatures() == 0 then
			raise(DRAWBRIDGE, BESIDE)
		end
	end,
})

-- The first lever clears the way to the second, which lays a bridge to the
-- hole. ASSUMED(15.40): how long they last; nobody is shut in there.
local NORTH_WAY = world.region({ areas = { { 32854, 32299, 32868, 32316, 11 } } })
local STALAGMITES, NORTH_BRIDGE = 389, at(32861, 32305, 11)
timed({
	unique_id = 3302,
	minutes = 15,
	region = NORTH_WAY,
	open = function()
		places.take(STALAGMITES, at(32860, 32313, 11))
	end,
	shut = function()
		places.put(STALAGMITES, at(32860, 32313, 11))
	end,
})
timed({
	unique_id = 3301,
	minutes = 15,
	region = NORTH_WAY,
	open = function()
		lower(NORTH_BRIDGE)
	end,
	shut = function()
		raise(NORTH_BRIDGE, NORTH_BRIDGE:offset(0, 1))
	end,
})

-- A tile in the spa brings a ladder where the others wait.
local LADDER, LADDER_AT, TILE, TILE_DOWN = 5542, at(32854, 32321, 11), 431, 430
on.step_in({
	unique_id = 2002,
	run = function(step)
		if step.creature:is_player() then
			places.put(LADDER, LADDER_AT)
			step.creature:say(RUMBLING)
			step.item:become(TILE_DOWN)
		end
	end,
})
on.step_out({
	unique_id = 2002,
	run = function(step)
		if #world.tile(step.position):creatures() == 0 and places.take(LADDER, LADDER_AT) then
			step.creature:say(RUMBLING)
			step.item:become(TILE)
		end
	end,
})

------------------------------------------------------------------------ the maze

-- By mark, where each tile of the maze leads.
local MAZE = {
	[28810] = at(32838, 32304, 9), [28811] = at(32839, 32320, 9), [28812] = at(32844, 32310, 9),
	[28813] = at(32847, 32307, 9), [28814] = at(32856, 32306, 9), [28815] = at(32827, 32308, 9),
	[28816] = at(32840, 32317, 9), [28817] = at(32855, 32296, 9), [28818] = at(32857, 32307, 9),
	[28819] = at(32856, 32289, 9), [28820] = at(32843, 32313, 9), [28821] = at(32861, 32320, 9),
	[28822] = at(32841, 32323, 9), [28823] = at(32847, 32287, 9), [28824] = at(32854, 32323, 9),
	[28825] = at(32855, 32304, 9), [28826] = at(32841, 32323, 9), [28827] = at(32861, 32317, 9),
	[28828] = at(32827, 32314, 9), [28829] = at(32858, 32296, 9), [28830] = at(32861, 32301, 9),
	[28831] = at(32855, 32321, 9), [28832] = at(32855, 32320, 9), [28833] = at(32855, 32318, 9),
	[28834] = at(32855, 32319, 9),
}
for mark, to in pairs(MAZE) do
	passages.open({ action_id = mark, to = to })
end

local MAZE_STONE = at(32852, 32319, 9)
timed({
	action_id = 50160,
	minutes = 10,
	open = function()
		places.take(STONE, MAZE_STONE)
	end,
	shut = function()
		places.clear(MAZE_STONE, MAZE_STONE:offset(-1, 0))
		places.put(STONE, MAZE_STONE)
	end,
})

-- Past the maze a lever takes a stone away, and who goes on from the ladder
-- brings it back.
local PASS, PASS_LEVER = at(32849, 32282, 10), at(32850, 32268, 10)
on.use({
	unique_id = 3300,
	run = function(use)
		if use.item:type() == places.LEVER and places.take(STONE, PASS) then
			world.effect(PASS, "explosion")
			use.item:become(places.PULLED)
		end
	end,
})
on.step_in({
	action_id = 4001,
	run = function(step)
		if step.creature:is_player() and not places.find(STONE, PASS)
			and places.change(places.PULLED, places.LEVER, PASS_LEVER) then
			places.clear(PASS, PASS:offset(1, 0))
			places.put(STONE, PASS)
			step.creature:say(RUMBLING)
		end
	end,
})

-- The point of no return: the floor gives way.
on.step_in({
	action_id = 7799,
	run = function(step)
		if step.creature:is_player() then
			local below = step.position:offset(0, 0, 1)
			step.creature:teleport(below)
			world.effect(below, "fire attack")
		end
	end,
})

-- The room on fire: one falls in at a time, and a stone keeps the others back
-- for a while or until the lever below is used.
local BLOCK, BLOCK_AT, BLOCK_FOR = 1772, at(32826, 32274, 11), 10
local function unblock()
	if places.take(BLOCK, BLOCK_AT) then
		world.effect(BLOCK_AT, "poff")
	end
end
on.step_in({
	unique_id = 3303,
	run = function(step)
		if step.creature:is_player() then
			local below = at(32826, 32273, 12)
			step.creature:teleport(below)
			world.effect(below, "explosion")
			places.clear(BLOCK_AT, BLOCK_AT:offset(0, 1))
			places.put(BLOCK, BLOCK_AT)
			after(BLOCK_FOR * 1000, unblock)
		end
	end,
})
on.use({
	unique_id = 3304,
	run = function(use)
		use.item:become(use.item:type() == places.LEVER and places.PULLED or places.LEVER)
		unblock()
	end,
})

------------------------------------------------------------------- the main room

-- Who comes this far may take the shortcuts from then on.
for mark, shortcut in pairs({ [8816] = "ShortcutHubDoor", [8817] = "ShortcutLeverDoor" }) do
	on.step_in({
		action_id = mark,
		run = function(step)
			if step.creature:is_player() and step.creature:quest(PITS .. shortcut) ~= 1 then
				step.creature:set_quest(PITS .. shortcut, 1)
			end
		end,
	})
end

-- The bureaucrats let who has all the forms in to Pumin.
local PUMIN, PERMITTED = PITS .. "ThronePumin", 9
passages.open({
	action_id = 50087,
	to = at(32786, 32308, 15),
	may = function(player)
		return player:quest(PUMIN) >= PERMITTED, "To enter Pumin's domain you must gain permission from the bureaucrats."
	end,
})

-- The thrones: the first touch gives some of the spirit, and after that they
-- throw one out. `barrier` is the one that asks for it, on the way to the reward.
local THRONES = {
	{ name = "Infernatil", throne = 2080, barrier = 2090, effect = "fire area", out = at(32909, 32211, 15) },
	{ name = "Tafariel", throne = 2081, barrier = 2091, effect = "death area", out = at(32761, 32243, 15) },
	{ name = "Verminor", throne = 2082, barrier = 2092, effect = "poison area", out = at(32840, 32327, 15) },
	{ name = "Apocalypse", throne = 2083, barrier = 2093, effect = "explosion", out = at(32875, 32267, 15) },
	{ name = "Bazir", throne = 2084, barrier = 2094, effect = "green magic", out = at(32745, 32385, 15) },
	{ name = "Ashfalor", throne = 2085, barrier = 2095, effect = "fire area", out = at(32839, 32310, 15) },
	{ name = "Pumin", throne = 2086, barrier = 2096, effect = "death area", out = at(32785, 32279, 15) },
}

for _, lord in ipairs(THRONES) do
	local mark = PITS .. "Throne" .. lord.name
	-- For Pumin the same mark counts the forms.
	local before = lord.name == "Pumin" and PERMITTED or 0
	on.step_in({
		unique_id = lord.throne,
		run = function(step)
			local player = step.creature
			if not player:is_player() then
				return
			elseif math.max(player:quest(mark), 0) == before then
				player:set_quest(mark, before + 1)
				player:set_quest(PITS .. "ShortcutHubDoor", 1)
				world.effect(step.position, lord.effect)
				player:say(("You have touched %s's throne and absorbed some of his spirit."):format(lord.name))
			else
				player:teleport(lord.out)
				world.effect(lord.out, "death area")
				player:say("Begone!")
			end
		end,
	})
	on.step_in({
		unique_id = lord.barrier,
		run = function(step)
			local player = step.creature
			if player:is_player() and player:quest(mark) <= before then
				player:teleport(step.from)
				player:say("You've not absorbed energy from this throne.")
			end
		end,
	})
end

------------------------------------------------------ the thrones of fire and deceit

-- Infernatil: a lever beneath the flames turns lava into floor, and back.
local FLOOR = 410
on.use({
	unique_id = 50106,
	run = function(use)
		local opens = use.item:type() == places.LEVER
		for _, place in ipairs(world.between(at(32912, 32209, 15), at(32913, 32210, 15))) do
			if not opens then
				places.clear(place, at(32912, 32211, 15))
			end
			if places.change(opens and LAVA or FLOOR, opens and FLOOR or LAVA, place) then
				world.effect(place, SMOKE)
			end
		end
		use.item:become(opens and places.PULLED or places.LEVER)
	end,
})

-- Bazir: in the maze only one lever is right. It opens the way out, and the
-- others take whoever pulls them back to the beginning. ASSUMED(15.40): how
-- long they stay pulled.
local FORCEFIELD, WAY_OUT = 1949, at(32816, 32345, 13)
on.step_in({
	position = WAY_OUT,
	run = function(step)
		if step.creature:is_player() and places.find(FORCEFIELD, WAY_OUT) then
			step.creature:teleport(at(32767, 32366, 15))
			world.effect(step.creature:position(), "teleport")
		end
	end,
})
on.startup(function()
	places.take(FORCEFIELD, WAY_OUT)
end)
timed({
	unique_id = 50105,
	minutes = 10,
	open = function()
		places.put(FORCEFIELD, WAY_OUT)
		world.effect(WAY_OUT, "teleport")
	end,
	shut = function()
		places.take(FORCEFIELD, WAY_OUT)
	end,
})

local wrong = {}
for unique_id = 50095, 50104 do
	wrong[#wrong + 1] = unique_id
end
timed({
	unique_id = wrong,
	minutes = 10,
	open = function(player)
		local start = at(32806, 32328, 15)
		player:teleport(start)
		world.effect(start, "teleport")
	end,
	shut = function() end,
})

-- Beyond the maze the floor leads on, and off, by itself.
for mark, to in pairs({
	[16772] = at(32754, 32365, 15),
	[16773] = at(32725, 32381, 15),
	[16774] = at(32827, 32241, 12),
	[50082] = at(32745, 32394, 14),
	[50083] = at(32745, 32394, 14),
}) do
	passages.open({ action_id = mark, to = to, effect = false })
end

-- A tapestry hides the mirror. It falls back as someone goes through.
local TAPESTRY, MIRROR_AT = 6433, at(32739, 32392, 14)
on.use({
	action_id = 39511,
	run = function(use)
		use.item:move_to(MIRROR_AT:offset(0, -1))
	end,
})
on.use({
	action_id = 39512,
	run = function(use)
		local tapestry = places.find(TAPESTRY, MIRROR_AT:offset(0, -1))
		if tapestry then
			tapestry:move_to(MIRROR_AT)
		end
		local throne = at(32712, 32392, 13)
		use.player:teleport(throne)
		world.effect(throne, "teleport")
		use.player:say("Beauty has to be rewarded! Muahahaha!")
	end,
})

--------------------------------------------------------------------- the servants

-- From time to time one of the servants of the Ruthless Seven is home.
local SERVANTS, HOURS = {
	{ "Massacre", at(32876, 32270, 15) },
	{ "Dracola", at(32837, 32309, 15) },
	{ "The Imperor", at(32907, 32215, 15) },
	{ "Mr. Punish", at(32763, 32243, 15) },
	{ "Countess Sorrow", at(32802, 32333, 15) },
	{ "The Plasmother", at(32845, 32332, 15) },
	{ "The Handmaiden", at(32785, 32290, 15) },
}, 13
on.every(HOURS * 60 * 60, function()
	local servant = SERVANTS[math.random(#SERVANTS)]
	if #world.creatures_named(servant[1]) == 0 then
		world.monster(servant[1], servant[2])
	end
end)
