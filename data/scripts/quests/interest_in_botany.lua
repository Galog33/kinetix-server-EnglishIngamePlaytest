-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- An Interest in Botany: two plants of Zao for the almanach of Rabaz.
local quests = include("tools/quests")

local QUEST, ALMANACH = "U8_6.AnInterestInBotany.Questline", 11699

for _, plant in ipairs({
	{
		type = 10735, from = 1,
		says = "The plant feels cold but dry and very soft. You streak the plant gently with your knife and put a fragment in the almanach.",
	},
	{
		type = 10697, from = 2,
		says = "You cut a leaf from a branch and put it in the almanach. It smells strangely sweet and awfully bitter at the same time.",
	},
}) do
	quests.want("obsidian_knife", {
		type = plant.type,
		run = function(use)
			local player = use.player
			if player:quest(QUEST) ~= plant.from or player:carries(ALMANACH) < 1 then
				return false
			end
			player:set_quest(QUEST, plant.from + 1)
			player:say(plant.says)
		end,
	})
end
