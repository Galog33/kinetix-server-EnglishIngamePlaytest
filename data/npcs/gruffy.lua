-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

local vintage = include("events/vintage")

-- ASSUMED(15.40): his words, and the clothes, which the sources do not show.
npc("Gruffy", {
	outfit = { look = 160, head = 96, body = 97, legs = 115, feet = 115 },
	walks = { squares = 1 },
	messages = {
		greet = "What? Oh, hello. Need {help} with the {vat}, or do you want to go back to {Thais}?",
		farewell = "Hmpf.",
		walkaway = "Hmpf.",
	},
	answers = {
		{
			"thais",
			text = "Do you want to go back to Thais?",
			yes = {
				text = "Off you go.",
				action = function(player)
					player:own():teleport(vintage.THAIS)
					player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
				end,
				reset = true,
			},
			no = "Back to work, then!",
		},
		{
			"vat",
			also = { "help", "berr" },
			text = function()
				return ("Use your berries on the moulds in the north. When the vat is full, tread them! Sometimes it needs sugar from the east side or water from the fountains in the west. %d of %d vats are done."):format(
					vintage.quest:progress(), vintage.VATS
				)
			end,
		},
	},
})
