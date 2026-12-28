-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The chests of the quests. What is in each of them is listed in
-- data/systems/quest-chests/chests.toml.
local findings = include("quests/findings")
local lists = system("quest-chests/chests")

local HOUR = 60 * 60

-- "a sword", "10 brown mushrooms"
local function told(type, count)
	if count > 1 and kind(type, "stackable") then
		return ("%d %s"):format(count, kind(type, "plural"))
	end
	return (kind(type, "article") .. " " .. kind(type, "name")):gsub("^ ", "")
end

local function told_all(chest, gives)
	if chest.inside then
		return told(chest.inside, 1)
	end
	local parts = {}
	for number, thing in ipairs(gives) do
		parts[number] = told(thing[1], thing[2])
	end
	return table.concat(parts, " and ")
end

------------------------------------------------- how far who opens it has got

local function progress(player, chest)
	if chest.quest then
		return player:quest(chest.quest)
	end
	return player:data("chest." .. chest.name) or 0
end

local function remember(player, chest)
	local value = chest.hours and time() + chest.hours * HOUR or chest.to or 1
	if chest.quest then
		player:set_quest(chest.quest, value)
	else
		player:set_data("chest." .. chest.name, value)
	end
	if chest.also then
		player:set_quest(chest.also[1], chest.also[2])
	end
end

local function has_something(player, chest)
	if chest.hours then
		return progress(player, chest) <= time()
	elseif chest.begun and not player:has_begun(chest.quest) then
		return false
	end
	return progress(player, chest) == (chest.from or 0)
end

---------------------------------------------------------- what makes it special

-- Which door a key opens, what vials hold, what is written, and whether it
-- rots.
local function finish(chest, things)
	local texts = type(chest.written) == "string" and { chest.written } or chest.written or {}
	local next_text = 1
	for _, thing in ipairs(things) do
		if chest.key and thing:type() == chest.gives[1][1] then
			thing:set_attribute("action_id", chest.key)
		end
		if chest.filled and kind(thing:type(), "fluid") then
			thing:become(thing:type(), chest.filled)
		end
		local written = lists.written[texts[next_text]]
		if written then
			next_text = next_text + 1
			thing:set_attribute("text", written.text)
			if written.name then
				thing:set_attribute("name", written.name)
			end
		end
		if chest.fades then
			thing:start_fading()
		end
	end
end

local function open(player, chest, at)
	local gives = chest.gives or { chest.one_of[math.random(#chest.one_of)] }
	if chest.takes and player:carries(chest.takes) < 1 then
		return false
	end
	findings.take(player, {
		gives = gives,
		inside = chest.inside,
		found = "You have found " .. told_all(chest, gives) .. ".",
		taken = function(_, given)
			if chest.takes then
				player:take(chest.takes, 1)
			end
			remember(player, chest)
			finish(chest, chest.inside and given:contents() or given)
			if chest.achievement then
				player:achieve(chest.achievement)
			end
			if chest.says then
				player:say(chest.says)
			end
			if chest.effect then
				world.effect(at, chest.effect)
			end
		end,
	})
end

local places = {}

for number, chest in ipairs(lists.chests) do
	local at = world.position(unpack(chest.at))
	places[number] = at
	assert(chest.quest or chest.name, "a chest needs a quest or a name")
	on.use({
		position = at,
		run = function(use)
			local item = use.item
			-- Something that a player left on top.
			if item:is_movable() and item:action_id() == 0 and item:unique_id() == 0 then
				return false
			elseif has_something(use.player, chest) then
				return open(use.player, chest, at)
			end
			use.player:message(("The %s is empty."):format(item:name()))
		end,
	})
end

findings.fasten(places)
