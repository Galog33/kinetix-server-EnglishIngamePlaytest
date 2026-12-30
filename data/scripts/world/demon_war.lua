-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Demon Wars below Edron: the Shaburak in the west and the Askarak in the
-- east. Once many more of one side fall in a day, the other calls its lords and
-- then its princes.
-- ASSUMED(15.40): that the side which lost fewer is the one in advantage, that
-- nothing changes on a day without a clear winner, and who gives its place to
-- the leaders. The numbers are those told on TibiaWiki.
local changes = include("world_changes")

local STEP, LEAP = 100, 400
local LORD_IN, PRINCE_IN = 4, 7 -- one place in so many

-- Below zero the Shaburak lead, above it the Askarak: one step, lords; two,
-- princes too.
local lead = changes.counter("demon_war.lead")
local sides = {
	shaburak = { sign = -1, fallen = changes.counter("demon_war.shaburak"), name = "Shaburak" },
	askarak = { sign = 1, fallen = changes.counter("demon_war.askarak"), name = "Askarak" },
}
-- The upper floors of each tower.
sides.shaburak.tower = world.region({ areas = { { 33200, 31895, 33243, 31965, 12, 13 } } })
sides.askarak.tower = world.region({ areas = { { 33244, 31895, 33320, 31965, 12, 13 } } })

for _, side in pairs(sides) do
	on.death({
		monster = { side.name .. " Demon", side.name .. " Lord", side.name .. " Prince" },
		run = function()
			side.fallen.add()
		end,
	})
end

changes.daily("demon_war", {
	judge = function()
		local difference = sides.shaburak.fallen.get() - sides.askarak.fallen.get()
		sides.shaburak.fallen.set(0)
		sides.askarak.fallen.set(0)
		if math.abs(difference) < STEP then
			return
		end
		local way = difference > 0 and 1 or -1
		local steps = lead.get() == 0 and math.abs(difference) > LEAP and 2 or 1
		lead.set(math.max(-2, math.min(2, lead.get() + way * steps)))
	end,
	apply = function()
		for _, side in pairs(sides) do
			local stage = math.max(0, lead.get() * side.sign)
			local common = side.name:lower() .. " demon"
			side.tower:change_births(function(name, nth)
				if name ~= common then
					return nil
				elseif stage == 2 and nth % PRINCE_IN == 0 then
					return side.name .. " Prince"
				elseif stage >= 1 and nth % LORD_IN == 0 then
					return side.name .. " Lord"
				end
			end)
		end
	end,
})

changes.tell("Demon War", function()
	local stage = lead.get()
	local name = stage < 0 and "Shaburak" or "Askarak"
	if stage == 0 then
		return "The demon war is in a stalemate once again."
	elseif math.abs(stage) == 1 then
		return ("The %s demons are in advantage right now."):format(name)
	end
	return ("The %s have summoned their leaders and dominate the complex."):format(name)
end)
