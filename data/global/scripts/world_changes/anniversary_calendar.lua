-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Desmond Cheers stands in the depot of Thais only while the Anniversary Calendar runs.
-- ASSUMED(15.40): the exact tile; the news only says "Thais' depot"
local NAME = "Desmond Cheers"
local PLACE = Position(32347, 32222, 6)

local here

local function update()
	local npc = here and Npc(here)
	if Game.isCalendarOpen() == (npc ~= nil) then
		return
	end
	if npc then
		npc:remove()
		here = nil
		return
	end
	npc = Game.createNpc(NAME, PLACE)
	if npc then
		here = npc:getId()
		npc:setMasterPos(PLACE)
	else
		logger.error("[AnniversaryCalendar] could not create {}", NAME)
	end
end

local startup = GlobalEvent("AnniversaryCalendarNpcStartup")
function startup.onStartup()
	update()
	return true
end
startup:register()

local check = GlobalEvent("AnniversaryCalendarNpcCheck")
function check.onThink()
	update()
	return true
end
check:interval(60000)
check:register()
