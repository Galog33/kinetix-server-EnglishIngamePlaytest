-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Spells with rules of their own, nearly all of one boss.
-- How to write one: README.md in this folder.

local areas = include("areas")

-------------------------------------------------------------------- magic walls

local WALLS = {
	[2128] = true, [10181] = true, -- magic wall, and that where nobody fights
	[2130] = true, [10182] = true, -- wild growth, the same
}

-- Breaks those near a place, or only the first.
local function break_walls(at, reach, only_one)
	for x = -reach, reach do
		for y = -reach, reach do
			local tile = world.tile(at:offset(x, y))
			local wall = tile and tile:top_item()
			if wall and WALLS[wall:type()] then
				wall:remove()
				world.effect(tile.position, "poff")
				if only_one then
					return
				end
			end
		end
	end
end

monster_spell("anomaly break", {
	cast = function(cast)
		break_walls(cast.at, 1)
	end,
})

monster_spell("destroy magic walls", {
	cast = function(cast)
		break_walls(cast.at, 2, true)
	end,
})

---------------------------------------------------------------------- blowing up

monster_spell("energy pulse explosion", {
	area = areas.burst6, element = "energy", effect = "energy area", vanishes = true,
})

monster_spell("sapling explode", { area = areas.circle3, element = "fire", effect = "fire area", vanishes = true })

-- Where it blew up comes a demon, and its master heals.
monster_spell("eruption of destruction explosion", {
	area = areas.burst6, element = "fire", effect = "fire area", damage = { 4000, 6000 },
	vanishes = true,
	cast = function(cast)
		local caster = cast.caster
		after(7000, function()
			if not caster:exists() or caster:health() == 0 then
				return
			end
			local master = caster:master()
			if master then
				master:recover(math.random(20000, 30000))
			end
			local at = caster:position()
			cast:strike()
			world.monster("Demon", at)
		end)
	end,
})

------------------------------------------------------------------ Rotthing

-- ASSUMED(15.40): the numbers are of Canary, where they healed by mistake.
monster_spell("rotthingShaper", {
	area = {
		". . x . . . .",
		". . . . . . .",
		". . . . . . .",
		"x . + . . . x",
		". . . . . . .",
		". . . . . . .",
		". . . x . . .",
	},
	element = "earth", effect = "small plants", damage = { 700, 900 },
	also = {
		{
			area = {
				". . . x . . . . .",
				". . x . x . . . .",
				". . . x . . . . .",
				". x . . . . . x .",
				"x . x + . . x . x",
				". x . . . . . x .",
				". . . . x . . . .",
				". . . x x x . . .",
				". . . . x . . . .",
			},
			element = "physical", effect = "fire attack", damage = { 800, 1000 },
		},
	},
})

monster_spell("rotthingwave", {
	aim = "ahead", area = areas.beam[6], element = "holy", effect = "holy", damage = { 700, 900 },
	also = {
		{ area = areas.wave(1, 1, 1, 3, 3, 5), element = "physical", effect = "groundshaker", damage = { 800, 1200 } },
	},
})

------------------------------------------------------------- what is said before

monster_spell("gaz'haragoth death", {
	area = areas.burst6, element = "energy", effect = "purple energy", damage = 30000, delay = 5,
	shouts = {
		"Gaz'haragoth begins to channel DEATH AND DOOM into the area! RUN!", "Gaz'haragoth calls down: DEATH AND DOOM!",
	},
})

monster_spell("gaz'haragoth iceball", {
	area = areas.burst6, element = "ice", effect = "ice area", says = "Chill out!",
})

monster_spell("omrafir beam", {
	area = { "x", "x", "x", "x", "x", "x", "x", "x", "x", "+" },
	element = "fire", effect = "fire area", damage = { 7000, 10000 }, delay = 4, wait = 5,
	shouts = { "OMRAFIR INHALES DEEPLY!", "OMRAFIR BREATHES INFERNAL FIRE" },
})

monster_spell("soulwars fear", {
	aim = "target", effect = "blue ghost", frightens = 3,
	cast = function(cast)
		world.effect(cast.caster:position(), "ghost smoke")
		after(2000, function()
			cast:strike()
		end)
	end,
})

-- Everybody in the room is brought to its middle.
local TENEBRIS = { x = 32912, y = 31599, z = 14 }

monster_spell("tenebris ultimate", {
	area = areas.diamond(7), element = "death", effect = "death area", damage = { 2200, 2500 },
	cast = function(cast)
		local caster = cast.caster
		for _, other in ipairs(world.around(TENEBRIS, 12)) do
			if other:is_player() or other:name() == caster:name() then
				other:teleport(TENEBRIS)
			end
		end
		caster:hold(true)
		caster:roar("LADY TENEBRIS BEGINS TO CHANNEL A POWERFULL SPELL! TAKE COVER!")
		after(4000, function()
			if caster:exists() and caster:health() > 0 then
				caster:hold(false)
				cast:strike()
			end
		end)
	end,
})

--------------------------------------------------------------- one after another

local SPLASHES = {
	areas.circle1,
	{
		". x x x .",
		"x x . x x",
		"x . + . x",
		"x x . x x",
		". x x x .",
	},
	{
		". . . x x x . . .",
		". . x x x x x . .",
		". x x . . . x x .",
		"x x . . . . . x x",
		"x x . . + . . x x",
		"x x . . . . . x x",
		". x x . . . x x .",
		". . x x x x x . .",
		". . . x x x . . .",
	},
}

monster_spell("foamsplash", {
	element = "ice", effect = "water splash",
	cast = function(cast)
		for second, area in ipairs(SPLASHES) do
			after(second * 1000, function()
				cast:strike({ area = area })
			end)
		end
	end,
})

-- Who is caught looks like a plant, and ten seconds later it bursts.
monster_spell("plagirath bog", {
	aim = "target", area = areas.diamond(4), element = "earth", effect = "poison hit", missile = "poison", damage = 1500,
	cast = function(cast)
		local target = cast.target
		world.missile(cast.caster:position(), cast.at, "poison")
		world.effect(cast.at, "small plants")
		target:look_as(299, 10)
		after(10000, function()
			local far = target:exists() and cast.caster:exists() and cast.caster:position():distance(target:position())
			if far and far < 20 then
				cast:strike({ at = target:position() })
			end
		end)
	end,
})

-- The ground burns for five seconds: in one place, or in a cross.
local CROSS = { { 0, 0 }, { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 } }
local BURNS, AGONY_HITS, AGONY_PART = 5, 11, 0.02 -- seconds, times and part of the health each time

local function burn(at, seconds)
	local tile = world.tile(at)
	if not tile or tile:is_protected() then
		return
	end
	world.effect(at, "agony")
	for _, other in ipairs(tile:creatures()) do
		if other:is_player() and not other:has_condition("agony") and not other:is_unseen() then
			local each = math.max(1, math.floor(other:max_health() * AGONY_PART))
			other:suffer("agony", { every = 1, times = AGONY_HITS, each = each })
		end
	end
	if seconds > 1 then
		after(1000, burn, at, seconds - 1)
	end
end

monster_spell("darkfield", {
	aim = "target",
	cast = function(cast)
		for index = 1, math.random(2) == 1 and 1 or #CROSS do
			local at = cast.at:offset(CROSS[index][1], CROSS[index][2])
			local tile = world.tile(at)
			if tile and tile:is("ground") and not tile:is("opaque") then
				burn(at, BURNS)
			end
		end
	end,
})

-- Whoever stays around the target is held back, until it all blows up: the
-- nearer to the middle of it, the worse.
local MARROW_REACH, MARROW_DELAY = 6, 4000
local blast -- what the blow going on does

monster_spell("doctor marrow explosion", {
	aim = "target", area = areas.circle6, effect = "orange teleport",
	reached = function(caster, other)
		local amount = blast.amount / 2 ^ (blast.at:distance(other:position()) or 0)
		other:wound({ element = "earth", from = math.floor(amount) })
		if blast.critical then
			world.effect(other:position(), "critical hit")
		end
	end,
	cast = function(cast)
		local caster, at = cast.caster, cast.at
		cast.target:say("You are being targeted by Doctor Marrow's explosion!", nil, cast.target)
		local function sparks()
			if caster:exists() then
				world.effect(caster:position(), "orange spark")
				world.effect(at, "orange teleport")
			end
		end
		sparks()
		after(MARROW_DELAY / 2, sparks)
		for moment = 0, MARROW_DELAY, 400 do
			after(math.max(1, moment), function()
				for _, other in ipairs(world.around(at, MARROW_REACH)) do
					if other:is_player() then
						other:slow(0.94, 0.97, 0.5)
					end
				end
			end)
		end
		after(MARROW_DELAY, function()
			if caster:exists() then
				local critical = math.random(100) <= 10
				blast = { at = caster:position(), critical = critical, amount = math.random(3500, 7000) * (critical and 1.5 or 1) }
				cast:strike({ at = at })
			end
		end)
	end,
})

------------------------------------------------------------------------ going away

monster_spell("zamulosh tp", {
	cast = function(cast)
		world.effect(cast.at, "poff")
		cast.caster:teleport({ x = 33644, y = 32757, z = 11 })
		world.effect(cast.caster:position(), "teleport")
	end,
})

monster_spell("maxxenTeleport", {
	cast = function(cast)
		world.effect(cast.at, "poff")
		cast.caster:teleport({ x = math.random(33704, 33718), y = math.random(32040, 32053), z = 15 })
		world.effect(cast.caster:position(), "teleport")
	end,
})

monster_spell("zamulosh invisible", {
	cast = function()
		for _, other in ipairs(world.around({ x = 33644, y = 32757, z = 11 }, 10)) do
			if other:name():lower() == "zamulosh" then
				world.effect(other:position(), "teleport")
				other:hide(10)
			end
		end
	end,
})

-- It changes places with the capsule of bones below.
local BONES, BESIDE_BONES = { x = 33485, y = 32333, z = 14 }, { x = 33487, y = 32333, z = 14 }

monster_spell("ragiaz transform", {
	cast = function(cast)
		local capsule = world.tile(BONES) and world.tile(BONES):creatures()[1]
		if cast.at.z ~= 13 or not capsule then
			return false
		end
		world.effect(cast.at, 172)
		cast.caster:say("Ragiaz encase himself in bones to regenerate.")
		cast.caster:teleport(BESIDE_BONES)
		cast.caster:recover(1000)
		capsule:teleport(cast.at)
	end,
})

-- The guardian changes places with one of its other forms, which has the same
-- health, and comes back after a while. If the form is killed, so is it.
local FORMS = { ["the freezing time guardian"] = true, ["the blazing time guardian"] = true }
local away = {} -- guardians that are, by number

local function change_form(places)
	return function(cast)
		local guardian, there = cast.caster, places[math.random(#places)]
		local tile, number = world.tile(there), guardian:number()
		local form = tile and tile:creatures()[1]
		if cast.at.z ~= 14 or away[number] or not form or not FORMS[form:name():lower()] then
			return false
		end
		away[number] = true
		guardian:teleport(there)
		form:recover(guardian:health() - form:health())
		form:teleport(cast.at)
		after(30000, function()
			away[number] = nil
			if not guardian:exists() then
				return
			elseif not form:exists() or form:health() == 0 then
				guardian:vanish()
				return
			end
			local at = form:position()
			guardian:recover(form:health() - guardian:health())
			form:teleport(there)
			guardian:teleport(at)
		end)
	end
end

monster_spell("time guardian", {
	cast = change_form({ { x = 32980, y = 31664, z = 13 }, { x = 32975, y = 31664, z = 13 } }),
})

monster_spell("time guardiann", {
	cast = change_form({ { x = 32810, y = 32664, z = 14 }, { x = 32815, y = 32664, z = 14 } }),
})

------------------------------------------------------------------------ the ground

local VORTEX, FLOOR = 22894, 23049
local VORTEXES = {
	{ x = 32264, y = 31253, z = 14 }, { x = 32269, y = 31258, z = 14 }, { x = 32275, y = 31255, z = 14 },
	{ x = 32280, y = 31253, z = 14 }, { x = 32271, y = 31248, z = 14 }, { x = 32264, y = 31245, z = 14 },
	{ x = 32270, y = 31240, z = 14 }, { x = 32269, y = 31253, z = 14 }, { x = 32275, y = 31245, z = 14 },
	{ x = 32276, y = 31250, z = 14 }, { x = 32266, y = 31249, z = 14 },
}

monster_spell("charge vortex", {
	cast = function()
		local tile = world.tile(VORTEXES[math.random(#VORTEXES)])
		local ground = tile and tile:is("ground") and tile:items()[1]
		if ground then
			ground:become(VORTEX)
			after(10000, function()
				local vortex = tile:item(VORTEX)
				if vortex then
					vortex:become(FLOOR)
				end
			end)
		end
	end,
})

-- The room of Mazoran turns to lava for five seconds. What was there comes back
-- as it was; what players dropped is left alone.
local LAVA, HURTS, WALL = 21494, 34200, 1128 -- HURTS is the action of the step into it
local ROOM = { { x = 33572, y = 32679, z = 14 }, { x = 33598, y = 32701, z = 14 } }
local MOUNTAINS = { [1949] = true }
for kind = 4457, 4468 do
	MOUNTAINS[kind] = true
end
local is_burning = false

local function become_lava(tile)
	local items = tile:items()
	local ground = items[1]
	local was = { tile = tile, ground = ground:type(), action = ground:attribute("action_id"), items = {} }
	for index = #items, 2, -1 do
		local item = items[index]
		if not MOUNTAINS[item:type()] and not item:is_movable() then
			table.insert(was.items, 1, item:type())
			item:remove()
		end
	end
	ground:become(LAVA)
	tile:items()[1]:set_attribute("action_id", HURTS)
	return was
end

local function cool_down(was)
	local ground = was.tile:items()[1]
	ground:become(was.ground)
	was.tile:items()[1]:set_attribute("action_id", was.action)
	for _, kind in ipairs(was.items) do
		world.create(kind, 1, was.tile.position)
	end
end

monster_spell("mazoran fire", {
	summons = {
		monster = "Rage of Mazoran", most = 4,
		within = { { x = 33576, y = 32684, z = 14 }, { x = 33593, y = 32695, z = 14 } },
	},
	cast = function(cast)
		if is_burning then
			return false
		end
		is_burning = true
		cast.caster:roar("THE GROUND BEGINS TO HEAT UP RAPIDLY!")
		after(3000, function()
			is_burning = false
			if not cast.caster:exists() then
				return
			end
			cast:strike()
			local burnt = {}
			for x = ROOM[1].x, ROOM[2].x do
				for y = ROOM[1].y, ROOM[2].y do
					local tile = world.tile({ x = x, y = y, z = ROOM[1].z })
					if tile and tile:is("ground") and tile:types()[1] ~= WALL then
						burnt[#burnt + 1] = become_lava(tile)
					end
				end
			end
			is_burning = true
			after(5000, function()
				for _, was in ipairs(burnt) do
					cool_down(was)
				end
				is_burning = false
			end)
		end)
	end,
})

------------------------------------------------------------------- The Rookie Guard

local MISSION, CAUGHT = "U9_1.TheRookieGuard.Mission05", 4
local NEST, NET = { x = 32013, y = 32087, z = 10 }, 422

monster_spell("spider queen wrap", {
	aim = "target", effect = "poison hit", missile = "poison", slows = { by = { 0.3, 0.45 }, lasts = 30 },
	cast = function(cast)
		local player = cast.target
		if not player or not player:is_player() or not cast:strike() then
			return false
		end
		player:look_as(NET, 30)
		player:message("The spider queen caught you in her net and paralysed you!")
		player:set_quest(MISSION, CAUGHT)
		after(4500, function()
			if player:exists() then
				player:teleport(NEST)
			end
		end)
	end,
})
