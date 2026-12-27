-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The task board.
local MOST = 1000000000

-- { which points, what they are called }
local points = {
	["/taskpoints"] = { "task", "hunting task points" },
	["/bountypoints"] = { "bounty", "bounty points" },
	["/elitepoints"] = { "elite", "elite bounty points" },
	["/soulseals"] = { "soulseals", "soulseals" },
}
for word, it in pairs(points) do
	local kind, name = it[1], it[2]
	on.say({
		words = word,
		access = "god",
		about = ("Tells how many %s a player has, gives some or, below zero, takes them."):format(name),
		takes = { { "player", "player" }, { "amount", "number", least = -MOST, most = MOST, optional = true } },
		run = function(player, given)
			local who, amount = given.player, given.amount or 0
			if amount > 0 then
				who:give_points(kind, amount)
			elseif amount < 0 and not who:take_points(kind, -amount) then
				return player:refuse(("%s has only %d %s."):format(who:name(), who:points(kind), name))
			end
			player:message(("%s has %d %s."):format(who:name(), who:points(kind), name))
		end,
	})
end

on.say({
	words = "/taskslot",
	access = "god",
	about = "Gives a player more weekly tasks, or takes them.",
	takes = { { "player", "player" }, { "on", "number", least = 0, most = 1 } },
	run = function(player, given)
		given.player:expand_tasks(given.on == 1)
		player:message(("%s has %s weekly tasks now."):format(given.player:name(), given.on == 1 and "more" or "the usual"))
	end,
})

on.say({
	words = "/taskboarddelivery",
	access = "god",
	about = "Puts what the weekly deliveries of a player ask for in its stash.",
	takes = { { "player", "player" } },
	run = function(player, given)
		local count = given.player:stock_deliveries()
		player:message(("%d items were put in the stash of %s."):format(count, given.player:name()))
	end,
})
