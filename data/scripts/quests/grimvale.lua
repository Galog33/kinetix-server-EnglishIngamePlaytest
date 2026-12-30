-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Grimvale: the purple nightshade that blooms while the moon is full, liquid
-- silver from the veins below the island, what the glowing marks do for who
-- found some, and the were-creatures that count for the people there. Traps are
-- silvered by hand or by Maeryn, and wait for Feroxa in
-- `scripts/fights/feroxa.lua`.
local tools, quests, items = include("tools/common"), include("tools/quests"), include("items")
local grimvale, places, hunts = include("quests/grimvale"), include("quests/places"), include("quests/hunts")
local at = world.position
local MINUTE = 60

------------------------------------------------------------- liquid silver

local VEIN, SPENT_VEIN, SPENT_FOR = 22075, 4464, 10 * MINUTE
local LIQUID_SILVER = 22058
-- ASSUMED(15.40): the chance, as players counted it (26.67%); they told the
-- rest too.
local FINDS, REST = 27, 2 * MINUTE
local READY_AT, MAY_USE_MARK = "quests.grimvale.silver_at", "quests.grimvale.mark"

-- ASSUMED(15.40): where they are. Players only tell that it is the third floor
-- below the island, and the map has none.
local VEINS = {
	at(33403, 31559, 10), at(33420, 31583, 10), at(33397, 31584, 10), at(33414, 31593, 10),
	at(33409, 31578, 10), at(33436, 31607, 10),
}

on.startup(function()
	for _, place in ipairs(VEINS) do
		places.change(SPENT_VEIN, VEIN, place)
	end
end)

quests.want("pick", {
	type = VEIN,
	run = function(use, vein)
		local player = use.player
		if not grimvale.is_full_moon() then
			player:message("Only in the light of the full moon, these strange veins of unique silver will liquify and be soft enough to be mined.")
			return
		elseif (player:data(READY_AT) or 0) > time() then
			player:message(
				"You are still exhausted from earlier attempts. Getting liquid silver out of the mountain "
					.. "needs concentration and a steady hand."
			)
			return
		end
		player:set_data(READY_AT, time() + REST)
		if math.random(100) > FINDS then
			player:message(
				"Even after a thorough and frustrating search you could not find enough liquified silver "
					.. "in this vein to fill a flask."
			)
			return
		end
		player:hand(LIQUID_SILVER)
		player:set_data(MAY_USE_MARK, true)
		tools.change_for(SPENT_FOR, vein, SPENT_VEIN)
		player:message(
			"Carefully you gather some of the liquified silver from this vein in a small flask. "
				.. "You now feel strangely affected to the moon."
		)
	end,
})

local TRAPS, SILVERED_TRAP = { [3481] = true, [3482] = true }, 22074

on.use({
	type = LIQUID_SILVER,
	run = function(use)
		local target = use.target
		if not (target and target:is_item() and TRAPS[target:type()]) then
			return false
		end
		use.item:remove(1)
		target:become(SILVERED_TRAP)
		world.effect(use.at, "poff")
	end,
})

----------------------------------------------------------- the glowing marks

-- Each vial of silver allows one of them once.
on.step_in({
	type = { 22076, 22077 },
	run = function(step)
		local player = step.creature
		if not player:is_player() or not player:data(MAY_USE_MARK) then
			return
		end
		player:set_data(MAY_USE_MARK, nil)
		if step.item:type() == 22076 then
			player:heal(250)
			world.effect(step.position, "green magic")
			player:message("The mythic fires beneath your feet heal you.")
		else
			player:hasten({ plus = 90, lasts = MINUTE })
			world.effect(step.position, "blue magic")
			player:message("The mythic fires beneath your feet strengthen you.")
		end
	end,
})

----------------------------------------------------- the purple nightshade

local BUDDING, BLOOMING, GROWS_IN = 22063, 22064, 30 * MINUTE
local NIGHTSHADES = { at(33353, 31687, 8), at(33314, 31638, 9), at(33384, 31635, 9) }
local picked = {} -- when each was, as a key by number

local function bloom()
	local full = grimvale.is_full_moon()
	for number, place in ipairs(NIGHTSHADES) do
		if full and (picked[number] or 0) + GROWS_IN <= time() then
			places.change(BUDDING, BLOOMING, place)
		else
			places.change(BLOOMING, BUDDING, place)
		end
	end
end

on.startup(function()
	for _, place in ipairs(NIGHTSHADES) do
		places.put(BUDDING, place)
	end
	bloom()
end)
on.every(MINUTE, bloom)

for number, place in ipairs(NIGHTSHADES) do
	on.use({
		position = place,
		run = function(use)
			local player = use.player
			if use.item:type() ~= BLOOMING then
				player:message("This purple nightshade is currently not blooming. No blossoms can be harvested.")
				return
			end
			local given, reason = player:give(grimvale.BLOSSOM)
			if not given then
				return player:refuse(reason)
			end
			picked[number] = time()
			use.item:become(BUDDING)
			grimvale.begin_moon(player)
			player:message("You pick the large blooming blossom from the stem of this purple nightshade.")
		end,
	})
end

hunts.each({
	monster = { "Werebadger", "Werebear", "Wereboar", "Werefox", "Werewolf" },
	run = function(player)
		if grimvale.get(player, "Moon") == grimvale.MOON_BEGUN and grimvale.get(player, "Beasts") < grimvale.BEASTS then
			grimvale.set(player, "Beasts", grimvale.get(player, "Beasts") + 1)
		end
	end,
})

------------------------------------------------------------------ the helmet

-- Moonlight crystals wake up what lies in the helmet and the figurine. What
-- the helmet becomes was chosen before.
local CRYSTALS, SLEEPING, AWAKE, HELMET = 22083, 22060, 22061, 22062
local CHOICE, helmets = "U10_80.GrimvaleQuest.WereHelmetEnchant", {
	[0] = 24783, 24783, 22132, 22128, 22130, 22129, -- magic, distance, club, axe and sword
}

quests.use_on(CRYSTALS, {
	type = { SLEEPING, HELMET }, carried = true,
	run = function(use, target)
		local into = AWAKE
		if target:type() == HELMET then
			into = helmets[use.player:quest(CHOICE)]
		end
		if not into then
			return false
		end
		items.trade(use.player, { items = { use.item, target }, gives = { { into, 1 } } })
	end,
})
