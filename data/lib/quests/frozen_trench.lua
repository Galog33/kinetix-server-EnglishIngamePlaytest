-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Frozen Trench, a mission of the Explorer Society: what became of the
-- explorer lost below the ice of Tyrsung. Lurik gives it to who brought the
-- logbook from Calassa and came to the last mission of the Ice Islands.
local trench = {}

local STATE = "quests.frozen_trench"
trench.SENT, trench.FOUND, trench.DONE = 1, 2, 3

-- ASSUMED(15.40): most of what Lurik says; of it players wrote down only the
-- place of the ship and how he takes the news.
trench.offer = "One of our explorers has not come back from a dive near Tyrsung. Would you look for him?"
trench.tells = {
	"Travel to Tyrsung. The ship of the Venorean hunters should anchor there. They have no idea that they stopped right over the Frozen Trench. ...",
	"Take a helmet of the deep with you, dive there and find out what happened to our explorer.",
}
trench.waits = "Our explorer is still missing. Dive into the Frozen Trench below the ship at Tyrsung and find out what happened."
trench.thanks = {
	"These are horrible news. I wonder if there was a malfunction of the diving helmet ...",
	"You have done a great service to the society. From now on you may call yourself a sea scout.",
}

local LOGBOOK_BROUGHT, LAST_MISSION = 3, 35

function trench.at(player)
	return player:data(STATE) or 0
end

function trench.may_begin(player)
	return trench.at(player) == 0
		and player:quest("U7_6.ExplorerSociety.CalassaQuest") >= LOGBOOK_BROUGHT
		and player:quest("U8_0.TheIceIslands.Questline") >= LAST_MISSION
end

function trench.begin(player)
	player:set_data(STATE, trench.SENT)
end

function trench.find(player)
	if trench.at(player) ~= trench.SENT then
		return false
	end
	player:set_data(STATE, trench.FOUND)
	return true
end

function trench.report(player)
	player:set_data(STATE, trench.DONE)
	player:achieve("Sea Scout")
end

return trench
