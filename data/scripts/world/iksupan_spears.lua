-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The crossed spears of Iksupan: when one of the Iks dies near them, five of
-- the Churrascan may rise, for a short while. Once all five fell in time, an
-- Ahpututu comes and stays.
-- ASSUMED(15.40): how often they rise and how near the spears it has to be.
local at = world.position

local ONE_IN, NEAR = 15, 6
local RISE, SECONDS = 5, 15

local spears = {
	at(34000, 31856, 8), at(34029, 31855, 8), at(33977, 31843, 8),
	at(34075, 31777, 9), at(34075, 31789, 9), at(34075, 31801, 9), at(34062, 31777, 9), at(34062, 31789, 9), at(34035, 31884, 9),
	at(34035, 31836, 10), at(34019, 31629, 10), at(34032, 31641, 10),
}
local gathering = include("events/gathering")
local groups = {} -- by the number of the spears

local function spears_near(place)
	for index, spear in ipairs(spears) do
		if spear.z == place.z and spear:distance(place) <= NEAR then
			return index
		end
	end
end

on.death({
	monster = { "Iks Chuka", "Iks Aucar", "Iks Pututu" },
	run = function(event)
		local index = spears_near(event.position)
		if not index or groups[index] or math.random(ONE_IN) > 1 then
			return
		end
		local risen = gathering.monsters("Iks Churrascan", event.position, RISE, 2)
		local group = { risen = risen, whole = #risen == RISE }
		groups[index] = group
		after(SECONDS * 1000, function()
			gathering.disperse(gathering.left(risen))
			groups[index] = nil
		end)
	end,
})

on.death({
	monster = "Iks Churrascan",
	run = function(event)
		for index, group in pairs(groups) do
			local left = 0
			for _, one in ipairs(gathering.left(group.risen)) do
				if one ~= event.creature then
					left = left + 1
				end
			end
			if left == 0 and group.whole and not group.done then
				group.done = true
				gathering.monsters("Iks Ahpututu", event.position, 1, 1)
			end
		end
	end,
})
