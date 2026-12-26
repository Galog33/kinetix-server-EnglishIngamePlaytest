-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Opens loose stone piles and looks for treasures in the sand.
local tools = include("tools/common")

local POFF = 3
-- Each opens into the type that follows.
local piles = tools.set(593, 606, 608, 867, 21341)

local SAND, HOLE_IN_SAND, SCARAB_COIN = 231, 615, 3042
-- Sand the map marks because there is something under it.
local HOLLOW, OPENS = 100, 20
-- ASSUMED(15.40): how often something comes out, as in Canary, and that any
-- sand has it; the official game chose some squares.
local FINDS = 6
-- What came out in 2571 finds written down by players of the official game.
local COINS, ALL = 120, 2571
local REST = 60 * 60 * 1000

local empty = {} -- squares where something was found not long ago

local function fall(who, to)
	local ok, reason = who:may_go(to)
	if ok then
		ok, reason = who:teleport(to)
	end
	if not ok then
		who:refuse(reason)
	end
end

-- Who digs goes down, and so does whoever stands there.
local function open(use, pile, tile)
	local falling = { use.player }
	for _, creature in ipairs(tile:creatures()) do
		if creature:is_player() and creature ~= use.player then
			falling[#falling + 1] = creature
		end
	end
	if not pile:become(pile:type() + 1) then
		return
	end
	use.player:count_toward("The Undertaker", 500)
	for _, who in ipairs(falling) do
		if who:exists() then
			fall(who, tile.position:offset(0, 0, 1))
		end
	end
end

local function dig(use, sand, at)
	local square, roll = tostring(at), math.random(100)
	if sand:action_id() == HOLLOW and roll <= OPENS then
		sand:become(HOLE_IN_SAND)
	elseif roll > 100 - FINDS and not empty[square] then
		empty[square] = true
		after(REST, function()
			empty[square] = nil
		end)
		if math.random(ALL) <= COINS then
			world.create(SCARAB_COIN, 1, at)
			use.player:count_toward("Gold Digger", 100)
		else
			world.monster("Scarab", at)
		end
	end
	world.effect(at, POFF)
end

return function(use)
	local target, tile = tools.item_of(use), tools.ground_of(use)
	if not target or not tile then
		return false
	end
	local type, mark = target:type(), target:action_id()
	if piles[type] and tile.position.z < 15 then
		open(use, target, tile)
	elseif type == SAND and (mark == 0 or mark == HOLLOW) and target:unique_id() == 0 then
		dig(use, target, tile.position)
	else
		return false
	end
	return true
end
