-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The two orders of the Dreamer's Challenge, the Nightmare Knights and the
-- Brotherhood of Bones. Who joins one can never join the other, and rises in
-- it for demonic essences.
local orders = {}

local ESSENCE, FOLLOWER, OFFICER, LEADER = 6499, 768, 769, 770

orders.nightmare = { quest = "U7_9.NightmareOutfits.", outfit = "Nightmare", walks = "Nightmare Walker" }
orders.brotherhood = { quest = "U7_9.BrotherhoodOutfits.", outfit = "Brotherhood", walks = "Skull and Bones" }

-- 1 as a member, up to 4 at the head of it.
function orders.rank(player, order)
	return player:quest(order.quest .. "Outfits")
end

-- The order of a player, and the rank in it. Nothing for who is in none.
function orders.of(player)
	for _, order in ipairs({ orders.nightmare, orders.brotherhood }) do
		local rank = orders.rank(player, order)
		if rank > 0 then
			return order, rank
		end
	end
end

local WAITS = "Come back when you gather all essences."

-- The answers of the master of an order.
--
-- offers, begins  what is said to who asks to join, and to the one who did
-- joined, highest achievements for that and for the last rank
-- ranks           what the ranks from 2 to 4 are called
-- shield          what comes with the third rank
function orders.answers(order, given)
	local steps = {
		{ essences = 500, gives = { { OFFICER, 1 } }, says = " You are now able to use teleports of second floor of Knightwatch Tower." },
		{ essences = 1000, gives = { { LEADER, 1 }, { given.shield, 1 } }, says = "" },
		{
			essences = 1500,
			says = " You are now able to use teleports of fourth floor of Knightwatch Tower and to create addon scrolls.",
			opens = true,
		},
	}

	local answers = {
		{
			"join",
			text = given.offers,
			when = function(player)
				return orders.of(player:own()) == nil
			end,
			yes = {
				text = given.warns,
				yes = {
					text = given.begins,
					reset = true,
					action = function(player)
						player = player:own()
						if orders.of(player) then
							return
						end
						player:set_quest(order.quest .. "Outfits", 1)
						player:hand(FOLLOWER, 1)
						player:achieve(given.joined)
					end,
				},
				no = "As you wish.",
			},
			no = "As you wish.",
		},
	}
	for number, step in ipairs(steps) do
		local title = given.ranks[number]
		answers[#answers + 1] = {
			"advancement",
			also = { "demonic", "essence" },
			text = ("So you want to advance to a {%s} rank? Did you bring %d demonic essences with you?"):format(title, step.essences),
			when = function(player)
				return orders.rank(player:own(), order) == number
			end,
			answers = {
				{
					"yes",
					text = ("You advanced to {%s} rank!%s"):format(title, step.says),
					reset = true,
					when = function(player)
						return player:own():carries(ESSENCE) >= step.essences
					end,
					action = function(player)
						player = player:own()
						if not player:take(ESSENCE, step.essences) then
							return
						end
						player:set_quest(order.quest .. "Outfits", number + 1)
						world.effect(player:position(), "blue magic")
						for _, gift in ipairs(step.gives or {}) do
							player:hand(gift[1], gift[2])
						end
						if step.opens then
							player:set_quest(order.quest .. "Door", 1)
							player:set_quest(orders.nightmare.quest .. "KnightwatchTowerDoor", 1)
							player:achieve(given.highest)
						end
					end,
				},
				{ "yes", text = WAITS, reset = true },
				{ "no", text = "As you wish.", reset = true },
			},
		}
	end
	return answers
end

return orders
