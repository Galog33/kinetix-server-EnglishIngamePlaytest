-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What else holy water is for: the graves of Rest in Hallowed Ground, north of
-- Edron, and the antler talisman of the tainted souls.
local tools = include("tools/quests")

local TALISMAN, SACRED_TALISMAN = 22008, 22009

tools.want("holy water", {
	type = TALISMAN,
	run = function(use, talisman)
		if use.item:remove(1) then
			talisman:become(SACRED_TALISMAN)
			use.player:message("You besprinkle the antler talisman with holy water. It glitters faintly.")
			world.effect(use.player:position(), "green magic")
		end
	end,
})

local QUEST = "U8_1.RestInHallowedGround."
local QUESTLINE, BLESSED = QUEST .. "Questline", QUEST .. "HolyWater"
local FIRST_GRAVE, GRAVES, EMPTY_VIAL = 4208, 15, 2874

local graves = {}
for number = 0, 15 do
	graves[number + 1] = FIRST_GRAVE + number
end

tools.want("holy water", {
	action_id = graves,
	run = function(use, grave)
		local player = use.player
		local seen = QUEST .. "Graves.Grave" .. grave:action_id() - FIRST_GRAVE + 1
		if player:quest(QUESTLINE) ~= 3 or player:quest(seen) == 1 then
			return false
		end
		player:set_quest(seen, 1)
		world.effect(grave:position(), "blue magic")
		local blessed = player:quest(BLESSED) + 1
		player:set_quest(BLESSED, blessed)
		if blessed >= GRAVES then
			player:set_quest(QUESTLINE, 4)
			use.item:become(EMPTY_VIAL)
		end
	end,
})
