-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Magma Bubble, of the Primal Ordeal. First the three crystals, then eight
-- of The End of Days, and then the bubble, with flames that keep coming. Parts
-- of the volcano burn whoever has no shield against heat; a charged flame used
-- on a cooled crystal leaves a field that gives shields.
local fights = include("fights")

local FIELD, CHARGED_FLAME, HEATED, COOLED = 39232, 39230, 39168, 39169
local LEAST_COOLED = 2 -- crystals
local EACH_FIELD = 5 -- shields
local BURNS = 0.6 -- of all of its health, each second
local SECONDS_TO_LEAVE = 60
local ICON, PICTURE = "magma-bubble", "green shield"

local room = world.region({
	areas = { { 33630, 32887, 33672, 32921, 15 }, { 33633, 32915, 33649, 32928, 15 } },
})
local overheated = world.region({
	areas = {
		{ 33634, 32891, 33645, 32898, 15 },
		{ 33634, 32886, 33648, 32892, 15 },
		{ 33651, 32890, 33670, 32896, 15 },
		{ 33664, 32896, 33671, 32899, 15 },
		{ 33635, 32911, 33643, 32929, 15 },
		{ 33644, 32921, 33647, 32928, 15 },
	},
})
local middle = world.region({ areas = { { 33647, 32900, 33659, 32913, 15 } } })

local fight

--------------------------------------------------------------------- shields

local function smoke(shields)
	return shields > 20 and "green smoke" or shields > 10 and "yellow smoke" or shields > 5 and "red smoke"
		or shields > 1 and "purple smoke" or "black smoke"
end

local function burn()
	for _, player in ipairs(overheated:players()) do
		local shields = math.max(0, (player:icon(ICON) or 0) - 1)
		if player:health() > 0 then
			player:set_icon(ICON, PICTURE, shields)
			if shields > 0 then
				world.effect(player:position(), smoke(shields))
			else
				player:hurt(math.floor(player:max_health() * BURNS))
			end
		end
	end
end

room:on_enter(function(creature)
	if creature:is_player() then
		creature:set_icon(ICON, PICTURE, 0)
	end
end)
room:on_leave(function(creature)
	if creature:is_player() then
		creature:set_icon(ICON, nil)
	end
end)

on.step_in({
	type = FIELD,
	run = function(event)
		local player = event.creature
		if player:is_player() and room:contains(event.position) then
			event.item:remove()
			player:set_icon(ICON, PICTURE, (player:icon(ICON) or 0) + EACH_FIELD)
		end
	end,
})

-------------------------------------------------------------------- crystals

local crystals -- where they stand

local function find_crystals()
	local places = {}
	for _, place in ipairs(room:tiles()) do
		local tile = world.tile(place)
		if tile and (tile:item(COOLED) or tile:item(HEATED)) then
			places[#places + 1] = place
		end
	end
	return places
end

-- Now and then one changes, and there are always some cooled ones.
local function change_crystals()
	crystals = crystals or find_crystals()
	local cooled, heated = {}, {}
	for _, place in ipairs(crystals) do
		local tile = world.tile(place)
		local cold, hot = tile:item(COOLED), tile:item(HEATED)
		cooled[#cooled + 1], heated[#heated + 1] = cold, hot
	end
	local all = #cooled + #heated
	if all > 0 and math.random(2) == 1 then
		local drawn = math.random(all)
		if drawn <= #cooled then
			local crystal = table.remove(cooled, drawn)
			crystal:become(HEATED)
			heated[#heated + 1] = crystal
		else
			local crystal = table.remove(heated, drawn - #cooled)
			crystal:become(COOLED)
			cooled[#cooled + 1] = crystal
		end
	end
	for _ = #cooled + 1, math.min(LEAST_COOLED, all) do
		table.remove(heated, math.random(#heated)):become(COOLED)
	end
end

on.use({
	type = CHARGED_FLAME,
	run = function(use)
		local crystal = use.target
		if not crystal or not crystal:is_item() or crystal:type() ~= COOLED then
			return false
		end
		local free = {}
		for direction = 0, 7 do
			local place = use.at:ahead(direction)
			local tile = world.tile(place)
			if tile and tile:is_free() then
				free[#free + 1] = place
			end
		end
		if #free == 0 or not use.item:remove(1) then
			return use.player:refuse("Sorry, not possible.")
		end
		crystal:become(HEATED)
		local place = free[math.random(#free)]
		world.effect(place, "fire area")
		local field = world.create(FIELD, 1, place)
		if field then
			field:start_fading()
		end
	end,
})

------------------------------------------------------------------- the fight

-- At half of its health it is whole again, and calls creatures of lava.
local function days_are_hurt(event)
	local monster = event.creature
	if monster:health() - event.damage <= monster:max_health() / 2 then
		monster:set_health(monster:max_health())
		fight:spawn({ "Lava Creature", amount = 8 })
		return 0
	end
end

local function crystal_breaks(event)
	local left = fight:count("Magma Crystal", event.creature)
	if left == 0 then
		fight:advance()
	else
		room:message(("A magma crystal has been destroyed! %d remaining."):format(left))
	end
end

local function days_fall(event)
	if fight:count("The End of Days", event.creature) == 0 then
		fight:advance()
	end
end

local flames = { { "Unchained Fire", amount = 5 } }

fight = fights.new({
	region = room,
	spawns_in = middle,
	warning = 2,
	exit = world.position(33659, 32897, 14),
	every = { { 1, burn }, { 4, change_crystals } },
	stages = {
		{ clears = true, says = "You've entered the volcano.", lasts = 1 },
		{
			waits = true,
			monsters = {
				{ "The End of Days", amount = 3, when = { hurt = days_are_hurt } },
				{
					"Magma Crystal",
					at = { world.position(33647, 32891, 15), world.position(33647, 32926, 15), world.position(33670, 32898, 15) },
					when = { death = crystal_breaks },
				},
			},
		},
		{ clears = true, says = "The whole Volcano starts to vibrate! Prepare yourself!", lasts = 3 },
		{ waits = true, monsters = { { "The End of Days", amount = 8, when = { death = days_fall } } } },
		{ clears = true, says = "You've upset the volcano and now it's going to take its revenge!", lasts = 3 },
		{
			lasts = 10,
			monsters = {
				{ "Magma Bubble", at = { world.position(33654, 32909, 15) }, when = { death = function() fight:stop(true) end } },
			},
		},
		{ lasts = 45, monsters = flames },
		{ lasts = 45, monsters = flames },
		{ lasts = 45, monsters = flames },
		{ lasts = 45, monsters = flames },
		{ waits = true, monsters = flames },
	},
	ended = function(fight, won)
		if won then
			room:message(("The Magma Bubble has been defeated. You have %d seconds to leave the room."):format(SECONDS_TO_LEAVE))
			fight:send_out(SECONDS_TO_LEAVE)
		end
	end,
})

on.fight("Magma Bubble", function() fight:start() end)
