-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What the staff sees of players.
local presence = include("presence")

local BOOK = 6528 -- the texts show as written on it
local SLOTS = { "Helmet", "Amulet", "Backpack", "Armor", "Right hand", "Left hand", "Legs", "Boots", "Ring", "Arrow" }
local SKILLS = { "fist", "club", "sword", "axe", "distance", "shielding", "fishing" }
local MOST_LINES = 400

on.say({
	words = "/info",
	access = "gamemaster",
	about = "Tells about a player, and who else plays from the same address.",
	takes = { { "player", "player", below = true } },
	run = function(player, given)
		local other = given.player
		local at, address = other:position(), other:address()
		local lines = {
			"Name: " .. other:name(),
			"Level: " .. other:level(),
			"Magic level: " .. other:magic_level(),
			"Speed: " .. other:speed(),
			("Position: %d, %d, %d"):format(at.x, at.y, at.z),
			"Address: " .. (address or "unknown"),
			"",
		}
		for _, skill in ipairs(SKILLS) do
			lines[#lines + 1] = skill:sub(1, 1):upper() .. skill:sub(2) .. ": " .. other:skill(skill)
		end
		player:show_notice(table.concat(lines, "\n"))
		local others = {}
		for _, it in ipairs(world.players()) do
			if address and it ~= other and it:address() == address then
				others[#others + 1] = ("%s [%d]"):format(it:name(), it:level())
			end
		end
		if #others > 0 then
			player:message("Also from this address: " .. table.concat(others, ", ") .. ".")
		end
	end,
})

on.say({
	words = "/mc",
	access = "gamemaster",
	about = "Lists addresses from where more than one character plays.",
	run = function(player)
		local by_address, order = {}, {}
		for _, it in ipairs(world.players()) do
			local address = it:address()
			-- Who has more rank does not show where it is.
			if address and (it == player or it:rank() < player:rank()) then
				if not by_address[address] then
					by_address[address] = {}
					order[#order + 1] = address
				end
				table.insert(by_address[address], ("%s [%d]"):format(it:name(), it:level()))
			end
		end
		local found = false
		table.sort(order)
		for _, address in ipairs(order) do
			if #by_address[address] > 1 then
				found = true
				player:message(("%s: %s."):format(address, table.concat(by_address[address], ", ")), "administrator")
			end
		end
		if not found then
			player:message("Nobody plays more than one character from the same address.", "administrator")
		end
	end,
})

local function described(item)
	local name, count = item:name(), item:count()
	return count > 1 and ("%s (%dx)"):format(name, count) or name
end

local function list(lines, item, depth)
	for _, inside in ipairs(item:contents() or {}) do
		if #lines >= MOST_LINES then
			return
		end
		lines[#lines + 1] = ("-"):rep(depth) .. "> " .. described(inside)
		list(lines, inside, depth + 2)
	end
end

on.say({
	words = "/spy",
	access = "gamemaster",
	about = "Shows what a player wears and carries.",
	takes = { { "player", "player", below = true } },
	run = function(player, given)
		local lines = { "Equipment of " .. given.player:name() }
		for slot, name in ipairs(SLOTS) do
			local item = given.player:worn(slot)
			lines[#lines + 1] = ""
			lines[#lines + 1] = name .. ": " .. (item and described(item) or "empty")
			if item then
				list(lines, item, 1)
			end
		end
		if #lines >= MOST_LINES then
			lines[#lines + 1] = "There is more than what fits here."
		end
		player:show_text(BOOK, table.concat(lines, "\n"))
	end,
})

on.say({
	words = "/listplayers",
	access = "gamemaster",
	about = "Offers a list of players to go to: the active ones, or all.",
	takes = { { "which", "choice", of = { "active", "all" }, otherwise = "active" } },
	run = function(player, given)
		local names = {}
		for _, it in ipairs(presence.seen_by(player)) do
			if it ~= player and (given.which == "all" or not it:is_hidden() and presence.of(it) == "active") then
				names[#names + 1] = it:name()
			end
		end
		if #names == 0 then
			return player:refuse("There are no such players.")
		end
		table.sort(names)
		player:choose({
			title = "Go to a player",
			text = "Choose who to go to.",
			options = names,
			run = function(player, index)
				local other = world.player_named(names[index])
				if not other then
					return player:refuse("That player left.")
				end
				player:teleport(other:position())
			end,
		})
	end,
})

on.say({
	words = "/active",
	access = "gamemaster",
	about = "Takes you to a player who is doing something, by chance.",
	run = function(player)
		local others = {}
		for _, it in ipairs(world.players()) do
			if it ~= player and not it:is_hidden() and presence.of(it) == "active" then
				others[#others + 1] = it
			end
		end
		if #others == 0 then
			return player:refuse("There are no active players.")
		end
		player:teleport(others[math.random(#others)]:position())
	end,
})
