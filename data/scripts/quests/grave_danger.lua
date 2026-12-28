-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Grave Danger: twelve graves to visit before the lich knights rise, and the
-- way through the Cobra Bastion. The fights are in `scripts/fights`:
-- `grave_danger.lua`, `king_zelos.lua` and `scarlett_etzel.lua`.
-- ASSUMED(15.40): how often the ugly monster comes and what it drops, as
-- Canary has them.
local passages = include("quests/passages")
local hunts = include("quests/hunts")
local at = world.position
local QUEST = "U12_20.GraveDanger."

------------------------------------------------------------------- the graves

local VISITED = 2 -- one that is still to be visited is at 1

-- Counts a grave, once.
local function visit(player, name)
	local grave = QUEST .. "Graves." .. name
	if player:quest(grave) >= VISITED then
		return false
	end
	player:set_quest(grave, VISITED)
	player:set_quest(QUEST .. "Graves.Progress", math.max(0, player:quest(QUEST .. "Graves.Progress")) + 1)
	return true
end

local SAFE = "This grave has now been sanctified and is safe!"
local TOO_LATE = "This grave is already defiled and the lich knight has left! There is nothing you can do here."
local GRAVES = {
	DarkCathedral = { at(32644, 32394, 8), SAFE },
	FemorHills = { at(32542, 31846, 6), TOO_LATE },
	Ankrahmun = { at(33376, 32806, 8), SAFE },
	Vengoth = { at(32959, 31534, 7), TOO_LATE },
	Orclands = { at(32776, 31817, 8), TOO_LATE },
	IceIslands = { at(32012, 31558, 7), TOO_LATE },
	Kilmaresh = { at(33813, 31624, 9), SAFE },
}

on.use({
	type = 31612,
	run = function(use)
		for name, grave in pairs(GRAVES) do
			if use.at == grave[1] then
				if visit(use.player, name) then
					world.effect(use.at, "holy area")
				end
				use.player:message(grave[2])
				return
			end
		end
		return false
	end,
})

-- The other five are where a lich knight fell.
for boss, row in pairs({
	["Earl Osam"] = { "EarlOsam", "Cormaya" },
	["Count Vlarkorth"] = { "CountVlarkorth", "Edron" },
	["Sir Baeloc"] = { "BaelocNictros", "Darashia" },
	["Duke Krule"] = { "DukeKrule", "Thais" },
	["Lord Azaram"] = { "LordAzaram", "Ghostlands" },
	["King Zelos"] = { "KingZelos" },
}) do
	hunts.each({
		monster = boss,
		run = function(player)
			player:set_quest(QUEST .. "Bosses." .. row[1] .. ".Killed", 1)
			if row[2] then
				visit(player, row[2])
			end
		end,
	})
end

-- To the levers, as each boss is called there.
for action_id, row in pairs({
	[14562] = { "Lord Azaram", at(33425, 31499, 13) },
	[14563] = { "Duke Krule", at(33456, 31499, 13) },
	[14564] = { "Sir Nictros", at(33428, 31406, 13) },
	[14565] = { "Earl Osam", at(33519, 31439, 13) },
	[14566] = { "Count Vlarkorth", at(33458, 31406, 13) },
	[14567] = { "King Zelos", at(33491, 31546, 13) },
}) do
	passages.open({
		action_id = action_id, to = row[2],
		may = function(player)
			local left = player:boss_wait_left(row[1])
			return left <= 0, ("You need to wait %s before facing %s again."):format(world.in_words(left), row[1])
		end,
	})
end

----------------------------------------------------------- the Cobra Bastion

local GAFFIR, CUSTODIAN = QUEST .. "GaffirKilled", QUEST .. "CustodianKilled"
local QUAID, SCARLETT = QUEST .. "QuaidKilled", QUEST .. "ScarlettKilled"
-- Whether the flames let someone pass: once for each time the Custodian falls.
local FLAMES = QUEST .. "FireWall"

for boss, quest in pairs({ Gaffir = GAFFIR, Custodian = CUSTODIAN, ["Guard Captain Quaid"] = QUAID, ["Scarlett Etzel"] = SCARLETT }) do
	hunts.each({
		monster = boss,
		run = function(player)
			player:set_quest(quest, 1)
			if quest == CUSTODIAN then
				player:set_quest(FLAMES, 1)
			elseif quest == SCARLETT then
				player:set_quest(QUEST .. "Cobra", 2)
				player:achieve("A Study in Scarlett")
			end
		end,
	})
end

-- The door to the Custodian, which takes from one side to the other.
on.use({
	position = at(33366, 32825, 8),
	run = function(use)
		local player = use.player
		if player:quest(GAFFIR) < 1 then
			player:message("The power of Gaffir won't let you pass this door!")
			return
		end
		player:teleport(at(player:position().x < 33366 and 33367 or 33365, 32825, 8))
	end,
})

-- The burning wall east of him.
local FLAMES_AT = 33386

on.step_in({
	position = world.between(at(FLAMES_AT, 32822, 8), at(FLAMES_AT, 32828, 8)),
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		end
		local goes_east = step.from.x < FLAMES_AT
		if goes_east and player:quest(FLAMES) < 1 then
			player:teleport(step.from)
		elseif goes_east then
			player:teleport(step.position:offset(1, 0))
			player:message("You pass the fire without taking any damage. It's now or never...")
		else
			player:teleport(step.position:offset(-1, 0))
			player:set_quest(FLAMES, 0)
		end
		world.effect(player:position(), "burning")
	end,
})

-- The fog before the den of Quaid.
on.step_in({
	type = 31733,
	run = function(step)
		local player = step.creature
		if player:is_player() and player:quest(CUSTODIAN) < 1 then
			player:teleport(at(33401, 32658, 3))
			player:message("With the power of the dark Custodian still holding away, the fog is keeping you from entering Quaid's den.")
		end
	end,
})

-- The iron wall before the room of Scarlett Etzel.
on.use({
	position = at(33395, 32667, 6),
	run = function(use)
		local player = use.player
		if player:quest(QUAID) < 1 then
			player:message("You are not allowed to use this yet.")
			return
		end
		player:teleport(at(33395, player:position().y <= 32666 and 32668 or 32666, 6))
	end,
})

-------------------------------------------------------------- the ugly monster

local UGLY_CHANCE, UGLY_STAYS, DROP_CHANCE = 5, 60 * 1000, 1
local FOOD = { 3577, 3582, 836, 3587, 3591, 3593, 3586, 3601 }
local RARE, RARE_CHANCE = { 30059, 30060, 30061 }, 3

for _, boss in ipairs({ "Gaffir", "Guard Captain Quaid" }) do
	on.death({
		monster = boss,
		run = function(event)
			local ugly = math.random(100) <= UGLY_CHANCE and world.monster("Ugly Monster", event.position)
			if not ugly then
				return
			end
			ugly:when("hurt", function(hurt)
				if math.random(100) <= DROP_CHANCE then
					local list = math.random(100) <= RARE_CHANCE and RARE or FOOD
					world.create(list[math.random(#list)], 1, hurt.creature:position())
				end
			end)
			after(UGLY_STAYS, function()
				if ugly:exists() then
					ugly:vanish()
				end
			end)
		end,
	})
end
