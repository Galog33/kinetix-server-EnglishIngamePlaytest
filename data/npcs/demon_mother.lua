-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

local lullaby = include("events/demons_lullaby")

local function back(player)
	return lullaby.take_back(player:own())
end

-- ASSUMED(15.40): her words, and the clothes, which the sources do not show.
npc("Demon Mother", {
	outfit = { look = 35 },
	walks = { squares = 1 },
	messages = {
		greet = "Shhh! My {babies} are crying already!",
		farewell = "Quiet at last.",
		walkaway = "Quiet at last.",
	},
	answers = {
		{ "return", also = { "pleased" }, text = back },
		{
			"baby",
			when = function(player)
				return player:own():carries(lullaby.PLEASED) > 0
			end,
			text = back,
		},
		{
			"baby",
			also = { "babies" },
			when = function(player)
				return lullaby.has_taken(player:own())
			end,
			text = "You already have one of my babies in your care, or you had one this year.",
		},
		{
			"baby",
			also = { "babies" },
			text = "They cry and cry, and I am so tired! Will you take one of them and please it for me?",
			yes = {
				text = function(player)
					return lullaby.give_baby(player:own())
						and "Listen to it, then give it what it wants. Bring it back when it is {pleased}!"
						or "You have no room for my baby!"
				end,
				reset = true,
			},
			no = "Then go away before I lose my temper!",
		},
	},
})
