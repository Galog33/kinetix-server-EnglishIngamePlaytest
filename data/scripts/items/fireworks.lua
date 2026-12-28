-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Rockets. They are lit on the ground and fly after some seconds. Until then an
-- obsidian knife still takes them apart (`lib/tools/obsidian_knife.lua`).
--
--   shape   how far it goes, in tiles, or a drawing of it
--   grows   "rings" one after the other, "sparks" at random; all at once if left out
local fireworks = include("items/fireworks")
local items = include("items")

local BURNS = 10 -- seconds
local STEP, STEPS = 100, 5 -- milliseconds between rings, and most steps of sparks

local HEART = {
	"  xxx   xxx  ",
	" xxxxx xxxxx ",
	"xxxxxxxxxxxxx",
	" xxxxxxxxxxx ",
	"  xxxxxxxxx  ",
	"   xxxxxxx   ",
	"    xxxxx    ",
	"     xxx     ",
	"      x      ",
}
local HEART_MIDDLE = { 7, 5 }

local rockets = {
	[37448] = { effect = "explosion", shape = 5, grows = "sparks" }, -- explosive
	[37450] = { effect = "ghostly bite", shape = 5, grows = "rings" }, -- snapping
	[37451] = { effect = "pixie explosion", shape = 6, grows = "sparks" }, -- magical
	[37452] = { effect = "yellow spark", shape = 6, grows = "rings" }, -- electric
	[37453] = { effect = "water splash", shape = 5, grows = "rings" }, -- splashing
	[37454] = { effect = "hearts", shape = HEART }, -- lovely
	[37455] = { effect = "ghost smoke", shape = 3, grows = "rings" }, -- ghostly
	[37456] = { effect = "thunder", shape = 5, grows = "sparks" }, -- godly
	[37458] = { effect = "sparkling", shape = 5, grows = "sparks" }, -- sparkling
	[37459] = { effect = "dazzling", shape = 5, grows = "sparks" }, -- dazzling
	[37460] = { effect = "fire attack", shape = 6, grows = "sparks" }, -- fiery
}

-- { x, y } from the middle of every tile it lights.
local function tiles_of(shape)
	local tiles = {}
	if type(shape) == "table" then
		for y, line in ipairs(shape) do
			for x = 1, #line do
				if line:sub(x, x) == "x" then
					tiles[#tiles + 1] = { x - HEART_MIDDLE[1], y - HEART_MIDDLE[2] }
				end
			end
		end
		return tiles
	end
	for y = -shape, shape do
		for x = -shape, shape do
			if x * x + y * y <= (shape + 0.5) ^ 2 then
				tiles[#tiles + 1] = { x, y }
			end
		end
	end
	return tiles
end

for _, rocket in pairs(rockets) do
	rocket.tiles = tiles_of(rocket.shape)
end

local function fly(rocket, middle)
	-- One turn of the clock for all tiles that light together.
	local steps = {}
	for _, tile in ipairs(rocket.tiles) do
		local step = 0
		if rocket.grows == "rings" then
			step = math.max(math.abs(tile[1]), math.abs(tile[2]))
		elseif rocket.grows == "sparks" then
			step = math.random(0, STEPS - 1)
		end
		steps[step] = steps[step] or {}
		table.insert(steps[step], tile)
	end
	for step, tiles in pairs(steps) do
		after(step * STEP + 1, function()
			for _, tile in ipairs(tiles) do
				local at = middle:offset(tile[1], tile[2])
				if world.tile(at) then
					world.effect(at, rocket.effect)
				end
			end
		end)
	end
end

on.use({
	type = items.types(rockets),
	run = function(use)
		local type, tile = use.item:type(), items.tile_below(use.item)
		if not tile then
			return use.player:message("You can't use this item in a container.")
		end
		-- Only one of a pile is lit.
		local lit = use.item
		if lit:count() <= 1 then
			lit:become(fireworks.LIT)
		else
			lit = use.item:remove(1) and world.create(fireworks.LIT, 1, tile.position)
			if not lit then
				return
			end
		end
		lit:set_attribute(fireworks.WAS, type)
		after(BURNS * 1000, function()
			-- Taken apart, or carried away by someone brave.
			local below = lit:exists() and lit:type() == fireworks.LIT and lit:position()
			if below and lit:remove() then
				fly(rockets[type], below)
			end
		end)
	end,
})
