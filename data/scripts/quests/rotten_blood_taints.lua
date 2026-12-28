-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What Bakragore's Taints do in the places of the Rotten Blood, one after the
-- other: monsters change places with a player, a Bloodjaw rises from those that
-- fall, roots and one more element come from every side, and damage is worse
-- (in the library). In exchange monsters leave more, and the four bosses may
-- leave a bag you covet and their essence.
local bakragore = include("quests/bakragore")

local BAG = 43895
local MONSTERS = {
	"Bloated Man-Maggot", "Mycobiontic Beetle", "Oozing Corpus", "Sopping Corpus", -- Jaded Roots
	"Meandering Mushroom", "Oozing Carcass", "Rotten Man-Maggot", "Sopping Carcass", -- Putrefactory
	"Converter", "Darklight Construct", "Darklight Emitter", "Wandering Pillar", -- Gloom Pillars
	"Darklight Matter", "Darklight Source", "Darklight Striker", "Walking Pillar", -- Darklight Core
}
local is_one = {}
for _, name in ipairs(MONSTERS) do
	is_one[name] = true
end

----------------------------------------- the first: they change places

local SWAPS, SWAPS_WITH_FINAL = 6, 9 -- percent

bakragore:leaps({
	chance = function(player)
		local level, final = bakragore:feels(player)
		return level < 1 and 0 or final and SWAPS_WITH_FINAL or SWAPS
	end,
	may = function(monster, place) return is_one[monster:name()] or place.room_of and monster:name() == "Elder Bloodjaw" end,
	effect = function() return "orange teleport" end,
	only_on_player = true,
	run = function(monster, at, place, player)
		local there = monster:position()
		if player:position() == at and place.region:contains(there) then
			player:teleport(there)
			monster:teleport(at)
			world.effect(at, "teleport")
			world.effect(there, "teleport")
		end
	end,
})

------------------------------ the second: a Bloodjaw rises, and the hearts

local RISES, RISES_WITH_FINAL = 6.25, 9.375 -- percent
-- ASSUMED(15.40): that hearts come only with taints is known, how often is not.
local HEART = 0.2 -- percent, for each taint

on.death({
	monster = MONSTERS,
	run = function(event)
		local by = event.killer or event.worst
		by = by and (by:master() or by)
		local place = by and by:is_player() and bakragore:place_of(by)
		if not place or place.room_of then
			return
		end
		local level, final = bakragore:feels(by)
		local at = event.creature:position()
		if level >= 2 and math.random() * 100 < (final and RISES_WITH_FINAL or RISES) then
			after(100, function()
				world.monster("Bloodjaw", at)
				world.effect(at, "blood")
			end)
		end
		if event.corpse and math.random() * 100 < HEART * (level + (final and 1 or 0)) then
			event.corpse:put_inside(place.heart, 1)
		end
	end,
})

-------------------------------------- the third: roots, fear and an element

-- ASSUMED(15.40): the guides only say that monsters "may" do each of these.
-- Percent, for each monster near and every two seconds.
local ROOTS, SCARES, BURNS = 3, 2, 5
local LASTS, SPARED = 3, 10 -- seconds
local NEAR = 6 -- tiles
local HURTS = { 800, 1200 }
local spared = {} -- by number of the player

local function holds(player, final)
	if spared[player:number()] then
		return
	end
	local ill = math.random(100) <= ROOTS and "roots" or final and math.random(100) <= SCARES and "fear"
	if ill then
		local number = player:number()
		spared[number] = true
		after(SPARED * 1000, function() spared[number] = nil end)
		player:afflict(ill, LASTS)
		world.effect(player:position(), ill == "roots" and "roots" or "ghost smoke")
	end
end

bakragore:every(2, function(place, players)
	for _, player in ipairs(players) do
		local level, final = bakragore:feels(player)
		if level >= 3 then
			for _, monster in ipairs(world.around(player:position(), NEAR)) do
				if monster:is_monster() and not monster:master() and player:health() > 0 then
					holds(player, final)
					if math.random(100) <= BURNS then
						player:wound({ element = place.element, from = HURTS[1], to = HURTS[2], effect = place.effect })
					end
				end
			end
		end
	end
end)

---------------------------------------------------------- what bosses leave

-- ASSUMED(15.40): nobody was told these chances, only that they grow with the
-- taints: how many times likelier each makes the bag, and in percent the
-- essence, which asks for the final one.
local BAG_EACH, ESSENCE, ESSENCE_EACH = 0.1, 5, 2.5
local essences = { Murcion = 43501, Ichgahal = 43502, Vemiath = 43503, Chagorz = 43504 }

local function fight_of(name)
	return bakragore:room_of(name).fight or { level = 0 }
end

on.spoils({
	monster = bakragore.bosses,
	odds = function(_, name)
		local fight = fight_of(name)
		return { [BAG] = 1 + BAG_EACH * (fight.level + (fight.final and 1 or 0)) }
	end,
	run = function(player, name)
		local fight = fight_of(name)
		if fight.final and math.random() * 100 < ESSENCE + ESSENCE_EACH * fight.level then
			player:give_reward(essences[name], 1)
		end
	end,
})

-- The first bag comes sooner, and then each time without one makes it likelier.
-- ASSUMED(15.40): by how much.
local FIRST_BAG, WITHOUT_EACH = 5, 0.1
local WITHOUT = "rotten_blood.without_bag"

-- With a burden, some of the things of blood come by themselves, and some of
-- them are of the grand kind, that nothing else leaves.
-- ASSUMED(15.40): how often.
local BLOOD, GRAND = 1, 25 -- percent for each essence that was given; percent of those
local plain = { 43864, 43866, 43868, 43870, 43872, 43874, 43876, 43877, 43879, 43881, 43882, 43884, 43885, 43887 }
local grand = { 43865, 43867, 43869, 43871, 43873, 43875, 43878, 43880, 43883, 43886 }

on.spoils({
	monster = "Bakragore",
	times = function(name)
		local burden = fight_of(name).burden
		return 1 + (burden and burden.loot or 0) / 100
	end,
	odds = function(player)
		return { [BAG] = 1 + WITHOUT_EACH * (player:data(WITHOUT) or FIRST_BAG) }
	end,
	run = function(player, name, items)
		local found = false
		for _, kind in ipairs(items or {}) do
			found = found or kind == BAG
		end
		player:set_data(WITHOUT, found and 0 or (player:data(WITHOUT) or FIRST_BAG) + 1)
		local burden = fight_of(name).burden
		if burden and math.random() * 100 < BLOOD * burden.stage then
			local list = math.random(100) <= GRAND and grand or plain
			player:give_reward(list[math.random(#list)], 1)
		end
	end,
})
