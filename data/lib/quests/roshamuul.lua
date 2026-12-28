-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What the Inquisition pays for in Lower Roshamuul: each deed is counted on
-- its own until Sandomo writes it all in his books, as gold nobody ever sees
-- and that he trades for clusters of solace.
local roshamuul = {}

local QUEST = "U10_30.RoshamuulQuest."
local RECORD = QUEST .. "Roshamuul_Gold_Record"

roshamuul.CLUSTER, roshamuul.PRICE = 20062, 100

-- What it is worth, and how Sandomo tells it.
roshamuul.deeds = {
	{ name = "Roshamuul_Mortar_Thrown", worth = 100, told = "delivered %d buckets of mortar" },
	{ name = "Roshamuul_Killed_Frazzlemaws", worth = 1, told = "killed %d frazzlemaws" },
	{ name = "Roshamuul_Killed_Silencers", worth = 1, told = "hunted %d silencers" },
	{ name = "HornsBlown", worth = 100, told = "blew %d horns before the wall" },
	{ name = "ShrinesDesecrated", worth = 10, told = "desecrated %d shrines" },
	{ name = "ChambersUsed", worth = 50, told = "lured silencers with %d resonating chambers" },
	{ name = "SightsKilled", worth = 10, told = "killed %d sights of surrender" },
}

function roshamuul.count(player, name)
	return math.max(0, player:quest(QUEST .. name))
end

function roshamuul.add(player, name)
	player:set_quest(QUEST .. name, roshamuul.count(player, name) + 1)
end

function roshamuul.earned(player)
	local gold = 0
	for _, deed in ipairs(roshamuul.deeds) do
		gold = gold + roshamuul.count(player, deed.name) * deed.worth
	end
	return gold
end

function roshamuul.record(player)
	return math.max(0, player:quest(RECORD))
end

-- Writes what was earned in the books, and starts to count anew.
function roshamuul.register(player)
	local gold = roshamuul.earned(player)
	for _, deed in ipairs(roshamuul.deeds) do
		if roshamuul.count(player, deed.name) > 0 then
			player:set_quest(QUEST .. deed.name, 0)
		end
	end
	player:set_quest(RECORD, roshamuul.record(player) + gold)
	return gold
end

-- Trades it for so many clusters: nothing and the reason if it cannot be.
function roshamuul.trade(player, clusters)
	local price = clusters * roshamuul.PRICE
	if roshamuul.record(player) < price then
		return nil, "You do not have enough inquisition gold for that."
	end
	local given, reason = player:give(roshamuul.CLUSTER, clusters)
	if given then
		player:set_quest(RECORD, roshamuul.record(player) - price)
	end
	return given, reason
end

return roshamuul
