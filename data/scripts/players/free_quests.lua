-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Opens the quests of `systems/free-quests` to a character, once for each
-- stage told in the settings. What it already did beyond that stays.
local wanted = system("free-quests/free-quests")
local STAGE_DONE = 30057 -- the numbers Canary keeps these by
local OUTFITS_BEGAN = 50960

-- "U8_0.TheIceIslands.Questline" for each value, however deep it is.
local values = {}
local function gather(from, prefix)
	for name, value in pairs(from) do
		if type(value) == "table" then
			gather(value, prefix .. name .. ".")
		else
			values[prefix .. name] = value
		end
	end
end
gather(wanted.quests or {}, "")

local outfits = {}
on.startup(function()
	for _, name in ipairs(wanted.outfits or {}) do
		if world.has_look("outfits", name) then
			outfits[#outfits + 1] = name
		else
			log.warn(("free-quests: there is no outfit '%s'"):format(name))
		end
	end
end)

on.login(function(player)
	local stage = setting("freeQuestStage")
	if not setting("toggleFreeQuest") or player:storage(STAGE_DONE) == stage then
		return
	end
	player:message("Adding free access quests to your character.", "look")
	-- Once the client has drawn the game.
	after(500, function()
		if not player:exists() then
			return
		end
		player:grant_quests(values)
		player:set_storage(OUTFITS_BEGAN, 1)
		for _, outfit in ipairs(outfits) do
			player:give_outfit(outfit)
		end
		player:set_storage(STAGE_DONE, stage)
		player:message("Adding free quests completed.", "look")
	end)
end)
