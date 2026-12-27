-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What monsters call to their side.
-- How to write one: README.md in this folder.

local areas = include("areas")

monster_spell("bullwark summon", {
	area = areas.square1, effect = "hit area", summons = { monster = "Moohtant", most = 4 },
})

monster_spell("feroxa summon", {
	area = areas.burst6, effect = "teleport", says = "RISE MY SERVANTS! RISE!!",
	summons = { monster = "Werewolf", most = 10, near = 3 },
})

monster_spell("glooth anemone summon", {
	area = areas.square1, effect = "green magic", summons = { monster = "Glooth Blob", most = 1 },
})

monster_spell("hirintror summon", { summons = { monster = "Ice Golem", most = 2 } })
monster_spell("lisa summon", { summons = { monster = "Glooth Anemone", most = 4 } })
monster_spell("omrafir summon", { summons = { monster = "Flame Of Omrafir", most = 4, near = 2 } })

monster_spell("salamander trainer summon", {
	area = areas.circle1, effect = "red sound", summons = { monster = "Troll-trained Salamander", most = 1 },
})

monster_spell("the imperor summon", {
	area = areas.circle2, effect = "teleport", summons = { monster = "Diabolic Imp", most = 2 },
})

monster_spell("undead jester summon", {
	area = areas.circle4, effect = "red sound", summons = { monster = "Cave Rat", most = 4 },
})

monster_spell("white pale summon", {
	area = areas.circle4, effect = "groundshaker", summons = { monster = "Carrion Worm", most = 2 },
})

monster_spell("thorn summon", {
	effect = "red magic", summons = { monster = "Thorn Minion", count = 1, near = 3, free = true },
})

---------------------------------------------------- somewhere in the room of a boss

monster_spell("plagirath summon", {
	summons = {
		monster = "Disgusting Ooze", most = 4,
		within = { { x = 33163, y = 31497, z = 13 }, { x = 33180, y = 31506, z = 13 } },
	},
})

monster_spell("razzagorn summon", {
	summons = {
		monster = "Demon", count = 4, free = true,
		within = { { x = 33416, y = 32460, z = 14 }, { x = 33431, y = 32474, z = 14 } },
	},
})

local SHULGRAX = { { x = 33478, y = 32781, z = 13 }, { x = 33491, y = 32793, z = 13 } }

monster_spell("shulgrax summon", {
	summons = {
		{ monster = "Sin Devourer", count = 4, most = 8, within = SHULGRAX },
		{ monster = "Damned Soul", count = 4, most = 8, free = true, within = SHULGRAX },
	},
})

monster_spell("tenebris summon", {
	effect = "red magic",
	summons = {
		monster = "Shadow Fiend", count = 1, free = true, saying = "The shadow fiend revives!",
		within = { { x = 32906, y = 31594, z = 14 }, { x = 32918, y = 31604, z = 14 } },
	},
})

------------------------------------------------------------ Heart of Destruction

monster_spell("destruction summon", {
	wait = 15, summons = { monster = "Disruption", count = 1, most = 3, near = 1, free = true },
})

monster_spell("hunger summon", {
	wait = 15, summons = { monster = "Greed", count = 1, most = 3, near = 1, free = true },
})

monster_spell("rage summon", { summons = { monster = "Frenzy", count = 1, most = 3, near = 1, free = true } })

monster_spell("devourer summon", {
	summons = { monster = { "Greed", "Frenzy", "Disruption" }, count = 1, most = 3, near = 1, free = true },
})

------------------------------------------------------------- with rules of their own

local function count_near(at, reach, names)
	local count = 0
	for _, other in ipairs(world.around(at, reach)) do
		if names[other:name():lower()] then
			count = count + 1
		end
	end
	return count
end

-- As long as the fight goes on, it has more and more of them at once.
local MINION = "Minion of Gaz'haragoth"
local FIRST_MINIONS, MOST_MINIONS, ONE_MORE = 2, 7, 25 -- the last is a chance in 100
local fight = {}

monster_spell("gaz'haragoth summon", {
	cast = function(cast)
		local caster, at = cast.caster, cast.at
		if not fight.caster or fight.caster ~= caster:number() then
			fight = { caster = caster:number(), minions = FIRST_MINIONS }
		end
		local living = count_near(at, 20, { [MINION:lower()] = true })
		if living >= fight.minions then
			if living >= MOST_MINIONS or math.random(100) > ONE_MORE then
				return false
			end
			fight.minions = living + 1
		end
		for _ = living + 1, fight.minions do
			world.monster(MINION, at)
		end
		caster:say("Minions! Follow my call!")
		world.effect(at, "red sound")
	end,
})

monster_spell("the welter summon2", {
	cast = function(cast)
		if count_near(cast.at, 20, { egg = true, ["spawn of the welter"] = true }) < 10 then
			world.effect(cast.at, "green rings")
			world.monster("Egg", cast.at)
		end
	end,
})

-- Only who hurts it with poison or bleeding makes the souls come out.
monster_spell("soulcatcher summon", {
	cast = function(cast)
		if not (cast.caster:has_condition("poison") or cast.caster:has_condition("bleeding")) then
			return false
		end
		world.monster("Corrupted Soul", cast.at:offset(0, -1))
		world.effect(cast.at, "teleport")
	end,
})

local OF_TIME = { ["the freezing time guardian"] = "Lost Time", ["the blazing time guardian"] = "Time Waster" }

monster_spell("time guardian lost time", {
	cast = function(cast)
		local monster = OF_TIME[cast.caster:name():lower()]
		if monster and cast.at.z == 15 then
			world.monster(monster, cast.at:offset(math.random(-2, 2), math.random(-2, 2)))
		end
	end,
})

local GENERATORS = {
	{ x = 33708, y = 32042, z = 15 }, { x = 33714, y = 32042, z = 15 },
	{ x = 33708, y = 32051, z = 15 }, { x = 33714, y = 32051, z = 15 },
}

monster_spell("generator", {
	cast = function()
		local generator = world.monster("Glooth-Generator", GENERATORS[math.random(#GENERATORS)])
		if generator then
			generator:roar("THE GLOOTH GENERATOR CHARGES UP FOR A LETHAL EXPLOSION!")
		end
	end,
})

monster_spell("glooth-generator summon", {
	cast = function(cast)
		local generator = cast.caster
		after(14000, function()
			if generator:exists() then
				world.monster("Energy Pulse", generator:position())
				generator:roar("The fully charged generator explodes in a blast!")
				generator:vanish()
			end
		end)
	end,
})
