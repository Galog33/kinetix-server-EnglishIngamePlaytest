-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- "/rewardbag 34109, 1000" opens as many bags of a type without giving anything
-- and writes in the log what would have come out.
local items = include("items")
local bags = include("reward_bags")

local GAMEMASTER, MOST = 4, 10000

on.say({
	words = "/rewardbag",
	access = GAMEMASTER,
	run = function(player, _, param)
		local type, times = param:match("^%s*(%d+)%s*,?%s*(%d*)%s*$")
		local bag = bags[tonumber(type)]
		if not bag then
			local names = {}
			for _, number in ipairs(items.types(bags)) do
				names[#names + 1] = ("%d (%s)"):format(number, kind(number, "name"))
			end
			return player:refuse("Use: /rewardbag type, times. Types: " .. table.concat(names, ", ") .. ".")
		end
		times = math.max(1, math.min(tonumber(times) or 1, MOST))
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
			log.info(("reward bag %s: %d of %d were %s"):format(type, counts[row], times, kind(row[1], "name")))
		end
		player:message(("%d bags would give %d different items. The log of the server has the list."):format(times, #rows), "look")
	end,
})
