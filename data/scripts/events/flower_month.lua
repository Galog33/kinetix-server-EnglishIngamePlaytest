-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Flower Month: dryads come back to five forests. Each raid is announced and has
-- five waves, one every fifteen minutes, at no fixed hour. Rosemarie is with the
-- visitors.
-- ASSUMED(15.40): where in each forest, how many dryads and how often.
local gathering = include("events/gathering")
local rules = system("events/parties").flower_month
local at = world.position
local MINUTE = 60

local DRYAD, WAVES, WAVE_EVERY, REACH = "Dryad", 5, 15 * MINUTE, 12
local REST = { 120 * MINUTE, 300 * MINUTE } -- from the start of one to that of the next
local FORESTS = {
	{ name = "Ab'Dendriel", at = at(32678, 31590, 7), text = "Dryads have returned to protect the northern forests near Ab'Dendriel." },
	{ name = "Carlin", at = at(32373, 31636, 7), text = "Dryads have returned to protect the northern forests." },
	{ name = "Edron", at = at(33161, 31688, 7), text = "Dryads have returned to protect the forest north of Edron." },
	{ name = "Tiquanda", at = at(32763, 32749, 7), text = "Dryads have returned to protect the jungle of Tiquanda." },
	{ name = "Cormaya", at = at(33204, 32007, 10), text = "Dryads have returned to protect their tree gardens underneath Cormaya." },
}

local function raid()
	after(math.random(REST[1], REST[2]) * 1000, raid)
	local forest = FORESTS[math.random(#FORESTS)]
	local shown, came = "Dryads " .. forest.name, {}
	gathering.announce(forest.text)
	world.show_raid(shown, { at = forest.at, running = true })
	for wave = 0, WAVES - 1 do
		after(wave * WAVE_EVERY * 1000, function()
			for _, dryad in ipairs(gathering.monsters(DRYAD, forest.at, rules.dryads, REACH)) do
				came[#came + 1] = dryad
			end
		end)
	end
	after(WAVES * WAVE_EVERY * 1000, function()
		gathering.disperse(came)
		world.show_raid(shown, nil)
	end)
end

on.startup(function()
	if world.has_event("Flower Month") then
		after(math.random(REST[1], REST[2]) * 1000, raid)
	end
end)
