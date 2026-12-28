-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Titles for how something was done, and the points of the highscore of
-- Goshnar.
local GOSHNAR = {
	["Goshnar's Malice"] = 1,
	["Goshnar's Hatred"] = 1,
	["Goshnar's Spite"] = 1,
	["Goshnar's Cruelty"] = 1,
	["Goshnar's Greed"] = 1,
	-- The last one changes its form in the fight; nothing hurts the purple one.
	["Goshnar's Megalomania Blue"] = 10,
	["Goshnar's Megalomania Green"] = 10,
}

-- Who gave the last blow and who hurt it the most, itself or by a summon.
local function winners(event)
	local found = {}
	for _, one in ipairs({ event.killer or false, event.worst or false }) do
		local player = one and (one:master() or one)
		if player and player:is_player() and player ~= found[1] then
			found[#found + 1] = player
		end
	end
	return found
end

for boss, points in pairs(GOSHNAR) do
	on.death({
		monster = boss,
		run = function(event)
			for _, player in ipairs(winners(event)) do
				player:set_data("totals.goshnar_taint", (player:data("totals.goshnar_taint") or 0) + points)
			end
		end,
	})
end

-- "Challenged Ahau, guardian of Iksupan, in traditional Iks warrior attire."
local CHALLENGER_OF_THE_IKS = 79
local IKS_ATTIRE = { [1] = 40532, [4] = 40533, [7] = 40531, [8] = 40534 } -- by slot

on.death({
	monster = "Ahau",
	run = function(event)
		for _, player in ipairs(winners(event)) do
			local dressed = true
			for slot, kind in pairs(IKS_ATTIRE) do
				local item = player:worn(slot)
				dressed = dressed and item ~= nil and item:type() == kind
			end
			if dressed then
				player:give_title(CHALLENGER_OF_THE_IKS)
			end
		end
	end,
})

-- Every dish of Jean Pierre.
local CHOMPMEISTER, ALL_DISHES = 83, 16

on.login(function(player)
	if player:quest("U8_5.HotCuisineQuest.QuestLog") >= ALL_DISHES then
		player:give_title(CHOMPMEISTER)
	end
end)
