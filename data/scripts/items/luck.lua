-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Items that take a little luck.
-- ASSUMED(15.40): the chances are what players counted (TibiaWiki).
local items = include("items")

local TICKET, WINNER = 5957, 5958

on.use({
	type = TICKET,
	run = function(use)
		local player, at = use.player, use.item:position()
		-- 132 of 10,622 won.
		if math.random(80) == 1 then
			if items.trade(player, { item = use.item, gives = { { WINNER, 1 } } }) then
				world.effect(at, "yellow sound")
			end
		elseif use.item:remove(1) then
			world.effect(at, "poff")
			player:count_toward("Jinx", 500)
		end
	end,
})

local PIGGY_BANK, BROKEN = 2995, 2996
local GOLD, PLATINUM = 3031, 3035

on.use({
	type = PIGGY_BANK,
	run = function(use)
		local player, at = use.player, use.item:position()
		if math.random(100) > 21 then
			world.effect(at, "yellow sound")
			player:hand(PLATINUM)
		elseif use.item:become(BROKEN) then
			world.effect(at, "poff")
			player:hand(GOLD)
			player:count_toward("Allowance Collector", 50)
		end
	end,
})

-- Counted with 1,324 lumps.
local CLAY = 10422
local statues = {
	{ chance = 846 }, -- nothing
	{ 10423, chance = 335, text = "It was made by %s, whose potter skills could use some serious improvement." },
	{ 10424, chance = 123, text = "It was made by %s and is clearly a little figurine of.. hm, one does not recognise that yet." },
	{ 10425, chance = 20, best = true, text = "This little figurine of Brog, the raging Titan, was skillfully made by %s." },
}

on.use({
	type = CLAY,
	run = function(use)
		local player, statue = use.player, items.draw(statues)
		world.effect(use.item:position(), "poff")
		if not statue[1] then
			use.item:remove(1)
			player:say("Aw man. That did not work out too well.", nil, player)
		elseif use.item:become(statue[1]) then
			use.item:set_attribute("description", statue.text:format(player:name()))
			if statue.best then
				player:achieve("Clay Fighter")
				player:count_toward("Clay to Fame", 5)
			end
		end
	end,
})
