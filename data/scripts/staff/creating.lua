-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Items, monsters and NPCs out of nothing.
local MOST_ITEMS, MOST_SINGLE = 10000, 100
local MOST_MONSTERS, MOST_REACH = 100, 10
local MOST_REWARD = 2000
local HIGHEST_TIER = 10

-- What comes with a number of its own that is no amount.
local function has_units(item)
	return kind(item, "fluid") or kind(item, "charged")
end

on.say({
	words = "/i",
	access = "god",
	about = "Creates an item. The count is of charges or of the fluid for what has them.",
	takes = {
		{ "item", "item" },
		{ "count", "number", most = MOST_ITEMS, optional = true },
		{ "tier", "number", least = 1, most = HIGHEST_TIER, optional = true },
	},
	run = function(player, given)
		local item, count = given.item, given.count or 1
		if has_units(item) then
			local made, reason = player:give(item)
			if not made then
				return player:refuse(reason)
			end
			made = made[1]
			if given.count and not made:become(item, count) then
				player:refuse("It cannot have so many.")
			end
			if given.tier then
				made:set_fact("tier", given.tier)
			end
		else
			count = math.max(1, count)
			if not kind(item, "stackable") and count > MOST_SINGLE then
				return player:refuse(("No more than %d of these at once."):format(MOST_SINGLE))
			end
			-- One by one what has a tier, as each has its own.
			local each = given.tier and not kind(item, "stackable") and 1 or count
			for _ = 1, count / each do
				local made, reason = player:give(item, each)
				if not made then
					return player:refuse(reason)
				elseif given.tier and each == 1 then
					made[1]:set_fact("tier", given.tier)
				end
			end
		end
		world.effect(player:position(), "green magic")
	end,
})

on.say({
	words = "/addreward",
	access = "god",
	about = "Puts items in the reward chest of a player, or in yours.",
	takes = {
		{ "item", "item" },
		{ "amount", "number", least = 1, most = MOST_REWARD, otherwise = 1 },
		{ "player", "player", otherwise = "oneself" },
	},
	run = function(player, given)
		local other, name = given.player, kind(given.item, "name")
		local added = other:give_reward(given.item, given.amount)
		if added == 0 then
			return player:refuse("Could not add the item to the reward chest.")
		end
		other:message(("You received %d x %s in your reward chest."):format(added, name))
		if other ~= player then
			player:message(("Added %d x %s to the reward chest of %s."):format(added, name, other:name()))
		end
		world.effect(other:position(), "green magic")
	end,
})

on.say({
	words = "/inbox",
	access = "god",
	about = "Puts an item in the inbox of the store of a player, or takes it away.",
	takes = {
		{ "player", "player" },
		{ "action", "choice", of = { "add", "remove" } },
		{ "item", "item" },
	},
	run = function(player, given)
		local other, name = given.player, kind(given.item, "name")
		if given.action == "add" then
			if not other:receive_in_store_inbox(given.item) then
				return player:refuse("There is no room for it.")
			end
			return player:message(("%s was added."):format(name))
		end
		local inbox, removed = other:store_inbox(), 0
		for _, item in ipairs(inbox and inbox:contents() or {}) do
			if item:type() == given.item and item:remove() then
				removed = removed + 1
			end
		end
		player:message(("%d x %s removed."):format(removed, name))
	end,
})

on.say({
	words = "/addmoney",
	access = "god",
	about = "Puts gold in the bank of a character, here or away.",
	takes = { { "name", "character" }, { "amount", "number", least = 1, most = 2 ^ 32 - 1 } },
	run = function(player, given)
		world.pay_character(given.name, given.amount)
		player:message(("Added %d gold coins to %s."):format(given.amount, given.name.name))
		local other = world.player_named(given.name.name)
		if other and other ~= player then
			other:message(("%d gold coins were added to your bank."):format(given.amount))
		end
	end,
})

-- Makes a monster what the forge touches: "fiendish", or influenced by 1 to 5.
local function touch(monster, how)
	if how == "fiendish" then
		return monster:become_fiendish()
	end
	return monster:become_influenced(tonumber(how))
end

on.say({
	words = "/m",
	access = "god",
	about = "Creates monsters around you, also fiendish or influenced (1 to 5).",
	takes = {
		{ "monster", "monster" },
		{ "count", "number", least = 1, most = MOST_MONSTERS, otherwise = 1 },
		{ "forge", "choice", of = { "none", "fiendish", "1", "2", "3", "4", "5" }, otherwise = "none" },
		{ "reach", "number", least = 1, most = MOST_REACH, otherwise = 5 },
	},
	run = function(player, given)
		local center, made, untouched = player:position(), 0, false
		local function create(at)
			local tile = world.tile(at)
			local monster = tile and tile:is_free() and world.monster(given.monster, at)
			if monster then
				made = made + 1
				world.effect(monster:position(), "teleport")
				untouched = given.forge ~= "none" and not touch(monster, given.forge) or untouched
			end
		end
		-- From the nearest tiles out.
		for reach = 1, given.reach do
			for x = -reach, reach do
				for y = -reach, reach do
					if made < given.count and math.max(math.abs(x), math.abs(y)) == reach then
						create(center:offset(x, y))
					end
				end
			end
		end
		if made == 0 then
			world.effect(center, "poff")
			return player:refuse("There is not enough room.")
		elseif untouched then
			player:refuse("Only some monsters can be fiendish or influenced.")
		end
		world.effect(center, "red magic")
	end,
})

on.say({
	words = "/s",
	access = "god",
	about = "Creates a monster that obeys you.",
	takes = { { "monster", "monster" } },
	run = function(player, given)
		local at = player:position()
		if not player:summon(given.monster, at) then
			world.effect(at, "poff")
			return player:refuse("There is not enough room.")
		end
		world.effect(at, "blue magic")
	end,
})

on.say({
	words = "/n",
	access = "god",
	about = "Creates an NPC where you are, until the server restarts.",
	takes = { { "name", "text" } },
	run = function(player, given)
		local at = player:position()
		if not world.npc(given.name, at) then
			world.effect(at, "poff")
			return player:refuse("There is no such NPC, or not enough room.")
		end
		world.effect(at, "red magic")
	end,
})

-- Places where "/spawn" keeps a monster, by their position.
local kept = {}

local function keep(place)
	if kept[tostring(place.at)] ~= place then
		return
	elseif not (place.monster and place.monster:exists()) then
		place.monster = world.monster(place.name, place.at)
	end
	after(place.seconds * 1000, keep, place)
end

on.say({
	words = "/spawn",
	access = "god",
	about = "Keeps a monster where you are, until the server restarts. Alone, it ends that.",
	takes = {
		{ "monster", "monster", optional = true },
		{ "seconds", "number", least = 10, most = 86400, otherwise = 60 },
	},
	run = function(player, given)
		local at = player:position()
		if not given.monster then
			local had = kept[tostring(at)] ~= nil
			kept[tostring(at)] = nil
			return player:message(had and "It will not come back here." or "Nothing is kept here.")
		end
		local place = { name = given.monster, at = at, seconds = given.seconds }
		kept[tostring(at)] = place
		keep(place)
		player:message(("%s will come back here every %d seconds."):format(given.monster, given.seconds))
	end,
})

on.say({
	words = "/r",
	access = "god",
	about = "Removes what is in front of you: a monster, an NPC or an item. Never a player.",
	takes = { { "amount", "text", optional = true } },
	run = function(player, given)
		local all, count = given.amount == "all", tonumber((given.amount or ""):match("^%d+$"))
		if given.amount and not all and (count or 0) < 1 then
			return player:refuse("Use: /r, /r amount or /r all")
		end
		local at = player:position():ahead(player:direction())
		local tile = world.tile(at)
		if not tile then
			return player:refuse("There is nothing there.")
		end
		for _, creature in ipairs(tile:creatures()) do
			if creature:is_player() then
				return player:refuse("Players are not removed this way. Use /kick.")
			end
			creature:send_away()
			return world.effect(at, "red magic")
		end
		if all then
			for _, item in ipairs(tile:items()) do
				item:remove()
			end
		else
			local item = tile:top_item()
			if not item then
				return player:refuse("There is nothing there.")
			end
			item:remove(count and math.min(count, item:count()) or nil)
		end
		world.effect(at, "red magic")
	end,
})
