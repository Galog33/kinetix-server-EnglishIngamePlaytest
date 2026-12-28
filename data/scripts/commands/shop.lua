-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Things bought or renewed by saying so.
local AMULET_OF_LOSS, PRICE = 3057, 50000
local SILVER_TOKEN = 22516

-- What has no charges left, what it becomes and the silver tokens for that.
local refills = {
	{ "pendulet", 29429, 30344, 2 },
	{ "sleep shawl", 29428, 30342, 2 },
	{ "blister ring", 31621, 31557, 2 },
	{ "theurgic amulet", 30401, 30403, 2 },
	{ "ring of souls", 32636, 32621, 2 },
	{ "turtle amulet", 39235, 39233, 2 },
	{ "spiritthorn ring", 39179, 39177, 5 },
	{ "alicorn ring", 39182, 39180, 5 },
	{ "arcanomancer sigil", 39185, 39183, 5 },
	{ "arboreal ring", 39188, 39186, 5 },
}

on.say({
	words = "!aol",
	about = "Buys an amulet of loss, with gold you carry or have in the bank.",
	run = function(player)
		local price = PRICE + setting("buyAolCommandFee")
		local bought, reason = player:buy(AMULET_OF_LOSS, 1, price)
		if not bought then
			world.effect(player:position(), "poff")
			return player:refuse(reason or ("You need %d gold to buy an amulet of loss."):format(price))
		end
		world.effect(player:position(), "blue magic")
		player:message(("You have bought an amulet of loss for %d gold!"):format(price))
	end,
})

on.say({
	words = "!bless",
	about = "Buys the blessings you do not have.",
	run = function(player)
		local count, price = player:buy_blessings()
		if not count then
			return player:refuse(price)
		end
		world.effect(player:position(), "holy area")
		player:message(("You received the remaining %d blesses for a total of %d gold."):format(count, price))
	end,
})

on.say({
	words = "!refill",
	about = "Renews charges of amulets and rings for silver tokens.",
	run = function(player)
		local done, spent = {}, 0
		for _, row in ipairs(refills) do
			local name, empty, full, tokens = unpack(row)
			if player:exchange({ carried = { { empty, 1 }, { SILVER_TOKEN, tokens } }, gives = { { full, 1 } } }) then
				done[#done + 1], spent = name, spent + tokens
			end
		end
		if #done == 0 then
			return player:refuse("You do not have any items to refill or lack silver tokens.")
		end
		player:message(("Refilled %s for a total of %d silver tokens."):format(table.concat(done, ", "), spent), "look")
	end,
})
