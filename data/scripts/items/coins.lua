-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Coins, and what changes them into others.
local items = include("items")

local GOLD, PLATINUM, CRYSTAL = 3031, 3035, 3043
local PILE = 100
local above = { [GOLD] = PLATINUM, [PLATINUM] = CRYSTAL }
local below = { [PLATINUM] = GOLD, [CRYSTAL] = PLATINUM }

-- A whole pile goes up; of a smaller one, a coin goes down. Nothing if these
-- coins do neither, false if there was no way.
local function change(player, coins)
	local type, count = coins:type(), coins:count()
	if above[type] and count == PILE then
		return items.trade(player, { item = coins, count = PILE, gives = { { above[type], 1 } } }) or false
	elseif below[type] then
		return items.trade(player, { item = coins, gives = { { below[type], PILE } } }) or false
	end
end

on.use({
	type = { GOLD, PLATINUM, CRYSTAL },
	run = function(use)
		return change(use.player, use.item) ~= nil
	end,
})

-- The gold converter and the one of daily rewards. The last charge breaks it.
on.use({
	type = { 23722, 25719 },
	run = function(use)
		local coins = use.target
		if not coins or not coins:is_item() or not (above[coins:type()] or below[coins:type()]) then
			return false
		end
		if change(use.player, coins) then
			use.item:wear_out()
		end
	end,
})

---------------------------------------------------------------------- magic

-- While it is on, piles of coins of who carries it go up by themselves, a
-- charge for each.
local OFF, ON = 28525, 28526
local EVERY = 1000 -- milliseconds
local working = {} -- by name of who carries one

local function work(player, name)
	working[name] = nil
	local converter = player:exists() and player:find(ON)
	if not converter then
		return
	end
	local left = converter:count()
	for _, coin in ipairs({ GOLD, PLATINUM }) do
		while left > 0 and player:carries(coin) >= PILE do
			if not player:exchange({ carried = { { coin, PILE } }, gives = { { above[coin], 1 } } }) then
				break
			end
			left = converter:wear_out()
		end
	end
	if left > 0 then
		working[name] = after(EVERY, work, player, name)
	end
end

local function start(player)
	local name = player:name()
	if working[name] then
		cancel(working[name])
	end
	working[name] = after(0, work, player, name)
end

on.use({
	type = { OFF, ON },
	run = function(use)
		if use.item:type() == ON then
			use.item:become(OFF)
		elseif use.item:become(ON) then
			start(use.player)
		end
	end,
})

on.login(function(player)
	if player:find(ON) then
		start(player)
	end
end)
