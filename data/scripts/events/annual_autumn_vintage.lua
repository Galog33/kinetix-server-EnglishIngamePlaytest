-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Annual Autumn Vintage, as the news of tibia.com and the fansites tell:
-- monsters lose bunches of winterberries, and Emilie, in Thais, leads to the
-- cellar whoever has three of them. The moulds take some from each player a day.
-- A full vat has to be trodden by walking on it, and squares that nobody treads
-- go back; twice it wants sugar, water from the fountains and somebody to kill
-- the berrypests. After enough vats, potions are better for a week.
-- ASSUMED(15.40): which monsters have berries, the numbers of the vat and most
-- of the messages.
local vintage, gathering, quests = include("events/vintage"), include("events/gathering"), include("tools/quests")
local rules = system("events/parties").annual_autumn_vintage
local quest, at = vintage.quest, world.position

local EMILIE_AT, GRUFFY_AT = at(32359, 32188, 7), at(32590, 31589, 8)
local MONSTERS = { "Bear", "Wolf", "Badger", "Boar", "Winter Wolf", "Polar Bear", "Swamp Troll", "Forest Fury" }
local MOULDS = { 7815, 7816, 7817, 7818, 7819, 7820 }
local SUGAR_HEAP, SUGAR, WATER, EMPTY = 12274, 12275, 1, 0
local DAY, YEARS = 24 * 60 * 60, 3

-- The vat: the ground from whole berries to juice, not in the order of numbers.
local FROM, TO = at(32572, 31565, 8), at(32593, 31586, 8)
local STAGES = { 12254, 12253, 12255, 12256, 12257, 12258 }
local JUICE = #STAGES
local TRODDEN = 0.9 -- how much of the work finishes it
local BREAKS = { 1 / 3, 2 / 3 } -- how much of it is done as it wants something
local WANTS = { sugar = 10, water = 10, pests = 10 }
local BACK_EVERY, BACK = 20, 0.03 -- seconds, and how many squares

local stage_of = {}
for stage, type in ipairs(STAGES) do
	stage_of[type] = stage
end

local squares = {} -- the places of the vat
local is_full, work, breaks, wants = false, 0, 0, nil

local cellar = world.region({ areas = { { FROM.x - 15, FROM.y - 15, TO.x + 20, TO.y + 20, FROM.z } } })
local function tell(text)
	cellar:message(text)
end

local function takes_part(player)
	if not quest:mark(player, "part") then
		quest:set_mark(player, "part", true)
	end
end

----------------------------------------------------------------- the moulds

local function fill()
	for _, place in ipairs(squares) do
		local tile = world.tile(place)
		tile:item(tile:types()[1]):become(STAGES[1])
	end
	is_full, work, breaks, wants = true, 0, 0, nil
	tell("The vat is full! Tread the berries!")
end

-- How many bunches a player may still bring: the day begins with the first one.
local function left_today(player)
	if time() - (quest:mark(player, "day") or 0) >= DAY then
		quest:set_mark(player, "brought", 0)
	end
	return rules.a_day - (quest:mark(player, "brought") or 0)
end

on.use({
	type = vintage.BERRY,
	run = function(use)
		local player, target, is_mould = use.player, use.target, false
		for _, type in ipairs(MOULDS) do
			is_mould = is_mould or (target and target:is_item() and target:type() == type)
		end
		if not is_mould then
			return false
		elseif not quest.is_on or quest:is_done() then
			return player:message("The moulds are not used now.")
		elseif is_full then
			return player:message("The vat is full. Tread the berries first!")
		end
		local left = left_today(player)
		if left <= 0 then
			return player:message("You already delivered all of your winterberries for today.")
		end
		use.item:remove(1)
		player:say("Squish!")
		if left == rules.a_day then
			quest:set_mark(player, "day", time())
		end
		quest:set_mark(player, "brought", rules.a_day - left + 1)
		takes_part(player)
		quest:set("berries", quest:get("berries") + 1)
		if quest:get("berries") >= rules.berries then
			fill()
		end
	end,
})

-------------------------------------------------------------------- the vat

local give

local function want()
	wants = { sugar = WANTS.sugar, water = WANTS.water, pests = 0 }
	local center = at(math.floor((FROM.x + TO.x) / 2), math.floor((FROM.y + TO.y) / 2), FROM.z)
	for _, pest in ipairs(gathering.monsters("Berrypest", center, WANTS.pests, 9)) do
		wants.pests = wants.pests + 1
		pest:when("death", function() give("pests", 1) end)
	end
	tell("The vat needs sugar and water. And there are berrypests in it!")
end

local function finish()
	is_full = false
	for _, place in ipairs(squares) do
		local tile = world.tile(place)
		tile:item(tile:types()[1]):become(STAGES[JUICE])
	end
	quest:set("berries", 0)
	tell(quest:add(1) and "Alright, you did it! Good stompin', everyone!"
		or "Good stompin'! Bring more winterberries for the next vat.")
end

local function look()
	local done = work / (#squares * (JUICE - 1))
	if breaks < #BREAKS and done >= BREAKS[breaks + 1] then
		breaks = breaks + 1
		want()
	elseif done >= TRODDEN then
		finish()
	end
end

-- Puts something into the vat. Returns how much of it was wanted.
function give(what, amount)
	local taken = wants and math.min(wants[what], amount) or 0
	if taken > 0 then
		wants[what] = wants[what] - taken
		if wants.sugar + wants.water + wants.pests == 0 then
			wants = nil
			tell("That tastes better! Go on treading!")
		end
	end
	return taken
end

on.step_in({
	type = STAGES,
	run = function(step)
		local stage = stage_of[step.item:type()]
		if not is_full or wants or stage >= JUICE or not step.creature:is_player() then
			return
		end
		step.item:become(STAGES[stage + 1])
		work = work + 1
		takes_part(step.creature)
		look()
	end,
})

on.every(BACK_EVERY, function()
	if not is_full or wants then
		return
	end
	for _ = 1, math.ceil(#squares * BACK) do
		local tile = world.tile(squares[math.random(#squares)])
		local ground = tile:item(tile:types()[1])
		local stage = stage_of[ground:type()]
		if stage > 1 then
			ground:become(STAGES[stage - 1])
			work = work - 1
		end
	end
end)

quests.want("container", {
	type = STAGES,
	run = function(use)
		if use.item:count() ~= WATER then
			use.player:refuse("You need water.")
		elseif give("water", 1) > 0 then
			use.item:become(use.item:type(), EMPTY)
			world.effect(use.at, "water splash")
			takes_part(use.player)
		else
			use.player:refuse("The vat does not need water now.")
		end
	end,
})

on.use({
	type = SUGAR_HEAP,
	run = function(use)
		if not quest.is_on then
			return false
		elseif use.player:carries(SUGAR) > 0 then
			use.player:message("You already carry some sugar.")
		elseif use.player:give(SUGAR) then
			use.player:message("You take some sugar. Throw it into the vat.")
		else
			use.player:refuse("You have no room for the sugar.")
		end
	end,
})

on.laid({
	type = STAGES,
	run = function(event)
		if event.moved:type() ~= SUGAR then
			return
		end
		local taken = give("sugar", event.moved:count())
		if taken > 0 then
			event.moved:remove(taken)
			world.effect(event.position, "poff")
			takes_part(event.player)
		end
	end,
})

------------------------------------------------------- the event and its end

quest:on_open(function(_, is_new)
	if is_new then
		quest:set("berries", 0)
	end
	for _, place in ipairs(world.between(FROM, TO)) do
		local tile = world.tile(place)
		if tile and stage_of[tile:types()[1]] then
			squares[#squares + 1] = place
		end
	end
	if quest:get("berries") >= rules.berries then
		fill()
	end
	gathering.visitor("Emilie", EMILIE_AT)
	gathering.visitor("Gruffy", GRUFFY_AT)
	gathering.more_loot(MONSTERS, { vintage.BERRY }, rules.berry_chance)
end)

quest:on_end(function()
	if quest:has_reward() then
		world.strengthen_potions(rules.potions)
	end
end)

-- A year that went well counts once for whoever took part. The event may come
-- more than once in the same year.
on.login(function(player)
	if quest.is_on or not quest:is_done() or not quest:mark(player, "part") or quest:mark(player, "counted") then
		return
	end
	quest:set_mark(player, "counted", true)
	player:achieve("I Did My Part")
	local year = date("*t", quest:get("seen")).year
	if quest:total(player, "last_year") ~= year then
		quest:set_total(player, "last_year", year)
		if quest:add_total(player, "years", 1) >= YEARS then
			player:achieve("Berry Picker")
		end
	end
end)
