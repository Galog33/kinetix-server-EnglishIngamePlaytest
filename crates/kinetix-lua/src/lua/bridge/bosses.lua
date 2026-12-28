-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What bosses leave, which follows the difficulty of their fight.
local kinetix, parts = ...
local native, classes = kinetix.native, parts.classes
local old, all = classes.old, classes.all

local bosses = {}

local FIRST = 1 -- the difficulty of one that scripts of the staff brought

function Monster:setDropLoot(leaves)
	native.set_barren(self, not leaves)
	return true
end

-- Whether defeating it counts for the bosstiary.
function Monster:setBosstiaryProgress(counts)
	native.set_counted(self, counts ~= false)
	return true
end

local function share(who)
	local monster, rules = old(who), parts.difficulty
	local kind, name = monster:getType(), monster:getName()
	local level = kind:isRewardBoss() and rules.knows(name) and (kinetix.level_of_boss(who) or FIRST)
	if not level or level == 0 then
		return
	end
	local fighters, race = all(native.fighters(who)), kind:raceId()
	local items, odds = {}, {}
	for index, player in ipairs(fighters) do
		items[index], odds[index] = rules.odds(player, name, race, level)
	end
	local found = native.share_spoils(who, rules.loot_times(level), fighters, items, odds)
	for index, player in ipairs(fighters) do
		rules.note_loot(player, name, race, found[index])
	end
end

-- If this goes wrong, the engine shares what it usually does.
function bosses.fell(who)
	if not native.monster_key(who) then
		return
	end
	for _, it in ipairs({ { "share what a boss left", share }, { "end the fight of a boss", kinetix.boss_fell } }) do
		local ok, reason = pcall(it[2], who)
		if not ok then
			native.log("error", ("could not %s: %s"):format(it[1], tostring(reason)))
		end
	end
end

return bosses
