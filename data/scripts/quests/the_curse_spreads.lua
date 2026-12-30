-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The curse spreads: the notes of Milos, the cure against the were-sickness, the
-- ruins underneath Grimvale that open the Last Sanctum of Cormaya, the three
-- totems of the ley lines and the leaders of the were-beasts. How far one is, is
-- in `lib/quests/grimvale.lua`; the lairs are in `scripts/fights/grimvale.lua`.
local quests, places, hunts = include("tools/quests"), include("quests/places"), include("quests/hunts")
local grimvale, passages = include("quests/grimvale"), include("quests/passages")
local at, curse, stage = world.position, grimvale.the_curse, grimvale.spread

------------------------------------------------------------------- the notes

-- ASSUMED(15.40): which bookcases; players only tell on which floor.
local BOX, BOX_AT = 2473, at(33266, 31848, 8)

on.startup(function() places.put(BOX, BOX_AT) end)

for number, place in ipairs({ at(33268, 31830, 3), at(33268, 31830, 4), at(33267, 31833, 4), BOX_AT }) do
	on.use({
		position = place,
		run = function(use)
			local player = use.player
			if curse.at(player) ~= stage.NOTES or grimvale.has(player, "Notes", number) then
				return false
			end
			local given, reason = player:give(grimvale.NOTES[number])
			if not given then
				return player:refuse(reason)
			end
			grimvale.add(player, "Notes", number, #grimvale.NOTES)
			player:message(number == 4 and "You have found a hastily scribbled note." or "You have found a piece of parchment.")
		end,
	})
end

-------------------------------------------------------------------- the cure

-- One of each is enough; whoever has it takes no more.
local function gather(player, kind, told)
	if curse.at(player) ~= stage.BREW then
		return false
	elseif player:carries(kind) > 0 then
		return player:message("You have enough of it.") -- ASSUMED(15.40): the words
	end
	local given, reason = player:give(kind)
	if not given then
		return player:refuse(reason)
	end
	player:message(told)
end

on.use({
	type = 27459, -- shadow bite plant
	run = function(use) return gather(use.player, grimvale.BERRIES, "You pluck a tuft of shadow bite.") end,
})

-- ASSUMED(15.40): the words of both.
for _, ore in ipairs({
	{ rock = 27488, nuggets = 27444, told = "You mine some gold nuggets." },
	{ rock = 27489, nuggets = 27445, told = "You mine some silver nuggets." },
}) do
	quests.want("pick", {
		type = ore.rock,
		run = function(use) return gather(use.player, ore.nuggets, ore.told) end,
	})
end

-- Two floors below Milos.
local GRINDER, GRINDER_AT = 21573, at(33258, 31826, 5)

on.startup(function() places.put(GRINDER, GRINDER_AT) end)

local APPARATUS = { at(33267, 31830, 2), at(33268, 31830, 2), at(33269, 31830, 2) }

-- What goes on it, in this order.
for step, part in ipairs({
	{ grimvale.CRIMSON, "you create a distillate of the crimson nightshade. You can add the silver dust now." },
	{ grimvale.SILVER_DUST, "you add silver dust to the distillate. You can add the gold dust now." },
	{ grimvale.GOLD_DUST, "you add gold dust to the distillate. You can add the shadow bite berries now." },
	{ grimvale.BERRIES, "you add the shadow bite berries to the distillate. The cure is complete!" },
}) do
	quests.use_on(part[1], {
		position = APPARATUS,
		run = function(use)
			local player = use.player
			if curse.at(player) ~= stage.BREW then
				return false
			elseif grimvale.get(player, "Brew") ~= step - 1 then
				return player:message("This has to wait. Mind the order of the ingredients.") -- ASSUMED(15.40): the words
			end
			local last = step == 4
			if not player:exchange({ item = use.item, gives = last and { { grimvale.DISTILLATE, 1 } } or {} }) then
				return false
			end
			grimvale.set(player, "Brew", last and 0 or step)
			world.effect(use.at, "green smoke")
			player:message("With the aid of the alchemical devices " .. part[2])
		end,
	})
end

---------------------------------------------------------- the ruins of Grimvale

-- Five levers, each with a white tile south of it that goes one step further as
-- it is pulled. When they stand like a V, the next pull opens the way.
local WHITE, GREY, LEVERS, PULLED = 463, 429, 9125, 9126
local FIRST, ROWS, CHEVRON = at(33446, 31574, 11), 5, { 0, 1, 2, 1, 0 }
local RUINS = world.region({ areas = { { 33442, 31571, 33455, 31582, 11 } } })
local stands = { 0, 0, 0, 0, 0 }

local function paint(column, kind)
	local tile = world.tile(at(FIRST.x + column - 1, FIRST.y + stands[column], FIRST.z))
	if tile then
		tile:items()[1]:become(kind)
	end
end

local function move(column, row)
	paint(column, GREY)
	stands[column] = row
	paint(column, WHITE)
end

local function is_chevron()
	for column, row in ipairs(CHEVRON) do
		if stands[column] ~= row then
			return false
		end
	end
	return true
end

for column = 1, #CHEVRON do
	on.use({
		position = at(FIRST.x + column - 1, FIRST.y - 1, FIRST.z),
		run = function(use)
			local kind = use.item:type()
			if kind ~= LEVERS and kind ~= PULLED then
				return false
			end
			use.item:become(kind == LEVERS and PULLED or LEVERS)
			if not is_chevron() then
				return move(column, (stands[column] + 1) % ROWS)
			end
			for each = 1, #CHEVRON do
				world.effect(at(FIRST.x + each - 1, FIRST.y + stands[each], FIRST.z), "holy")
				move(each, 0)
			end
			use.player:say("*click*")
			-- ASSUMED(15.40): that it goes for everyone who is there.
			for _, player in ipairs(RUINS:players()) do
				grimvale.set(player, "SanctumAccess", 1)
			end
		end,
	})
end

------------------------------------------------------------ the Last Sanctum

passages.open({
	position = at(33405, 32020, 9), to = at(33399, 32026, 9), effect = "fire attack",
	may = function(player)
		return grimvale.get(player, "SanctumAccess") > 0, "The mystic flame does not let you pass." -- ASSUMED(15.40): the words
	end,
})
passages.open({ position = at(33399, 32025, 9), to = at(33405, 32019, 9), effect = "fire attack" })

local BASIN = {}
for x = 33343, 33355 do
	for y = 32071, 32077 do
		BASIN[#BASIN + 1] = at(x, y, 10)
	end
end

on.step_in({
	position = BASIN,
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		elseif curse.at(player) == stage.SANCTUM then
			grimvale.set(player, "Spread", stage.TELL_YOEM)
			player:message("The clean water changes as soon as it flows into the basin. Obviously this is the spot where Cormaya's water gets tainted.")
		elseif curse.at(player) == stage.WATER then
			grimvale.set(player, "Spread", stage.WATER_IS_CLEAN)
			player:message("The water that flows into the basin stays fresh and clean now. Obviously the curse is lifted.")
		end
	end,
})

------------------------------------------------------------------ the totems

local TOTEM = 27323
-- Krailos, Banuta and Vengoth.
local TOTEMS = { at(33680, 31630, 7), at(32809, 32581, 7), at(32949, 31489, 6) }

on.startup(function()
	for _, place in ipairs(TOTEMS) do
		places.put(TOTEM, place)
	end
end)

-- The client lets nobody aim with the symbol: it works on a totem beside them.
on.use({
	type = grimvale.SUON,
	run = function(use)
		local player = use.player
		local here = player:position()
		for number, place in ipairs(TOTEMS) do
			local beside = here.z == place.z and math.max(math.abs(here.x - place.x), math.abs(here.y - place.y)) <= 1
			if beside and curse.at(player) == stage.TOTEMS and not grimvale.has(player, "Totems", number) then
				if grimvale.add(player, "Totems", number, #TOTEMS) then
					grimvale.set(player, "Spread", stage.WATER)
				end
				world.effect(place, "holy")
				player:message("You remove the curse that was put on this statue.")
				return
			end
		end
		return false
	end,
})

----------------------------------------------------------------- the leaders

for number, name in ipairs(grimvale.LEADERS) do
	hunts.each({
		monster = name,
		run = function(player)
			if curse.at(player) == stage.LEADERS and grimvale.add(player, "Leaders", number, #grimvale.LEADERS) then
				grimvale.set(player, "Spread", stage.LEADERS_DEAD)
			end
		end,
	})
end

-- The death portals between Edron and Cormaya.
local function helped(player)
	return curse.at(player) >= stage.DONE, "The portal does not react to you." -- ASSUMED(15.40): the words
end

passages.open({ position = at(33064, 31977, 9), to = at(33429, 32081, 9), may = helped })
passages.open({ position = at(33429, 32083, 9), to = at(33066, 31977, 9), may = helped })
