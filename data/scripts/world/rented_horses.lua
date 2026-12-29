-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The horses rented from Palomino and Appaloosa go back once the day is over.
local UNTIL = "U9_1.HorseStationWorldChange.Timer"
local HORSES = { "Rented Horse", "Rented Horse (Gray)", "Rented Horse (Brown)" }

on.every(60, function()
	for _, player in ipairs(world.players()) do
		local ends = player:quest(UNTIL)
		if ends > 0 and ends < time() then
			player:set_quest(UNTIL, 0)
			for _, horse in ipairs(HORSES) do
				player:take_mount(horse)
			end
			player:message("Your contract with your horse expired and it returned back to the horse station.")
		end
	end
end)
