-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The five bakers who look after the cake extraction machines. Players tell
-- that "mass" and "base" answer how much was brought.
-- ASSUMED(15.40): the wording, the clothes and that the sugar is handed over
-- with "deliver".
local cake = include("events/piece_of_cake")
local quest = cake.quest

local function deliver(player)
	local own = player:own()
	if own:carries(cake.SUBSTANCE) == 0 then
		return "You do not have any sweet and sugary substance. Slay the cake golems to get some!"
	elseif cake.has_bridge() then
		return "Thank you, but the bridge is already built. We have all the mass we need."
	end
	return ("Thank you! These %d will help to hold the bridge together."):format(cake.deliver(own))
end

-- How one of them is, for `npc`.
return function(name)
	return {
		outfit = { look = 128, feet = 114 },
		still = true,
		messages = {
			greet = "Hello, |PLAYERNAME|! The cake golems are here again. Do you want to {help} us with the {bridge}?",
			farewell = "Good bye.",
			walkaway = "Good bye.",
		},
		answers = {
			{ "deliver", also = { "substance" }, text = deliver },
			{
				"mass",
				text = function()
					return ("So far %d of the %d sugary substances we need were delivered. You can {deliver} yours to me."):format(quest:get("mass"), cake.MASS)
				end,
			},
			{
				"base",
				text = function()
					return ("So far %d of the %d cake golems we need were lured into the machines."):format(quest:get("golems"), cake.GOLEMS)
				end,
			},
			{ "name", text = ("I am %s."):format(name) },
			{ "job", text = "I'm a member of the Magic Bakery Alliance. I look after this cake extraction machine." },
			{ "golem", text = "Slay them for the sugary {mass}, but also lure them into the machine. That is how we get the {base} material." },
			{ "machine", also = { "extract" }, text = "Lead the cake golems over the grille and the machine does the rest." },
			{
				"bridge",
				also = { "help" },
				text = "We need a lot of sugary {mass} and of {base} material to build a bridge from Cormaya to Cake Keep Isle.",
			},
		},
	}
end
