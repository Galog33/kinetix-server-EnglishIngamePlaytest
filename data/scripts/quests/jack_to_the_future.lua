-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Jack to the Future: Jack will not believe he is no sculptor while his
-- masterpiece stands.
local tools, quests = include("tools/common"), include("tools/quests")

local POFF = 3
local STATUE, BROKEN, BROKEN_FOR, MARBLE = 2071, 2066, 2 * 60, 10426
local PROGRESS, QUESTLINE = "U8_7.JackFutureQuest.Statue", "U8_7.JackFutureQuest.QuestLine"

quests.want("pick", {
	position = world.position(33277, 31754, 7),
	run = function(use, _, tile)
		local player, statue = use.player, tile:item(STATUE)
		if not statue or player:quest(PROGRESS) ~= 1 then
			return false
		end
		tools.change_for(BROKEN_FOR, statue, BROKEN)
		world.effect(tile.position, POFF)
		player:hand(MARBLE)
		player:set_quest(PROGRESS, 2)
		player:set_quest(QUESTLINE, player:quest(QUESTLINE) + 1)
	end,
})
