-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Once, each character chooses an exercise weapon. Off unless the settings
-- turn it on.
local WEAPONS = { 35284, 35279, 35281, 35283, 35282, 35280, 44066 }
local CHARGES = 64400
local TAKEN = 30061 -- the number Canary keeps it by
local FIRST_TOWN = 5 -- Ab'Dendriel; those of before are of beginners

local function may_take(player)
	return player:storage(TAKEN) <= 0
end

on.login(function(player)
	if setting("toggleReceiveReward") and player:town() >= FIRST_TOWN and may_take(player) then
		player:message("You can receive an exercise weapon using command !reward", "login")
	end
end)

on.say({
	words = "!reward",
	about = "Lets you choose an exercise weapon, once.",
	run = function(player)
		if not setting("toggleReceiveReward") or player:town() < FIRST_TOWN then
			return player:refuse("There is no reward for you now.")
		elseif not may_take(player) then
			return player:refuse("You already received your exercise weapon reward!")
		end
		local names = {}
		for index, weapon in ipairs(WEAPONS) do
			names[index] = kind(weapon, "name")
		end
		player:choose({
			title = "Exercise Reward",
			text = "Choose an item.",
			options = names,
			run = function(player, index)
				-- The same window may be answered twice.
				if not may_take(player) then
					return player:refuse("You already received your exercise weapon reward!")
				end
				local text = ("You won this exercise weapon as a reward to be a %s player. Use it in a dummy!\nHave a nice game.."):format(world.name())
				if not player:receive_in_store_inbox(WEAPONS[index], CHARGES, text) then
					return player:refuse("Your store inbox has no room for it.")
				end
				player:set_storage(TAKEN, 1)
				player:message(("Congratulations, you received a %s with %d charges in your store inbox."):format(names[index], CHARGES), "look")
			end,
		})
	end,
})
