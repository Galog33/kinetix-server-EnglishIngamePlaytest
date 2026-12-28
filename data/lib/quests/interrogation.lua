-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The guards of Thais whose loyalty The Inquisition has tested, by asking them
-- the questions of the field guide in their order.
local QUEST = "U8_2.TheInquisitionQuest."
local MISSION, ALL = QUEST .. "Mission01", 6

local interrogation = {}

-- The answers of a guard. `name` is its mark in the quest, and `questions` are
-- { word, answer } in order.
function interrogation.of(name, questions)
	local mark, first, last = QUEST .. name .. "Guard", nil, nil
	for index, question in ipairs(questions) do
		local answer = { question[1], text = question[2] }
		if last then
			last.answers = { answer }
		else
			first = answer
		end
		last = answer
		if index == #questions then
			answer.reset = true
			answer.action = function(player)
				local own = player:own()
				if own:quest(mark) < 1 then
					own:set_quest(mark, 1)
					own:set_quest(MISSION, math.min(own:quest(MISSION) + 1, ALL))
					world.effect(own:position(), "holy area")
				end
			end
		end
	end
	first.when = function(player)
		local own = player:own()
		return own:quest(mark) < 1 and own:quest(MISSION) >= 1
	end
	return { first }
end

return interrogation
