-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Grimvale: liquid silver from the veins below the island, what the glowing
-- marks do for who found some, and the ways that the lions guard. Traps are
-- silvered by hand or by Maeryn, and wait for Feroxa in
-- `scripts/fights/feroxa.lua`.
local tools, quests, items = include("tools/common"), include("tools/quests"), include("items")
local grimvale, places = include("quests/grimvale"), include("quests/places")
local at = world.position
local MINUTE = 60

------------------------------------------------------------- liquid silver

local VEIN, SPENT_VEIN, SPENT_FOR = 22075, 4464, 10 * MINUTE
local LIQUID_SILVER = 22058
-- ASSUMED(15.40): the chance, from Canary; the rest was told by players.
local FINDS, REST = 40, 2 * MINUTE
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

------------------------------------------------------------ an ancient feud

local SHORTCUT = "U10_80.GrimvaleQuest.AncientFeudShortcut"

for _, way in ipairs({
	{ at(33137, 32352, 5), at(33117, 32252, 10) },
	{ at(33116, 32252, 10), at(33138, 32353, 5) },
	{ at(33092, 32314, 11), at(33090, 32280, 12) },
	{ at(33090, 32279, 12), at(33092, 32315, 11) },
}) do
	on.use({
		position = way[1],
		run = function(use)
			if not use.player:has_begun(SHORTCUT) then
				use.player:message("You are not worthy to travel by the lion's roar.")
				return
			end
			use.player:teleport(way[2])
			world.effect(way[2], "teleport")
		end,
	})
end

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
