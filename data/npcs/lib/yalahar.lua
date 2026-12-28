-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The side a player takes in the ninth mission of In Service of Yalahar, with
-- Palimuth or with the Yalahari.
Yalahar = {}

function Yalahar.choose(player)
	local quest = Storage.Quest.U8_4.InServiceOfYalahar
	local with_palimuth = player:getStorageValue(quest.SideDecision) == 1
	-- A side that gave no mission has no value.
	local other = player:getStorageValue(with_palimuth and quest.BadSide or quest.GoodSide)
	if other >= 0 then
		player:addAchievement("Turncoat")
	else
		player:addAchievement(with_palimuth and "Follower of Palimuth" or "Follower of Azerus")
	end
end
