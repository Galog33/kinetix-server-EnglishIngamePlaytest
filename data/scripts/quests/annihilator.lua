-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Annihilator: four players against six angry demons.
local places, doorway = include("quests/places"), include("doorway")
local LEVER, PULLED = places.LEVER, places.PULLED
local at = world.position

local LEVEL = 100
-- With true, one team until the server opens again; with false, the next one
-- pulls the lever back.
local ONCE_A_DAY = true

local REWARD = "U7_24.TheAnnihilator.Reward"
local room = world.region({ areas = { { 33217, 31655, 33225, 31663, 13 } } })
local starts = {
	{ from = at(33225, 31671, 13), to = at(33222, 31659, 13) },
	{ from = at(33224, 31671, 13), to = at(33221, 31659, 13) },
	{ from = at(33223, 31671, 13), to = at(33220, 31659, 13) },
	{ from = at(33222, 31671, 13), to = at(33219, 31659, 13) },
}
local demons = {
	at(33219, 31657, 13), at(33221, 31657, 13), at(33223, 31659, 13),
	at(33224, 31659, 13), at(33220, 31661, 13), at(33222, 31661, 13),
}

-- Who goes, or nobody and why not.
local function team()
	local players = {}
	for index, start in ipairs(starts) do
		for _, creature in ipairs(world.tile(start.from):creatures()) do
			if creature:is_player() then
				players[index] = creature
			end
		end
		if not players[index] then
			return nil, "Four players are required to start the quest."
		elseif players[index]:level() < LEVEL then
			return nil, ("All the players need to be level %d or higher."):format(LEVEL)
		end
	end
	return players
end

on.use({
	position = at(33226, 31671, 13),
	run = function(use)
		local player, lever = use.player, use.item
		if lever:type() == PULLED and ONCE_A_DAY then
			return player:refuse("Sorry, not possible.")
		elseif lever:type() ~= LEVER and lever:type() ~= PULLED then
			return false
		elseif #room:players() > 0 then
			return player:message("A team is already inside the quest room.")
		elseif lever:type() == PULLED then
			room:remove_monsters()
			lever:become(LEVER)
			return
		end
		local players, missing = team()
		if not players then
			return player:message(missing)
		end
		lever:become(PULLED)
		room:remove_monsters()
		for _, demon in ipairs(demons) do
			world.monster("Angry Demon", demon)
		end
		for index, member in ipairs(players) do
			member:teleport(starts[index].to)
			world.effect(starts[index].to, "teleport")
		end
	end,
})

-- Who has the reward does not come back.
doorway.restrict({ { 5113, 5114 } }, "The door seems to be sealed against unwanted intruders.", function(player)
	return player:quest(REWARD) ~= 1
end, 10102)
