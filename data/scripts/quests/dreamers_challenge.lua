-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Dreamer's Challenge, from the ruins on the Plains of Havoc to the tower of
-- the Nightmare Knights, in the order one comes by.
local places, quests = include("quests/places"), include("tools/quests")
local passages, orders = include("quests/passages"), include("quests/dream_orders")

local at = world.position
local PORTAL, TELEPORT = 1949, "teleport"

--------------------------------------------------------------------- the way in

-- Two tiles before the way of Hugo, who lets nobody by without a carrot.
local CARROT = 3595
local function burnt(player)
	player:wound({ element = "fire", from = 10, to = 20, effect = "fire attack" })
end

passages.open({
	unique_id = 2241,
	to = at(32861, 32235, 9),
	may = function(player)
		if player:carries(CARROT) == 0 then
			burnt(player)
			return false
		elseif not player:is_premium() then
			player:say("It seems that Hugo doesn't like free accounts")
			burnt(player)
			return false
		end
		return player:take(CARROT, 1)
	end,
})
passages.open({ unique_id = 2242, to = at(32861, 32240, 9) })

-- A fire bug on the ashes past the fields of poison opens a portal.
local ASHES, STAYS = 3134, 5 * 60 * 1000
local heap = at(32849, 32233, 9)
local sigil = {
	at(32848, 32230, 9), at(32849, 32230, 9), at(32847, 32231, 9), at(32848, 32231, 9),
	at(32849, 32231, 9), at(32850, 32231, 9), at(32848, 32232, 9), at(32849, 32232, 9),
}

quests.want("fire_bug", {
	position = heap,
	run = function()
		if not places.change(ASHES, PORTAL, heap) then
			return false
		end
		for _, spot in ipairs(sigil) do
			world.effect(spot, "yellow rings")
		end
		after(STAYS, function() places.change(PORTAL, ASHES, heap) end)
	end,
})

on.step_in({
	position = heap,
	run = function(step)
		if step.creature:is_player() and places.change(PORTAL, ASHES, heap) then
			step.creature:teleport(at(32857, 32234, 11))
			world.effect(step.creature:position(), TELEPORT)
		end
	end,
})

-- A death ring on the switch above the trees takes away the ones before the
-- portal, until someone goes through it.
local DEATH_RING, TREE, CLEARING = 6299, 3636, at(32857, 32234, 11)
local trees = { at(32857, 32231, 11), at(32857, 32232, 11), at(32857, 32233, 11) }

on.laid({
	unique_id = 2244,
	run = function(event)
		if event.moved:type() ~= DEATH_RING or not places.find(TREE, trees[1]) then
			return
		end
		if event.moved:remove(1) then
			for _, spot in ipairs(trees) do
				places.take(TREE, spot)
				world.effect(spot, "blue magic")
			end
		end
	end,
})

passages.open({
	unique_id = 9234,
	to = at(32819, 32347, 9),
	passed = function()
		for _, spot in ipairs(trees) do
			places.clear(spot, CLEARING)
			places.put(TREE, spot)
			world.effect(spot, "blue magic")
		end
	end,
})

--------------------------------------------------------------------- the pillows

-- Six rows of six pillows. The tiles beside push a row to the right and the
-- ones above a column down, and what falls off comes back at the other end.
-- Each colour belongs in its own corner.
local BLUE, RED, GREEN, YELLOW, OTHER_YELLOW = 2394, 2395, 2396, 2397, 900
local FIRST, SIDE, CORNER = at(32818, 32334, 9), 6, 3
local PLATE, PRESSED = 431, 430

local function pillow(column, row)
	for _, item in ipairs(world.tile(FIRST:offset(column, row)):items()) do
		local kind = item:type()
		if kind == OTHER_YELLOW or (kind >= BLUE and kind <= YELLOW) then
			return item, kind == OTHER_YELLOW and YELLOW or kind
		end
	end
end

-- Moves along what `cell` finds for 0 to 5.
local function push(cell)
	local kinds = {}
	for number = 0, SIDE - 1 do
		local item, colour = cell(number)
		if not item then
			return
		end
		kinds[number] = colour
	end
	for number = 0, SIDE - 1 do
		cell((number + 1) % SIDE):become(kinds[number])
	end
end

on.step_in({
	action_id = { 2245, 2246 },
	run = function(step)
		if not step.creature:is_player() or step.item:type() ~= PLATE then
			return
		end
		step.item:become(PRESSED)
		if step.item:action_id() == 2245 then
			local row = step.position.y - FIRST.y
			push(function(number) return pillow(number, row) end)
		else
			local column = step.position.x - FIRST.x
			push(function(number) return pillow(column, number) end)
		end
	end,
})

on.step_out({
	action_id = { 2245, 2246 },
	run = function(step)
		if step.item:type() == PRESSED then
			step.item:become(PLATE)
		end
	end,
})

local function belongs(column, row)
	if row < CORNER then
		return column < CORNER and BLUE or GREEN
	end
	return column < CORNER and RED or YELLOW
end

local function each_pillow(run)
	for column = 0, SIDE - 1 do
		for row = 0, SIDE - 1 do
			run(column, row)
		end
	end
end

passages.open({
	unique_id = 50147,
	to = at(32766, 32275, 14),
	may = function()
		local solved = true
		each_pillow(function(column, row)
			local _, colour = pillow(column, row)
			solved = solved and colour == belongs(column, row)
		end)
		return solved
	end,
	-- For whoever comes next they are all mixed up.
	passed = function()
		local colours = {}
		each_pillow(function(column, row)
			table.insert(colours, math.random(#colours + 1), belongs(column, row))
		end)
		each_pillow(function(column, row)
			local item = pillow(column, row)
			local colour = table.remove(colours)
			if item then
				item:become(colour)
			end
		end)
	end,
})

----------------------------------------------------------------------- the walls

-- Each of the four levers takes one side of the wall away, for some seconds.
-- Only with all of them gone the portal in the middle leads on, and until then
-- the twelve pillars around hurt more and more.
local HALL, WALL_STAYS, LEVER_STAYS = at(32762, 32305, 14), 7 * 1000, 8 * 1000
-- ASSUMED(15.40): the wiki of the players tells of up to 700 in all.
local PILLARS_HURT, BEATS = 20, 8
local walls = {
	[2246] = { { 32763, 32292 }, { 32762, 32292 }, { 32761, 32292 } },
	[2247] = { { 32760, 32289 }, { 32760, 32290 }, { 32760, 32291 }, { 32760, 32292 } },
	[2248] = { { 32764, 32292 }, { 32764, 32291 }, { 32764, 32290 }, { 32764, 32289 } },
	[2249] = { { 32760, 32288 }, { 32761, 32288 }, { 32762, 32288 }, { 32763, 32288 }, { 32764, 32288 } },
}
local bricks = { 1270, 1271, 1272, 1273, 1274, 1275 }
local cell = world.region({ areas = { { 32761, 32289, 32763, 32291, 14 } } })
local pillars = {
	at(32762, 32284, 14), at(32765, 32285, 14), at(32767, 32287, 14), at(32768, 32290, 14),
	at(32767, 32293, 14), at(32765, 32295, 14), at(32762, 32296, 14), at(32759, 32295, 14),
	at(32757, 32293, 14), at(32756, 32290, 14), at(32757, 32287, 14), at(32759, 32285, 14),
}
local beating = false

local function brick_at(spot)
	for _, brick in ipairs(bricks) do
		if places.find(brick, spot) then
			return brick
		end
	end
end

local function beat(number)
	if number > BEATS then
		beating = false
		return
	end
	for _, player in ipairs(cell:players()) do
		for _, pillar in ipairs(pillars) do
			world.missile(pillar, player:position(), "energy")
		end
		player:wound({ element = "energy", from = PILLARS_HURT * number, to = PILLARS_HURT * number, effect = "energy hit" })
	end
	after(1000, beat, number + 1)
end

for unique_id, side in pairs(walls) do
	on.use({
		unique_id = unique_id,
		run = function(use)
			if use.item:type() ~= places.LEVER then
				return false
			end
			use.item:become(places.PULLED)
			local lever = use.item:position()
			after(LEVER_STAYS, function() places.change(places.PULLED, places.LEVER, lever) end)
			for _, corner in ipairs(side) do
				local spot = at(corner[1], corner[2], 14)
				local brick = brick_at(spot)
				if brick and places.take(brick, spot) then
					after(WALL_STAYS, function()
						places.clear(spot, HALL)
						places.put(brick, spot)
					end)
				end
			end
			if not beating then
				beating = true
				after(1000, beat, 1)
			end
		end,
	})
end

passages.open({
	unique_id = 9030,
	to = function()
		for _, side in pairs(walls) do
			for _, corner in ipairs(side) do
				if brick_at(at(corner[1], corner[2], 14)) then
					return HALL
				end
			end
		end
		return at(32852, 32287, 14)
	end,
})

--------------------------------------------------------------------- tic tac toe

-- The names of the lost heroes, one under the other: where one of them has an
-- X or an O, that token belongs, and nowhere else.
local CROSS, CIRCLE = 3547, 3548
local BOARD, TOKENS = at(32840, 32264, 14), { [CROSS] = at(32838, 32264, 14), [CIRCLE] = at(32839, 32263, 14) }
local heroes = { "Askuro", "Mantar", "Ildoni", "Maxmof", "Xemodo", "Oxanti" }
local game = { 32838, 32263, 32846, 32275 }

-- A pull sweeps all tokens together and lays out new ones.
on.use({
	unique_id = 2272,
	run = function(use)
		for x = game[1], game[3] do
			for y = game[2], game[4] do
				local tile = world.tile(at(x, y, 14))
				for _, item in ipairs(tile and tile:items() or {}) do
					if item:type() == CROSS or item:type() == CIRCLE then
						item:remove()
					end
				end
			end
		end
		world.create(CROSS, 8, TOKENS[CROSS])
		world.create(CIRCLE, 12, TOKENS[CIRCLE])
		use.item:become(use.item:type() == places.LEVER and places.PULLED or places.LEVER)
	end,
})

local function heroes_named()
	for row, hero in ipairs(heroes) do
		for column = 1, #hero do
			local letter = hero:sub(column, column):upper()
			local spot = BOARD:offset(column - 1, row - 1)
			if (places.find(CROSS, spot) ~= nil) ~= (letter == "X") or (places.find(CIRCLE, spot) ~= nil) ~= (letter == "O") then
				return false
			end
		end
	end
	return true
end

-- One lever on each side of the pillars. Drawing them back from within, with
-- the names right, opens the cracks behind.
local PILLAR, CRACKS = 2153, 6298
local OUTER, INNER = at(32836, 32278, 14), at(32834, 32285, 14)
local row_of_pillars = { at(32835, 32285, 14), at(32836, 32285, 14), at(32837, 32285, 14), at(32838, 32285, 14) }
local cracks = at(32836, 32288, 14)

on.use({
	position = { OUTER, INNER },
	run = function(use)
		local standing = places.find(PILLAR, row_of_pillars[1]) ~= nil
		for _, spot in ipairs(row_of_pillars) do
			if standing then
				places.take(PILLAR, spot)
			else
				places.clear(spot, spot:offset(0, 1))
				places.put(PILLAR, spot)
			end
		end
		use.item:become(use.item:type() == places.LEVER and places.PULLED or places.LEVER)
		if not standing then
			places.change(PORTAL, CRACKS, cracks)
		elseif use.item:position() == INNER and heroes_named() then
			places.change(CRACKS, PORTAL, cracks)
		end
	end,
})

on.step_in({
	position = cracks,
	run = function(step)
		if step.creature:is_player() and places.change(PORTAL, CRACKS, cracks) then
			step.creature:teleport(at(32874, 32275, 14))
			world.effect(step.creature:position(), TELEPORT)
		end
	end,
})

------------------------------------------------------------------ the dream room

-- The lever fills the well with slime. While it does, a sacrifice on each of
-- the four tiles turns the red stone between them into a portal.
local LIFE_RING, POOL, WATER, STONE = 3052, 2886, 1, 1842
local shrine = at(32881, 32270, 14)
local WELL_LEVER = at(32873, 32263, 14)
local dream_room = world.region({ areas = { { 32870, 32262, 32890, 32278, 14 } } })
local well = { at(32874, 32263, 14), at(32875, 32263, 14), at(32874, 32264, 14), at(32875, 32264, 14) }
local DRY, SLIMY = 2094, 2098

local sacrifices = {
	{ at(32881, 32267, 14), function(item) return item:type() == LIFE_RING end },
	{ at(32881, 32273, 14), function(item) return item:type() == DEATH_RING end },
	{ at(32878, 32270, 14), function(item) return item:type() == POOL and item:count() == WATER end },
	{ at(32884, 32270, 14), function(item) return kind(item:type(), "name") == "fire field" end },
}

local function fill_well(from, into)
	for number, spot in ipairs(well) do
		places.change(from + number - 1, into + number - 1, spot)
	end
end

local function drain_well()
	places.change(places.PULLED, places.LEVER, WELL_LEVER)
	fill_well(SLIMY, DRY)
end

local function offered()
	local items = {}
	for number, sacrifice in ipairs(sacrifices) do
		for _, item in ipairs(world.tile(sacrifice[1]):items()) do
			if sacrifice[2](item) then
				items[number] = item
			end
		end
		if not items[number] then
			return nil
		end
	end
	return items
end

local watching = false
local function watch()
	if not places.find(places.PULLED, WELL_LEVER) then
		watching = false
		return
	elseif #dream_room:players() == 0 then
		watching = false
		places.change(PORTAL, STONE, shrine)
		drain_well()
		return
	end
	local items = places.find(STONE, shrine) and offered()
	if items then
		for _, item in ipairs(items) do
			item:remove(1)
		end
		places.change(STONE, PORTAL, shrine)
		world.effect(shrine, "energy hit")
	end
	after(1000, watch)
end

on.use({
	unique_id = 2004,
	run = function(use)
		if use.item:type() == places.PULLED then
			drain_well()
			return
		elseif not places.change(places.LEVER, places.PULLED, WELL_LEVER) then
			return false
		end
		fill_well(DRY, SLIMY)
		if not watching then
			watching = true
			watch()
		end
	end,
})

on.step_in({
	position = shrine,
	run = function(step)
		if step.creature:is_player() and places.change(PORTAL, STONE, shrine) then
			drain_well()
			step.creature:teleport(at(32920, 32296, 13))
			world.effect(step.creature:position(), TELEPORT)
		end
	end,
})

------------------------------------------------------------------ the dreampaths

passages.open({ unique_id = 2250, to = at(32915, 32263, 14) })
passages.open({ unique_id = 2251, to = at(32946, 32270, 13) })
passages.open({ unique_id = 2252, to = at(32976, 32270, 14) })
passages.open({ unique_id = 2253, to = at(32933, 32282, 13) })
passages.open({
	unique_id = { 2254, 2255 },
	to = at(32753, 32344, 14),
	passed = function(player)
		player:achieve("Lucid Dreamer")
	end,
})

local words = { "YOU ARE DREAMING!", "WAKE UP!", "TIC TAC", "TAC", "TIC" }

on.step_in({
	action_id = 9049,
	run = function(step)
		local player = step.creature
		if player:is_player() then
			player:say(words[math.random(#words)], step.position:offset(math.random(-3, 3), math.random(-3, 3)), player)
		end
	end,
})

------------------------------------------------------------ the two orders' halls

-- The portals into the rooms with the altars, for the officers of an order.
local OFFICERS = 2
passages.open({
	position = at(32840, 32226, 14),
	effect = "poff",
	to = function(player)
		return orders.rank(player, orders.nightmare) >= OFFICERS and at(32835, 32225, 14) or at(32844, 32228, 14)
	end,
})
passages.open({
	position = at(32788, 32227, 14),
	effect = "poff",
	to = function(player)
		return orders.rank(player, orders.brotherhood) >= OFFICERS and at(32784, 32226, 14) or at(32790, 32227, 14)
	end,
})

-- On an altar a small diamond becomes a document. Only the heads of an order
-- write them, as many as they bring diamonds.
local DIAMOND, HEAD = 3028, 4
local FOLLOWER, OFFICER, LEADER = 768, 769, 770
local altars = {
	[3041] = { orders.nightmare, at(32836, 32221, 14), FOLLOWER },
	[3042] = { orders.nightmare, at(32837, 32229, 14), LEADER },
	[3043] = { orders.nightmare, at(32833, 32225, 14), OFFICER },
	[3045] = { orders.brotherhood, at(32784, 32222, 14), FOLLOWER },
	[3046] = { orders.brotherhood, at(32785, 32230, 14), LEADER },
	[3047] = { orders.brotherhood, at(32781, 32226, 14), OFFICER },
}

for unique_id, altar in pairs(altars) do
	local order, spot, document = altar[1], altar[2], altar[3]
	on.use({
		unique_id = unique_id,
		run = function(use)
			if use.item:type() ~= places.LEVER then
				return false
			elseif orders.rank(use.player, order) < HEAD then
				return use.player:refuse("You still don't have permission.")
			elseif not places.take(DIAMOND, spot) then
				return use.player:refuse("You need to offer a small diamond.")
			end
			world.create(document, 1, spot)
			world.effect(spot, TELEPORT)
			use.item:become(places.PULLED)
			local lever = use.item:position()
			after(4000, function() places.change(places.PULLED, places.LEVER, lever) end)
		end,
	})
end

-- The documents: the outfit for members, the addons for higher ranks.
local documents = {
	[FOLLOWER] = { rank = 1, told = "outfit" },
	[OFFICER] = { rank = 2, addon = 1, told = "first addon" },
	[LEADER] = { rank = 3, addon = 2, told = "second addon" },
}

on.use({
	type = { FOLLOWER, OFFICER, LEADER },
	run = function(use)
		local player, document = use.player, documents[use.item:type()]
		local order, rank = orders.of(player)
		if not order or rank < document.rank then
			return player:refuse("Your rank does not allow you to use this document.")
		elseif document.addon and not player:has_outfit(order.outfit) then
			return player:refuse("You need the outfit first.")
		elseif player:has_outfit(order.outfit, document.addon) then
			return player:refuse(("You have already obtained this %s!"):format(document.addon and "addon" or "outfit"))
		elseif not use.item:remove(1) then
			return
		end
		player:give_outfit(order.outfit, document.addon)
		player:message(("You have received the %s %s!"):format(order.outfit, document.told))
		world.effect(player:position(), "green magic")
		if player:has_outfit(order.outfit, 3) then
			player:achieve(order.walks)
		end
	end,
})

------------------------------------------------------------ the Knightwatch Tower

-- Its portals take an orichalcum pearl, and each floor needs a higher rank.
local PEARL = 5021
local tower = {
	[3048] = { 1, at(32360, 31782, 7) }, -- Carlin
	[3049] = { 1, at(32369, 32241, 7) }, -- Thais
	[3050] = { 1, at(32750, 32344, 14) }, -- the Dream Realm
	[3051] = { 2, at(32649, 31925, 11) }, -- Kazordoon
	[3052] = { 2, at(32732, 31634, 7) }, -- Ab'Dendriel
	[3053] = { 2, at(32181, 32436, 7) }, -- Fibula
	[3054] = { 4, at(33213, 32454, 1) }, -- Darashia
	[3055] = { 4, at(33194, 32853, 8) }, -- Ankrahmun
	[3056] = { 4, at(32417, 32139, 15) }, -- Mintwallin
}

for unique_id, portal in pairs(tower) do
	passages.open({
		unique_id = unique_id,
		to = portal[2],
		may = function(player)
			local _, rank = orders.of(player)
			return rank ~= nil and rank >= portal[1] and player:take(PEARL, 1)
		end,
	})
end
