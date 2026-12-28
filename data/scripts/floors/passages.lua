-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The passages of the world: portals, holes, wells and boats that lead
-- somewhere else, and places that not everyone may enter. They are listed in
-- data/systems/passages/passages.toml.
local passages = system("passages/passages").passages

local options = {
	at = "table", to = "table", town = "number", citizen = "boolean", use = "boolean", effect = "effect", says = "string",
	tells = "string", level = "number", premium = "boolean", vocations = "table", quest = "string", least = "number",
	refusal = "string", back = "table", achievement = "string", times = "number",
}

-- "Nomad Soul" is for who was a citizen of all of these.
local NOMAD, HOMES = "Nomad Soul", { 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17 }
local counts_for_nomad = {}
for _, town in ipairs(HOMES) do
	counts_for_nomad[town] = true
end

------------------------------------------------------------------- the list

local function wrong(number, reason)
	error(("passage %d of data/systems/passages/passages.toml: %s"):format(number, reason), 0)
end

local function place(number, name, value)
	for part = 1, 3 do
		if type(value[part]) ~= "number" then
			wrong(number, ("'%s' needs x, y and floor"):format(name))
		end
	end
	return world.position(value[1], value[2], value[3])
end

local function check(number, given)
	for name, value in pairs(given) do
		local expected = options[name]
		if not expected then
			wrong(number, ("there is no option '%s'"):format(name))
		elseif expected == "effect" then
			expected = type(value) == "number" and "number" or "string"
		end
		if type(value) ~= expected then
			wrong(number, ("'%s' must be a %s"):format(name, expected))
		end
	end
	if not given.at then
		wrong(number, "it needs an 'at'")
	elseif given.to and given.town then
		wrong(number, "it leads to a place or to a town, not to both")
	elseif given.citizen and not given.town then
		wrong(number, "'citizen' goes with a 'town'")
	elseif given.achievement and not given.times then
		wrong(number, "an 'achievement' needs how many 'times'")
	end
end

---------------------------------------------------------------- who may pass

local function is_of(player, vocations)
	local vocation = world.vocation(player:vocation())
	for _, name in ipairs(vocations) do
		if world.vocation(vocation.base).name:lower() == name then
			return true
		end
	end
	return false
end

local function may_pass(player, given)
	return player:level() >= (given.level or 0)
		and (not given.premium or player:is_premium())
		and (not given.vocations or is_of(player, given.vocations))
		and (not given.quest or player:quest(given.quest) >= (given.least or 1))
end

--------------------------------------------------------------------- passing

local function show(at, effect)
	if effect ~= "none" then
		world.effect(at, effect or "teleport")
	end
end

local function settle(player, number)
	player:set_town(number)
	player:message(("You are now a citizen of %s."):format(world.town(number).name))
	if counts_for_nomad[number] then
		player:collect_toward(NOMAD, "town-" .. number, #HOMES)
	end
end

local function pass(player, given, from)
	if not may_pass(player, given) then
		if given.refusal then
			player:message(given.refusal)
		end
		if given.back or not given.use then
			player:teleport(given.back or from)
			show(player:position(), given.effect)
		end
		return
	end
	local to = given.to or given.town and world.town(given.town).temple
	if to and not player:teleport(to) then
		return
	end
	if to or given.use then
		show(player:position(), given.effect)
	end
	if given.says then
		player:say(given.says)
	end
	if given.tells then
		player:message(given.tells)
	end
	if given.citizen then
		settle(player, given.town)
	end
	if given.achievement then
		player:count_toward(given.achievement, given.times)
	end
end

-- The towns are known once the map is there.
on.startup(function()
	for number, given in ipairs(passages) do
		if given.town and not world.town(given.town) then
			wrong(number, ("there is no town %d"):format(given.town))
		end
	end
end)

for number, given in ipairs(passages) do
	check(number, given)
	local at = {}
	for index, spot in ipairs(type(given.at[1]) == "table" and given.at or { given.at }) do
		at[index] = place(number, "at", spot)
	end
	for _, name in ipairs({ "to", "back" }) do
		given[name] = given[name] and place(number, name, given[name])
	end
	if given.use then
		on.use({
			position = at,
			run = function(use)
				-- What somebody left there is used as anywhere else.
				if use.item:is_movable() then
					return false
				end
				pass(use.player, given)
			end,
		})
	else
		on.step_in({
			position = at,
			run = function(step)
				if step.creature:is_player() then
					pass(step.creature, given, step.from)
				end
			end,
		})
	end
end
