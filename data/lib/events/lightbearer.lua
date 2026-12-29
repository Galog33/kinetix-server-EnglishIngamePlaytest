-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Lightbearer: the ten basins, who lit them and what Lucius trades. The
-- flames and the hall of the prizes are in scripts/events/the_lightbearer.lua.
local world_quest = include("events/world_quest")
local rules = system("events/parties").the_lightbearer
local at = world.position

local lightbearer = {}

lightbearer.TORCH, lightbearer.SHARD = 9042, 9615
lightbearer.GOLD, lightbearer.SHARDS_A_YEAR = rules.gold, rules.shards_a_year
lightbearer.LUCIUS_AT = at(32836, 31130, 7) -- the Magician Quarter of Yalahar
lightbearer.HALL = at(32441, 31850, 12)
local GOLD_COIN, PLATINUM, CRYSTAL = 3031, 3035, 3043

-- ASSUMED(15.40): the exact places; the sources only name the regions.
lightbearer.basins = {
	{ name = "Dwacatra", at = at(32453, 31969, 10), monster = "Bride of Night" },
	{ name = "Hellgate", at = at(32676, 31655, 10), monster = "Nightslayer" },
	{ name = "the Plains of Havoc", at = at(32781, 32261, 7), monster = "Midnight Warrior" },
	{ name = "the Formorgar Glacier", at = at(32155, 31131, 7), monster = "Bane of Light" },
	{ name = "the Tarpit Tomb", at = at(33377, 32810, 8), monster = "Doomsday Cultist" },
	{ name = "Drefia", at = at(32988, 32439, 9), monster = "Acolyte of Darkness" },
	{ name = "the Hero Cave", at = at(33320, 31592, 10), monster = "Herald of Gloom" },
	{ name = "the Forbidden Lands", at = at(32969, 32530, 7), monster = "Midnight Spawn" },
	{ name = "Ramoa", at = at(31929, 32578, 10), monster = "Shadow Hound" },
	{ name = "the Magician Quarter", at = at(32841, 31136, 8), monster = "Duskbringer" },
}

lightbearer.quest = world_quest.new("lightbearer", {
	event = "The Lightbearer", needed = 1, days = rules.days,
	-- The world did it if no basin went out until the end.
	finish = function(quest)
		if quest:get("failed") == 0 and not quest:is_done() then
			quest:add(1)
		end
	end,
})
local quest = lightbearer.quest

function lightbearer.has_failed()
	return quest:get("failed") ~= 0
end

-- How many basins a player lit in the last edition.
function lightbearer.count_lit(player)
	local lit = 0
	for index in ipairs(lightbearer.basins) do
		lit = lit + (quest:mark(player, "basin." .. index) and 1 or 0)
	end
	return lit
end

-- Whether it lit all of them, in a year in which the world did it.
function lightbearer.is_true_bearer(player)
	return quest:is_done() and lightbearer.count_lit(player) == #lightbearer.basins
end

-- Whether the hall of the prizes is open for a player.
function lightbearer.may_claim(player)
	return not quest.is_on and quest:is_done() and quest:is_recent() and lightbearer.count_lit(player) > 0
end

------------------------------------------------------------------- the trade

-- How many shards a player may trade for experience now, and what for.
function lightbearer.offer(player)
	if quest.is_on or not quest:is_done() or not quest:is_recent() then
		return 0, 0
	end
	local left = rules.shards_a_year - (quest:mark(player, "traded") or 0)
	local shards = math.max(0, math.min(left, player:carries(lightbearer.SHARD)))
	return shards, shards * rules.experience * player:level()
end

function lightbearer.trade_for_experience(player)
	local shards, experience = lightbearer.offer(player)
	if shards == 0 or not player:take(lightbearer.SHARD, shards) then
		return false
	end
	quest:set_mark(player, "traded", (quest:mark(player, "traded") or 0) + shards)
	player:gain_experience(experience)
	return true
end

function lightbearer.trade_for_gold(player)
	local shards = player:carries(lightbearer.SHARD)
	if shards == 0 then
		return false
	end
	local gold, coins = shards * rules.gold, {}
	for _, coin in ipairs({ { CRYSTAL, 10000 }, { PLATINUM, 100 }, { GOLD_COIN, 1 } }) do
		local count = math.floor(gold / coin[2])
		gold = gold - count * coin[2]
		if count > 0 then
			coins[#coins + 1] = { coin[1], count }
		end
	end
	return player:exchange({ carried = { { lightbearer.SHARD, shards } }, gives = coins }) ~= nil
end

return lightbearer
