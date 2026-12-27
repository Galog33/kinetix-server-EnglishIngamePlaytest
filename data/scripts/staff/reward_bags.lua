-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- "/rewardbag 34109, 1000" opens as many bags of a type without giving anything
-- and writes in the log what would have come out.
local items = include("items")
local bags = include("reward_bags")

local MOST = 10000

on.say({
	words = "/rewardbag",
	access = "gamemaster",
	about = "Tells in the log what reward bags would give.",
	takes = { { "bag", "number", most = 65535 }, { "times", "number", least = 1, most = MOST, otherwise = 1 } },
	run = function(player, given)
		local bag, times = bags[given.bag], given.times
		if not bag then
			local names = {}
			for _, number in ipairs(items.types(bags)) do
				names[#names + 1] = ("%d (%s)"):format(number, kind(number, "name"))
			end
			return player:refuse("There are these bags: " .. table.concat(names, ", ") .. ".")
		end
		local counts, rows = {}, {}
		for _ = 1, times do
			local row = items.draw(bag)
			if not counts[row] then
				rows[#rows + 1] = row
			end
			counts[row] = (counts[row] or 0) + 1
		end
		table.sort(rows, function(one, other)
			return counts[one] > counts[other]
		end)
		for _, row in ipairs(rows) do
			log.info(("reward bag %d: %d of %d were %s"):format(given.bag, counts[row], times, kind(row[1], "name")))
		end
		player:message(("%d bags would give %d different items. The log of the server has the list."):format(times, #rows), "look")
	end,
})
