-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Spider eggs crack when used, and something may crawl out. Those of Tibia
-- Tales, Against the Spider Cult, always hold a giant spider.
local tools = include("tools/common")

local POFF = 3
-- What each kind of egg leaves. ASSUMED(15.40): the time, from what the file
-- of items says about one of them.
local remains, BACK_AFTER = { [181] = 211, [233] = 234 }, 3 * 60

-- Of 715 eggs that players counted.
local COUNTED = 715
local hatched = { { "Tarantula", 7 }, { "Poison Spider", 82 }, { "Spider", 283 } }

local CULT = "U8_1.TibiaTales.AgainstTheSpiderCult"
local STARTED, ENOUGH = 1, 5
-- Which of the four the player broke, one bit for each.
local WHICH = "quests.spider_cult.eggs"
-- In the middle of the four.
local lair = world.position(33181, 31869, 12)
local eggs = {
	world.position(33173, 31869, 12),
	world.position(33178, 31862, 12),
	world.position(33178, 31873, 12),
	world.position(33188, 31868, 12),
}

local function count_egg(player, number)
	local done, which = player:quest(CULT), player:data(WHICH) or 0
	-- Doing the mission from the start forgets what was before.
	if done == STARTED then
		which = 0
	end
	local this = 2 ^ (number - 1)
	if done >= STARTED and done < ENOUGH and bit.band(which, this) == 0 then
		player:set_data(WHICH, bit.bor(which, this))
		player:set_quest(CULT, done + 1)
	end
end

local function hatch(at)
	local drawn = math.random(COUNTED)
	for _, one in ipairs(hatched) do
		drawn = drawn - one[2]
		if drawn <= 0 then
			world.monster(one[1], at)
			return
		end
	end
end

on.use({
	type = { 181, 233 },
	run = function(use)
		local egg, at = use.item, use.item:position()
		if not at or egg:unique_id() ~= 0 or egg:action_id() ~= 0 then
			return false
		elseif not tools.change_for(BACK_AFTER, egg, remains[egg:type()]) then
			return false
		end
		world.effect(at, POFF)
		for number, place in ipairs(eggs) do
			if at == place then
				count_egg(use.player, number)
				world.monster("Giant Spider", lair)
				return true
			end
		end
		hatch(at)
	end,
})
