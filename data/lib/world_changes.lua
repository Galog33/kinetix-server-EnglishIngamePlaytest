-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- World changes: what the deeds of everyone change in the world, seen as the
-- next day of the game begins.
local days = include("events/days")

local world_changes = {}

-- Once a day, `judge` looks at what was done, unless the server is new. Then,
-- and each time the server starts, `apply` makes the world as it should be.
function world_changes.daily(name, given)
	local DAY = "world_changes." .. name .. ".day"
	local function judge()
		local today, before = date("%Y-%m-%d", days.save_before(time())), world.data(DAY)
		if before == today then
			return
		end
		world.set_data(DAY, today)
		if before and given.judge then
			given.judge()
		end
	end
	on.startup(function()
		judge()
		given.apply()
	end)
	on.daily("globalServerSaveTime", function()
		after(1000, function()
			judge()
			given.apply()
		end)
	end)
end

-- A number that the server keeps, zero at first.
function world_changes.counter(name)
	local KEY = "world_changes." .. name
	local counter = {}
	function counter.get()
		return world.data(KEY) or 0
	end
	function counter.set(value)
		world.set_data(KEY, value ~= 0 and value or nil)
	end
	function counter.add(amount)
		counter.set(counter.get() + (amount or 1))
		return counter.get()
	end
	return counter
end

----------------------------------------------------- what the guides tell of it

local told = {}

-- What guides answer about a world change: a text, or a function that makes it.
function world_changes.tell(name, text)
	told[name] = text
end

local NAMES = {
	"Horestis", "Mage Tower", "Master's Voice", "Swamp Fever", "Thornfire", "Twisted Waters", "Awash", "Steamship",
	"Horses", "Overhunting", "Demon War", "Sea Serpent", "Deepling", "Hive",
}
local KEYWORDS = "Valid keywords are: " .. table.concat(NAMES, ", ", 1, #NAMES - 1) .. " or " .. NAMES[#NAMES] .. "."

-- The answers of a guide, with those about the world after them.
function world_changes.guide(answers)
	local known = {}
	for _, answer in ipairs(answers) do
		known[answer[1]] = true
	end
	local function add(word, text)
		if not known[word] then
			answers[#answers + 1] = { word, text = text }
		end
	end
	for _, name in ipairs(NAMES) do
		add(name:lower(), function()
			local text = told[name]
			if type(text) == "function" then
				text = text()
			end
			return text or "I haven't heard anything about that lately."
		end)
	end
	add("world status", "If you'd like to know the status of this world just say the {keyword} for a world change.")
	add("keyword", KEYWORDS)
	add("change", KEYWORDS)
	return answers
end

return world_changes
