-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Tinder Box Quest of Chyllfroest: an ursagrodon in a block of ice, only
-- in April.
local findings = include("quests/findings")
local at = world.position

local TINDER = "U10_37.TinderBoxQuestChyllfroest."
local CLOSED = "This can only be used between 1st of April and 1st of May."

local function in_season()
	local today = date("*t")
	return today.month == 4 or (today.month == 5 and today.day == 1)
end

on.step_in({
	action_id = 50000,
	run = function(step)
		local player = step.creature
		if player:is_player() and not in_season() then
			player:teleport(at(32063, 31091, 7))
			world.effect(player:position(), "teleport")
			player:message("You cannot pass here outside the period from April 1st to May 1st.")
		end
	end,
})

local BOX, HORN, MELTING_HORN = 20357, 20356, 20355
local ONCE_EVERY = 20 * 60 * 60

on.use({
	position = at(32085, 31025, 1),
	run = function(use)
		local player = use.player
		if not in_season() then
			player:refuse(CLOSED)
		elseif player:quest(TINDER .. "Reward") >= time() then
			player:refuse("The pile of bones is empty.")
		else
			findings.take(player, {
				gives = { { BOX, 1 } },
				found = "You have found a tinder box.",
				taken = function()
					player:set_quest(TINDER .. "Reward", time() + ONCE_EVERY)
				end,
			})
		end
	end,
})

on.use({
	type = BOX,
	run = function(use)
		local horn = use.target
		if not horn or not horn:is_item() or horn:type() ~= HORN then
			return false
		end
		if use.item:remove(1) then
			horn:become(MELTING_HORN)
		end
	end,
})

-- The block as it melts, and what the player reads as it gets there.
local BLOCK, HALF, FEET, NOTHING = 20358, 20359, 20360, 20361
local WORKS, FREEZES_AFTER = 10, 10 * 60 -- percent, and seconds
local MOUNT, OBEDIENCE = "Ursagrodon", TINDER .. "Obedience"
local melting = {
	[BLOCK] = { HALF, "You managed to melt about half of the ice blook. Quickly now, it's ice cold here and the ice block could freeze over again." },
	[HALF] = { FEET, "You managed to melt almost the whole block, only the feet of the creature are still stuck in the ice. Finish the job!" },
	[FEET] = { NOTHING, "The freed ursagrodon look at you with glowing, obedient eyes." },
}

on.use({
	type = MELTING_HORN,
	run = function(use)
		local player, ice = use.player, use.target
		local melts = ice and ice:is_item() and melting[ice:type()]
		if not in_season() then
			player:refuse(CLOSED)
			return
		elseif not melts then
			return false
		elseif player:has_mount(MOUNT) then
			player:message("You already have the obedience of ursagrodon.")
			return
		end
		local place, worked = ice:position(), math.random(100) <= WORKS
		local into, text = melts[1], melts[2]
		if not worked then
			into, text = NOTHING, "The ice cracked and the frozen creature with it - be more careful next time!"
		end
		if into == NOTHING and not use.item:remove(1) then
			return false
		end
		ice:become(into)
		player:message(text)
		if into ~= NOTHING then
			return
		end
		if worked then
			player:give_mount(MOUNT)
			player:set_quest(OBEDIENCE, 1)
		end
		after(FREEZES_AFTER * 1000, function()
			local tile = world.tile(place)
			local gone = tile and tile:item(NOTHING)
			if gone then
				gone:become(BLOCK)
			end
		end)
	end,
})
