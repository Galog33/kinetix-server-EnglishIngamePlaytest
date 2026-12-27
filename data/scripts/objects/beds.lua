-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Kits that change how a bed of a house looks.
local items = include("items")

-- Head and foot of a bed that goes south, then of one that goes east.
local kits = {
	[831] = { south = { 734, 735 }, east = { 736, 737 } }, -- green
	[832] = { south = { 742, 743 }, east = { 744, 745 } }, -- yellow
	[833] = { south = { 738, 739 }, east = { 740, 741 } }, -- red
	[834] = { south = { 2487, 2488 }, east = { 2493, 2494 } }, -- as it was
	[17972] = { south = { 17917, 17918 }, east = { 17919, 17920 } }, -- canopy
}
-- Beds no kit makes.
local others = {
	{ south = { 2491, 2492 }, east = { 2489, 2490 } }, -- cot
	{ south = { 5501, 5502 }, east = { 5499, 5500 } }, -- straw mat
	{ south = { 15506, 15507 }, east = { 15508, 15509 } }, -- simple bed
}
local steps = { south = { 0, 1 }, east = { 1, 0 } }

local head_of = {} -- by type of the head: its direction
local function learn(bed)
	head_of[bed.south[1]], head_of[bed.east[1]] = "south", "east"
end
for _, bed in pairs(kits) do
	learn(bed)
end
for _, bed in ipairs(others) do
	learn(bed)
end

local function bed_on(tile)
	for _, item in ipairs(tile and tile:items() or {}) do
		if kind(item:type(), "role") == "bed" then
			return item
		end
	end
end

on.use({
	type = items.types(kits),
	run = function(use)
		local player, head = use.player, use.target
		local towards = head and head:is_item() and head_of[head:type()]
		if not towards then
			return false
		end
		local at, new = head:position(), kits[use.item:type()][towards]
		if not world.tile(at):is_house() or not player:may_change(at) then
			return player:refuse("Sorry, not possible.")
		elseif head:type() == new[1] then
			return player:refuse("You already have this value modification.")
		end
		-- Nothing changes unless all of the bed is there.
		local foot = bed_on(world.tile(at:offset(steps[towards][1], steps[towards][2])))
		if not foot or not use.item:remove(1) then
			return player:refuse("Sorry, not possible.")
		end
		head:become(new[1])
		foot:become(new[2])
		world.effect(at, "poff")
		world.effect(foot:position(), "poff")
	end,
})
