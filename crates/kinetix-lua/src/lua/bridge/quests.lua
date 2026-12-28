-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The quest log: the engine follows each mission; scripts have the words.
local kinetix, parts = ...
local native = kinetix.native

local quests = {}

-- Hands the quests of the content to the engine.
function quests.after_library()
	for _, problem in ipairs(native.set_quests(rawget(_G, "Quests") or {})) do
		native.log("warn", "quest log: " .. problem)
	end
end

-- A mission has one text, or one for each value of its storage. A text may be
-- a function that is given the player.
function kinetix.hooks.mission(who, quest, index)
	local player = parts.classes.old(who)
	local mission = Quests[quest].missions[index]
	local text = mission.description
	if not text then
		local value = player:getStorageValue(mission.storageId)
		text = mission.states[value] or mission.states[mission.endValue]
	end
	return tostring(type(text) == "function" and text(player) or text or "")
end

return quests
