-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

local bewitched = include("events/bewitched")

local RAVENS = { "white", "grey", "black" }
local MOST_POTIONS = 100

local offers = {} -- how many potions each player asked for, by character

local answers = {}

for _, color in ipairs(RAVENS) do
	answers[#answers + 1] = {
		color, "raven",
		text = ("Do you want to trade %d favour points for a %s raven?"):format(bewitched.RAVEN_COST, color),
		yes = {
			text = function(player) return bewitched.trade_raven(player:own(), color) end,
			reset = true,
		},
		no = "As you like, dear.",
	}
end
answers[#answers + 1] = {
	"raven",
	text = ("I have {white raven}s, {grey raven}s and {black raven}s for %d favour points, one for you each year."):format(bewitched.RAVEN_COST),
}

local prices = {}
for index, potion in ipairs(bewitched.potions) do
	local name, _, cost = potion[1], potion[2], potion[3]
	prices[index] = ("%s (%d)"):format(name, cost)
	answers[#answers + 1] = {
		name,
		when = function(player, _, message)
			local asked = tonumber(message:match("%d+")) or 1
			offers[player:own():character()] = math.max(1, math.min(MOST_POTIONS, asked))
			return true
		end,
		text = function(player)
			local amount = offers[player:own():character()]
			return ("Do you want to trade %d favour points for %d %s potion%s?"):format(cost * amount, amount, name, amount > 1 and "s" or "")
		end,
		yes = {
			text = function(player)
				local own = player:own()
				return bewitched.trade_potions(own, potion, offers[own:character()])
			end,
			reset = true,
		},
		no = "As you like, dear.",
	}
end
answers[#answers + 1] = {
	"potion", also = { "trade" },
	text = ("These are my potions and their price in favour points: %s."):format(table.concat(prices, ", ")),
}
answers[#answers + 1] = {
	"favour",
	text = function(player)
		return ("Your current favour is %d. I trade it for {potions} and {ravens}."):format(bewitched.favour(player:own()))
	end,
}
answers[#answers + 1] = {
	"ingredient", also = { "cauldron", "help" },
	text = function()
		local phase = bewitched.phase()
		if not phase then
			return "The cauldron only boils at the summer solstice, dear."
		end
		local wanted = bewitched.wanted(phase)
		return ("The cauldron needs this now: %s. It has %d of %d. Lay them on the counters beside it, and put dry wood on the slide!"):format(
			wanted.name, wanted.brewed, bewitched.EACH
		)
	end,
}

-- Only her prices are known. ASSUMED(15.40): her words, and the clothes, which
-- the sources do not show.
npc("Minzy", {
	outfit = { look = 54 },
	walks = { squares = 1 },
	messages = {
		greet = "Hello dear! Do you want to {help} us with the cauldron, or to trade your {favour}?",
		farewell = "Take care, dear.",
		walkaway = "Take care, dear.",
	},
	answers = answers,
})
