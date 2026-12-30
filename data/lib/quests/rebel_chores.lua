-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What the resistance of Zao asks for after its quests: supplies and tasting
-- plants each day, and the army at the great gate each week. Zalamon gives the
-- first and the last until the Wrath of the Emperor ends, Chartan all of them
-- after it. Told by players (TibiaWiki, Children of the Revolution Quest).
local chores = include("quests/chores")
local rebels = {}

local DAY, WEEK = 20 * 3600, 6 * 86400 + 20 * 3600
rebels.supplies = chores.new("rebels.supplies", DAY)
rebels.collect = chores.new("rebels.collect", DAY)
rebels.strike = chores.new("rebels.strike", WEEK)

rebels.CRATE, rebels.FISH = 10247, 10218
-- What each plant gives; seven of them.
rebels.plants = {
	[9888] = 12229, [10720] = 12231, [10718] = 12234, [10719] = 12234, [10717] = 12233, -- cherry, tonguefruit, cone, tulip
	[10715] = 12235, [9886] = 12232, [10716] = 12230, -- witherblossom, cauldron seed, meaty vortex
}
rebels.KINDS = 7

local TASTED = "chores.rebels.tasted"

function rebels.has_tasted(player, kind)
	local tasted = player:data(TASTED)
	return tasted ~= nil and tasted[tostring(kind)] == true
end

-- Tells how many different ones it is now.
function rebels.taste(player, kind)
	local tasted, count = player:data(TASTED) or {}, 0
	tasted[tostring(kind)] = true
	player:set_data(TASTED, tasted)
	for _ in pairs(tasted) do
		count = count + 1
	end
	return count
end

------------------------------------------------------------------ what is paid

local GEMS = { 3039, 3038, 3041, 10384 } -- red, green and blue gem, zaoan armor

function rebels.pay_supplies(player)
	if not rebels.supplies.is_done(player) or player:carries(rebels.CRATE) == 0 or player:carries(rebels.FISH) == 0 then
		return false
	end
	player:take(rebels.CRATE, 1)
	player:take(rebels.FISH, 1)
	player:hand(GEMS[math.random(#GEMS)])
	rebels.supplies.finish(player)
	return true
end

local AMULET, RING = 814, 3097
local by_calling = {
	knight = { { 268, 100 }, { 239, 25 } }, -- mana and great health potions
	paladin = { { 7368, 50 }, { 7642, 25 } }, -- assassin stars, great spirit potions
	mage = { { 3155, 45 }, { 238, 40 } }, -- sudden death runes, great mana potions
}

function rebels.pay_collect(player, calling)
	local things, luck = by_calling[calling] or by_calling.knight, math.random(4)
	player:set_data(TASTED, nil)
	rebels.collect.finish(player)
	if luck == 1 then
		player:gain_experience(25000)
	elseif luck == 2 then
		player:gain_experience(20000)
	else
		local thing = things[luck - 2]
		player:gain_experience(12000)
		player:hand(thing[1], thing[2])
		player:hand(luck == 3 and AMULET or RING)
	end
end

function rebels.pay_strike(player)
	rebels.strike.finish(player)
	player:gain_experience(10000)
end

return rebels
