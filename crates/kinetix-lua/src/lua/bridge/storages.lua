-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The numbers under which the progress of a character is kept, by the names
-- of `systems/quests/numbers.toml`.
local kinetix, parts = ...
local native = kinetix.native
local storages = {}

-- Reads the quests and gives the log to the engine. The NPCs find the numbers
-- in `Storage`.
function storages.read(folder)
	local quests, others, wrong = native.read_quests(folder .. "/systems", parts.config)
	for _, problem in ipairs(wrong) do
		native.log("warn", "quests: " .. problem)
	end
	others.Quest = quests
	Storage = others
end

local numbers = {} -- by the name of a quest

local function number_of(name)
	local number = numbers[name]
	if not number then
		number = Storage.Quest
		for part in tostring(name):gmatch("[^.]+") do
			number = type(number) == "table" and (number[part] or number[tonumber(part)]) or nil
		end
		if type(number) ~= "number" then
			error(("there is no quest '%s'"):format(tostring(name)), 4)
		end
		numbers[name] = number
	end
	return number
end

storages.number_of = number_of

-- Asked by the scripts of this server, which know quests by name.
function kinetix.hooks.quest(who, name)
	return math.max(0, parts.classes.old(who):getStorageValue(number_of(name)))
end

function kinetix.hooks.has_begun(who, name)
	return parts.classes.old(who):getStorageValue(number_of(name)) ~= -1
end

function kinetix.hooks.set_quest(who, name, value)
	return parts.classes.old(who):setStorageValue(number_of(name), value)
end

-- Without a banner for each, and not as if the player had finished them.
function kinetix.hooks.grant_quests(who, values)
	local player = parts.classes.old(who)
	parts.quests.granting = true
	local ok, reason = pcall(function()
		for name, value in pairs(values) do
			local number = number_of(name)
			if player:getStorageValue(number) < value then
				player:setStorageValue(number, value)
			end
		end
	end)
	parts.quests.granting = false
	if not ok then
		error(reason, 0)
	end
end

function kinetix.hooks.disguise(who, monster, seconds)
	return parts.classes.old(who):setMonsterOutfit(monster, seconds * 1000)
end

return storages
