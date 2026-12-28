-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Forgotten Knowledge: the portals of Albinius and the way from each of them
-- to its boss. The fights are in `../fights/forgotten_knowledge.lua`.
-- ASSUMED(15.40): what happens is as players tell on TibiaWiki; the words that
-- nobody tells come from Canary.
local passages, places, hunts = include("quests/passages"), include("quests/places"), include("quests/hunts")

local at = world.position
local MINUTE = 60 * 1000
local KNOWLEDGE = "U11_02.ForgottenKnowledge."

local function has(player, quest, least)
	return player:quest(KNOWLEDGE .. quest) >= (least or 1)
end

local function may_fight(player, boss)
	return player:boss_wait_left(boss) <= 0, "You have to wait to challenge this enemy again!"
end

------------------------------------------------------- the portals of Albinius

local KILLED = {
	"LadyTenebrisKilled", "LloydKilled", "ThornKnightKilled", "DragonkingKilled", "HorrorKilled", "TimeGuardianKilled",
}
local PORTALS = {
	-- [type] = { where it leads, what it asks for, what is seen }
	[25047] = { at(32807, 31657, 8), "AccessDeath", "death area" }, [25048] = { at(32325, 32089, 7), "AccessDeath", "death area" },
	[25049] = { at(32637, 32256, 7), "AccessEarth", "small plants" }, [25050] = { at(32331, 32089, 7), "AccessEarth", "small plants" },
	[25051] = { at(32786, 32820, 13), "AccessViolet", "purple energy" },
	[25052] = { at(32328, 32089, 7), "AccessViolet", "purple energy" },
	[25053] = { at(33341, 31168, 7), "AccessFire", "fire area" }, [25054] = { at(32334, 32089, 7), "AccessFire", "fire area" },
	[25055] = { at(32780, 32686, 14), "AccessGolden", "yellow energy" },
	[25056] = { at(32340, 32089, 7), "AccessGolden", "yellow energy" },
	[25057] = { at(32207, 31036, 10), "AccessIce", "ice attack" }, [25058] = { at(32337, 32089, 7), "AccessIce", "ice attack" },
	-- The gate to the last of them, for whoever defeated the other six.
	[10840] = { at(32907, 32848, 13), "AccessLast", "energy hit" }, [10842] = { at(32332, 32092, 7), "AccessLast", "energy hit" },
}

on.step_in({
	action_id = 24873,
	run = function(step)
		local player, portal = step.creature, PORTALS[step.item:type()]
		if not player:is_player() or not portal then
			return
		end
		if portal[2] == "AccessLast" and not has(player, "AccessLast") then
			local all = true
			for _, quest in ipairs(KILLED) do
				all = all and has(player, quest)
			end
			if all then
				player:set_quest(KNOWLEDGE .. "AccessLast", 1)
			end
		end
		if has(player, portal[2]) then
			world.effect(step.position, portal[3])
			player:teleport(portal[1])
		else
			player:teleport(step.from)
			player:message("You don't have the permission to use this portal.")
		end
		world.effect(player:position(), "teleport")
	end,
})

-- What leads to the lever of each boss.
for unique, way in pairs({
	[1067] = { at(32903, 31630, 14), "Lady Tenebris" }, [1068] = { at(32658, 32885, 14), "The Enraged Thorn Knight" },
	[1069] = { at(33391, 31184, 10), "Soul of Dragonking Zyrtarch" },
	[1070] = { at(32302, 31095, 14), "Melting Frozen Horror" }, [1071] = { at(33026, 31663, 14), "The Time Guardian" },
	[1072] = { at(32019, 32851, 14), "The Last Lore Keeper" },
}) do
	passages.open({
		unique_id = unique, to = way[1],
		may = function(player)
			if unique == 1070 and not has(player, "BabyDragon") then
				return false, "You not have permission to use this teleport!"
			end
			return may_fight(player, way[2])
		end,
	})
end

-- What the dragon mother and the strange chalice allow.
for action, way in pairs({
	[26667] = { at(32273, 31053, 13), "AccessMachine", "teleport" },
	[26668] = { at(33411, 31082, 10), "AccessLavaTeleport", "fire area" },
}) do
	passages.open({
		action_id = action, to = way[1], effect = way[3],
		may = function(player) return has(player, way[2]), "You haven't permission to use this teleport." end,
	})
end

on.step_in({
	type = 23735, -- a cave entrance
	run = function(step)
		local to = step.position.z == 5 and at(33515, 31103, 8) or step.position.z == 8 and at(33334, 31151, 5)
		if step.creature:is_player() and to then
			step.creature:teleport(to)
		end
	end,
})

-------------------------------------------------- death: the house of the lantern

local PICTURE, KEY, NOTE = 23732, 23733, 23731
local TARNISHED, LANTERN = 23734, 23738 -- the ghostsilver lantern, dark and lit
local MASONRY = at(32891, 31619, 10)

on.use({
	type = PICTURE,
	run = function(use)
		if has(use.player, "GirlPicture") then
			return false
		end
		use.player:set_quest(KNOWLEDGE .. "GirlPicture", 1)
		use.player:message("Seems that an old silver key appears in the drawer.")
	end,
})

on.use({
	action_id = 24875, -- the old desk
	run = function(use)
		local player = use.player
		local function find(kind, quest, text)
			if player:give(kind, 1) then
				player:set_quest(KNOWLEDGE .. quest, 1)
				player:message(text)
			else
				player:refuse("You have no room for what is in the drawer.")
			end
		end
		if has(player, "SilverKey") then
			player:message("You already got an old silver key.")
		elseif has(player, "GirlPicture") then
			find(KEY, "SilverKey", "You find an old silver key inside of the drawer.")
		elseif has(player, "OldDesk") then
			player:message("You already got an old note.")
		else
			find(NOTE, "OldDesk", "As you open the drawer a ghostly apparition shortly appears hovering over the desk. "
				.. "You find an old note inside of the drawer.")
		end
	end,
})

on.use({
	type = TARNISHED,
	run = function(use)
		local player = use.player
		local here, text = player:position(), "As you start polishing the lantern it begins to glow in an otherworldly light."
		if here.z == MASONRY.z and here:distance(MASONRY) < 2 then
			text = "In the light of the ghostsilver lantern you discover an otherwise invisible door. "
				.. (player:carries(KEY) >= 1 and "As you have the fitting key you can pass." or "But you lack the key to open it.")
		end
		use.item:become(LANTERN)
		world.effect(here, "energy area")
		player:message(text)
	end,
})
on.use({ type = LANTERN, run = function(use) use.item:become(TARNISHED) end })

on.use({
	action_id = 24876,
	run = function(use)
		local player = use.player
		if player:carries(LANTERN) < 1 then
			return false
		elseif not has(player, "SilverKey") or player:carries(KEY) < 1 then
			player:message("You don't have the fitting key.")
			return
		end
		player:teleport(at(32924, 31637, 14))
	end,
})
on.use({ action_id = 24877, run = function(use) use.player:teleport(MASONRY:offset(0, 1)) end })

------------------------------------------------ energy: the chamber of replicas

-- Each lever makes the iron servants turn into those of its kind for a while.
-- After five of each fell, the gate to Lloyd opens.
local IRON = "Iron Servant Replica"
local ACTIVE_FOR, NEEDED, TURNS, LOOKS_EVERY = 10 * MINUTE, 5, 70, 15 * 1000 -- the third is a chance in 100
local GATE, GATE_AT = 10840, at(32815, 32870, 13)
local LEVER, LEVER_PULLED = 9125, 9126
local dungeon = world.region({ areas = { { 32752, 32811, 32878, 32937, 13 } } })
local kinds = {
	[26663] = { name = "Diamond Servant Replica", what = "diamond", count = "DiamondServantCounter" },
	[26664] = { name = "Golden Servant Replica", what = "golden", count = "GoldenServantCounter" },
}
local seen, looking = {}, false

local function active_ones()
	local active = {}
	for _, kind in pairs(kinds) do
		if kind.active then
			active[#active + 1] = kind
		end
	end
	return active
end

local function turn_servants()
	local active = active_ones()
	if #active == 0 then
		looking, seen = false, {}
		return
	end
	for _, servant in ipairs(dungeon:monsters(IRON)) do
		if not seen[servant:number()] then
			seen[servant:number()] = true
			if math.random(100) <= TURNS then
				servant:become(active[math.random(#active)].name)
			end
		end
	end
	after(LOOKS_EVERY, turn_servants)
end

local function rest(kind, lever)
	kind.active = false
	places.change(LEVER_PULLED, LEVER, lever)
	for _, servant in ipairs(dungeon:monsters(kind.name)) do
		world.effect(servant:position(), "poff")
		servant:vanish()
	end
	if places.take(GATE, GATE_AT) then
		world.effect(GATE_AT, "poff")
	end
end

for action, kind in pairs(kinds) do
	on.use({
		action_id = action,
		run = function(use)
			local lever = use.item:position()
			if kind.active then
				use.player:message("Seems that the mechanism is still active.")
				return
			end
			kind.active, kind.fallen, seen = true, 0, {}
			use.item:become(LEVER_PULLED)
			use.player:say("*click*")
			use.player:message(("5 %s entities are consuming too much raw energy for the cosmic chamber to awaken, "
				.. "it will be put to rest again in 10 minutes."):format(kind.what))
			after(ACTIVE_FOR, function() rest(kind, lever) end)
			if not looking then
				looking = true
				turn_servants()
			end
		end,
	})
	on.death({
		monster = kind.name,
		run = function()
			if not kind.active then
				return
			end
			kind.fallen = kind.fallen + 1
			for _, other in pairs(kinds) do
				if not other.active or other.fallen < NEEDED then
					return
				end
			end
			places.put(GATE, GATE_AT)
		end,
	})
	hunts.each({
		monster = kind.name, party = true,
		run = function(player)
			local quest = KNOWLEDGE .. kind.count
			player:set_quest(quest, math.min(NEEDED, player:quest(quest) + 1))
		end,
	})
end

on.step_in({
	position = GATE_AT,
	run = function(step)
		local player = step.creature
		if not player:is_player() or not places.find(GATE, GATE_AT) then
			return
		end
		local may, reason = may_fight(player, "Lloyd")
		if may and (not has(player, "GoldenServantCounter", NEEDED) or not has(player, "DiamondServantCounter", NEEDED)) then
			may, reason = false, "Seems that you don't absorb enough energy to use this portal."
		end
		if may then
			player:teleport(at(32760, 32876, 14))
			world.effect(player:position(), "energy hit")
		else
			player:teleport(GATE_AT:offset(0, 2))
			player:message(reason)
			world.effect(player:position(), "teleport")
		end
	end,
})

------------------------------------------------------ earth: the desecrated glade

local PHIAL, SEEDS, CAGE, FULL_CAGE = 23810, 23811, 23812, 23813
local SOIL, SEEDLING, BIRCH = 23814, 23816, 23815
local POND = { 25135, 25136, 25137, 25138 }
local TREE_AT, WAY_IN, BEFORE_TREE = at(32737, 32116, 10), at(32736, 32117, 10), at(32737, 32117, 10)
local BARE, GREEN, BRANCHES_AT, FLAME = 6189, 3617, at(32737, 32114, 10), 775
local BIRCHES, PARROTS = 5, 3
local BIRCH_LIVES, GLADE_LIVES = 10 * MINUTE, MINUTE
local blooms = false

local function has_helped(player)
	return has(player, "PlantCounter", BIRCHES) and has(player, "BirdCounter", PARROTS)
end

local function add_one(player, quest, most)
	player:set_quest(KNOWLEDGE .. quest, math.min(most, player:quest(KNOWLEDGE .. quest) + 1))
end

on.use({
	type = POND,
	run = function(use)
		if has(use.player, "Phial") then
			return false
		elseif use.player:give(PHIAL, 1) then
			use.player:set_quest(KNOWLEDGE .. "Phial", 1)
			use.player:message("A phial of fresh pond water. It looks crystal clear and sparkles a little.")
		end
	end,
})
on.step_in({
	type = POND,
	run = function(step)
		local player = step.creature
		if player:is_player() then
			player:teleport(has(player, "Phial") and at(32722, 32242, 8) or at(32614, 32269, 7))
			world.effect(player:position(), "water splash")
		end
	end,
})

on.use({
	type = SEEDS,
	run = function(use)
		if not use.target or not use.target:is_item() or use.target:type() ~= SOIL or not use.item:remove(1) then
			return false
		end
		local place = use.at
		places.change(SOIL, SEEDLING, place)
		world.effect(place, "small plants")
		use.player:message("You planted some seeds into the soil.")
		after(BIRCH_LIVES, function()
			local _ = places.change(SEEDLING, SOIL, place) or places.change(BIRCH, SOIL, place)
		end)
	end,
})

local function wither()
	blooms = false
	places.change(GREEN, BARE, BRANCHES_AT)
	places.take(FLAME, WAY_IN)
	world.effect(WAY_IN, "poff")
end

on.use({
	type = PHIAL,
	run = function(use)
		local player, target = use.player, use.target
		if not target or not target:is_item() then
			return false
		elseif target:type() == SEEDLING then
			target:become(BIRCH)
			world.effect(use.at, "small plants")
			player:message("The birch grows as you pour the sparkling water from the phial over it.")
			add_one(player, "PlantCounter", BIRCHES)
			return
		elseif use.at ~= TREE_AT then
			return false
		elseif blooms then
			player:message("You cannot use the phial while the trees still have life and colour.")
			return
		elseif not has_helped(player) then
			player:message("Seems that you don't make grow enough trees or not free the parrots.")
			return
		end
		blooms = true
		for _, place in ipairs(world.between(TREE_AT:offset(-4, -4), TREE_AT:offset(4, 4))) do
			world.effect(place, "small plants")
		end
		places.change(BARE, GREEN, BRANCHES_AT)
		places.clear(WAY_IN, BEFORE_TREE)
		places.put(FLAME, WAY_IN)
		player:message("Suddenly the area brightens and everything around you starts to bloom and thrive with life "
			.. "and colour.")
		after(GLADE_LIVES, wither)
	end,
})

on.step_in({
	position = WAY_IN,
	run = function(step)
		local player = step.creature
		if not blooms or not player:is_player() then
			return
		elseif has_helped(player) then
			player:teleport(at(32720, 32927, 14))
			world.effect(player:position(), "small plants")
		else
			player:teleport(BEFORE_TREE)
			player:message("You don't help in anything to enter here.")
			world.effect(player:position(), "teleport")
		end
	end,
})

on.use({
	type = CAGE,
	run = function(use)
		local parrot = use.target
		if not parrot or not parrot:is_monster() or parrot:name():lower() ~= "cave parrot" then
			return false
		end
		world.effect(parrot:position(), "poff")
		parrot:vanish()
		use.item:become(FULL_CAGE)
		use.player:message("The cave parrot may be tough but he somehow couldn't resist this particular birdcage. "
			.. "Or maybe it was you...")
		world.effect(use.player:position(), "hearts")
	end,
})
on.use({
	type = FULL_CAGE,
	run = function(use)
		if use.player:position() ~= BEFORE_TREE then
			return false
		end
		use.item:become(CAGE)
		add_one(use.player, "BirdCounter", PARROTS)
		use.player:message("You open the cage and let the cave parrot roam free!")
		world.effect(BEFORE_TREE, "hearts")
	end,
})

------------------------------------------------------------ holy: the time machines

local MACHINES = {
	{ from = at(32870, 32723, 15), to = at(32870, 32724, 14) },
	{ from = at(32870, 32723, 14), to = at(32870, 32724, 15), boss = "The Time Guardian" },
	{ from = at(33453, 31029, 8), to = at(32430, 32167, 8) },
	{ from = at(32430, 32166, 8), to = at(33453, 31030, 8) },
}

on.use({
	type = 25096,
	run = function(use)
		local player = use.player
		for _, machine in ipairs(MACHINES) do
			if player:position() == machine.from then
				if machine.boss and player:boss_wait_left(machine.boss) > 0 then
					player:message("You have to wait a while before travel in time!")
					return
				end
				player:teleport(machine.to)
				world.effect(machine.to, "energy hit")
				player:message("The mechanism takes you back in time.")
				return
			end
		end
		return false
	end,
})
