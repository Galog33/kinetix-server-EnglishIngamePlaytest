-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Bags of the great bosses. What is in them is in lib/reward_bags.lua.
local items = include("items")
local bags = include("reward_bags")

on.use({
	type = items.types(bags),
	run = function(use)
		local player, bag = use.player, use.item:name()
		local reward = items.draw(bags[use.item:type()])
		local where = items.trade(player, { item = use.item, gives = { { reward[1], 1 } }, overflow = "store inbox" })
		if not where then
			return
		end
		local name = kind(reward[1], "name")
		player:message(("You received a %s%s."):format(name, where == "overflow" and " to your store inbox" or ""))
		world.announce(("%s received a %s from a %s."):format(player:name(), name, bag), player)
	end,
})
