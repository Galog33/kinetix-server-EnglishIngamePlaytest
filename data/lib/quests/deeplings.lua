-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- How far the Deeplings world change is. Everyone together takes it further, and
-- what is reached counts when the next day begins.
local deeplings = {}

deeplings.WANTED = 200 -- points for the next stage
-- ASSUMED(15.40): the days of the last stage; players tell that it is some.
deeplings.LAST_STAGE_DAYS = 7

local STAGE, POINTS, SINCE, TODAY, CYCLE = "deeplings.stage", "deeplings.points", "deeplings.since", "deeplings.day", "deeplings.cycle"

function deeplings.stage()
	return world.data(STAGE) or 1
end

function deeplings.points()
	return world.data(POINTS) or 0
end

function deeplings.add_points(amount)
	world.set_data(POINTS, deeplings.points() + amount)
end

-- One more each time that the hearts are wanted again.
function deeplings.cycle()
	return world.data(CYCLE) or 1
end

local function begin(stage)
	world.set_data(STAGE, stage)
	world.set_data(SINCE, 0)
	world.set_data(POINTS, 0)
	if stage == 1 then
		world.set_data(CYCLE, deeplings.cycle() + 1)
	end
end

-- Told each day, and as the server starts, which may be the same day again.
function deeplings.next_day(day)
	if world.data(TODAY) == day then
		return
	end
	world.set_data(TODAY, day)
	local enough = deeplings.points() >= deeplings.WANTED
	local days = (world.data(SINCE) or 0) + 1
	world.set_data(SINCE, days)
	if deeplings.stage() < 3 then
		if enough then
			begin(deeplings.stage() + 1)
		end
	elseif days >= deeplings.LAST_STAGE_DAYS then
		begin(enough and 2 or 1)
	end
end

return deeplings
