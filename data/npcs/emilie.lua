-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

local vintage = include("events/vintage")

local function has_berries(player)
	return player:own():carries(vintage.BERRY) >= vintage.TO_ENTER
end

-- ASSUMED(15.40): her words, and the clothes, which the sources do not show.
npc("Emilie", {
	outfit = { look = 136, head = 78, body = 94, legs = 115, feet = 114 },
	messages = {
		greet = "Welcome, |PLAYERNAME|! It is time for the {vintage}!",
		farewell = "See you in the cellar!",
		walkaway = "See you in the cellar!",
	},
	answers = {
		{
			"cellar",
			also = { "berr", "vintage" },
			text = "The Combined Magical Winterberry Society treads winterberries in its cellar. Do you want me to bring you there?",
			answers = {
				{
					"yes",
					when = has_berries,
					text = "Take off your shoes!",
					action = function(player)
						player:own():teleport(vintage.CELLAR)
						player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
					end,
					reset = true,
				},
				{ "yes", text = "Come back with at least three bunches of winterberries. Many creatures carry them around.", reset = true },
			},
			otherwise = "Maybe later.",
		},
	},
})
