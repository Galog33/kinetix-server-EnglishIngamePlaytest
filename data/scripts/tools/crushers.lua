-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Break gems that were not revealed into fragments.
local CRUSHER, AMBER_CRUSHER = 46627, 46628
local AT_ONCE = 10 -- by the amber one, which never wears out

local LESSER, GREATER = 46625, 46626
-- Fragment, fewest and most of each gem.
local sizes = {
	{ gems = { 44602, 44605, 44608, 44611, 49371 }, LESSER, 1, 4 },
	{ gems = { 44603, 44606, 44609, 44612, 49372 }, LESSER, 2, 8 },
	{ gems = { 44604, 44607, 44610, 44613, 49373 }, GREATER, 1, 4 },
}
local size_of = {}
for _, size in ipairs(sizes) do
	for _, gem in ipairs(size.gems) do
		size_of[gem] = size
	end
end

local function crush(use, most)
	local player, gem = use.player, use.target
	if not gem or not gem:is_item() or gem:carrier() ~= player then
		player:message("You can only use the crusher on a valid gem in your inventory.")
		return false
	end
	local size = size_of[gem:type()]
	if not size then
		player:message("This item can't be broken into fragments.")
		return false
	end
	local count, fragments = math.min(gem:count(), most), 0
	for _ = 1, count do
		fragments = fragments + math.random(size[2], size[3])
	end
	if not gem:remove(count) then
		return false
	end
	player:hand(size[1], fragments)
	player:message("You have broken the gem into fragments.")
	return true
end

on.use({
	type = AMBER_CRUSHER,
	run = function(use)
		crush(use, AT_ONCE)
	end,
})

on.use({
	type = CRUSHER,
	run = function(use)
		local charges = use.item:count()
		if not crush(use, 1) then
			return
		elseif charges > 1 then
			use.item:become(CRUSHER, charges - 1)
		else
			use.item:remove()
			use.player:message("Your crusher has been consumed.")
		end
	end,
})
