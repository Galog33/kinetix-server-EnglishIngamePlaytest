-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Scraps of a radiant attire make an outfit of an illuminated warrior, for who
-- won the three fights of Make Believe. The amounts were told by players.
-- ASSUMED(15.40): that it is done by using the scraps.
local SCRAPS, ATTIRE = 54640, "Illuminated Warrior"
local BOSSES = { "Mimar Haffar", "Maior Domus", "Phosphorus" }
local steps = {
	{ costs = 2500, says = "The scraps become the attire of an illuminated warrior." },
	{ addon = 1, costs = 1250, says = "The scraps become a part of your radiant attire." },
	{ addon = 2, costs = 1250, says = "The scraps complete your radiant attire." },
}

local function next_step(player)
	for _, step in ipairs(steps) do
		if not player:has_outfit(ATTIRE, step.addon) then
			return step
		end
	end
end

on.use({
	type = SCRAPS,
	run = function(use)
		local player = use.player
		for _, name in ipairs(BOSSES) do
			if player:difficulty_beaten(name) == 0 then
				return player:refuse(("You have to defeat %s first."):format(name))
			end
		end
		local step = next_step(player)
		if not step then
			return player:refuse("Your radiant attire is complete.")
		elseif not player:take(SCRAPS, step.costs) then
			return player:refuse(("You need %d scraps of a radiant attire."):format(step.costs))
		end
		player:give_outfit(ATTIRE, step.addon)
		player:message(step.says)
		world.effect(player:position(), "holy")
	end,
})
