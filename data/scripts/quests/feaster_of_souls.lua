-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The ways of Feaster of Souls, and what is kept of its bosses. The fights are
-- in `../fights/feaster_of_souls.lua` and `../fights/brain_head.lua`.
local hunts, passages = include("quests/hunts"), include("quests/passages")

local at = world.position
local QUEST = "U12_30.FeasterOfSouls."
local LEAST_LEVEL = 250

------------------------------------------------------------------- the bosses

local KILLED = {
	["The Fear Feaster"] = "FearFeasterKilled",
	["The Dread Maiden"] = "DreadMaidenKilled",
	["The Unwelcome"] = "UnwelcomeKilled",
	["The Pale Worm"] = "PaleWormKilled",
}
local HELD_BY = { "The Fear Feaster", "The Dread Maiden", "The Unwelcome" }

for boss, mark in pairs(KILLED) do
	hunts.each({
		monster = boss,
		run = function(player) player:set_quest(QUEST .. mark, 1) end,
	})
end

-- The last one gives the outfit of a poltergeist.
hunts.each({
	monster = "The Pale Worm",
	run = function(player)
		if player:quest("U12_30.PoltergeistOutfits.Received") < 1 then
			player:message("Congratulations you received the Poltergeist Outfit.")
			player:receive_outfits("Poltergeist", 0)
			player:set_quest("U12_30.PoltergeistOutfits.Received", 1)
		end
		player:achieve("Beyonder")
	end,
})

-- The way to it opens once the other three fell.
on.step_in({
	position = at(33570, 31444, 10),
	run = function(step)
		local player, missing = step.creature, {}
		if not player:is_player() then
			return
		end
		for _, boss in ipairs(HELD_BY) do
			if player:quest(QUEST .. KILLED[boss]) < 1 then
				missing[#missing + 1] = boss
			end
		end
		if #missing > 0 then
			player:message("You still need to defeat:\n" .. table.concat(missing, "\n"))
			player:teleport(step.from)
		end
	end,
})

--------------------------------------------------------------------- the ways

local function is_strong(player)
	return player:level() >= LEAST_LEVEL, ("You need at least level %d to enter."):format(LEAST_LEVEL)
end

for _, way in ipairs({
	{ from = at(32962, 31497, 7), to = at(33647, 31438, 10) }, -- into Vengoth
	{ from = at(32963, 31497, 7), to = at(33647, 31438, 10) },
	{ from = at(32883, 32518, 7), to = at(33613, 31415, 8) }, -- from Port Hope
	{ from = at(32884, 32518, 7), to = at(33613, 31415, 8) },
	{ from = at(32625, 32076, 7), to = at(31914, 32354, 8) }, -- from Jakundaf
	{ from = at(32626, 32076, 7), to = at(31914, 32354, 8) },
	{ from = at(33863, 31854, 9), to = at(33602, 31443, 10) }, -- Edron and Vengoth
	{ from = at(33601, 31441, 10), to = at(33861, 31855, 9) },
	{ from = at(31904, 32346, 9), to = at(33573, 31461, 8) }, -- Jakundaf and Banuta
	{ from = at(33572, 31459, 8), to = at(31904, 32348, 9) },
	{ from = at(33581, 31465, 9), to = at(33887, 31786, 8) }, -- Banuta and Edron
	{ from = at(33886, 31784, 8), to = at(33581, 31466, 9) },
}) do
	passages.open({ position = way.from, to = way.to, may = is_strong })
end

-- Slabs with a skull, in the Netherworld.
for _, slab in ipairs({
	{ at(33484, 31435, 8), at(33483, 31452, 9) },
	{ at(33481, 31452, 9), at(33486, 31435, 8) },
	{ at(33558, 31467, 9), at(33573, 31467, 9) },
	{ at(33570, 31467, 9), at(33555, 31467, 9) },
	{ at(33549, 31440, 9), at(33537, 31440, 9) },
	{ at(33539, 31440, 9), at(33550, 31439, 9) },
	{ at(33540, 31411, 9), at(33528, 31410, 9) },
	{ at(33531, 31410, 9), at(33541, 31412, 9) },
	{ at(33535, 31444, 8), at(33546, 31444, 8) },
	{ at(33544, 31444, 8), at(33533, 31444, 8) },
}) do
	passages.open({ position = slab[1], to = slab[2] })
end

-- The rock between Edron and the Barren Drift.
for from, to in pairs({
	[at(33221, 31703, 7)] = at(33876, 31884, 8),
	[at(33876, 31883, 8)] = at(33220, 31704, 7),
}) do
	on.use({
		position = from,
		run = function(use)
			use.player:teleport(to)
			world.effect(to, "teleport")
		end,
	})
end
