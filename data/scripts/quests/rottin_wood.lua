-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Rottin Wood and the Married Men.
local quests, places, tools = include("tools/quests"), include("quests/places"), include("tools/common")
local skinning, items = include("tools/skinning"), include("items")
local at = world.position

local ROTTIN = "U8_7.RottinWoodAndTheMarriedMen."
local MISSION = ROTTIN .. "Mission03"

---------------------------------------------------------- 2: the broken walls

local FIXED, FIXED_FOR = ROTTIN .. "RottinStart", 2 * 60
-- Which of them the player fixed, one bit for each.
local WHICH = "quests.rottin_wood.walls"

for number, wall in ipairs({
	{ at(32647, 32216, 7), 12183, planks = 6474 },
	{ at(32660, 32213, 7), 12183, planks = 6474 },
	{ at(32644, 32183, 6), 12185, planks = 6473 },
	{ at(32660, 32201, 7), 12184, planks = 6473 },
	{ at(32652, 32200, 5), 12185, planks = 6473 },
}) do
	local mark = 2 ^ (number - 1)
	quests.want("hammer", {
		position = wall[1],
		run = function(use, _, tile)
			local player, broken = use.player, tile:item(wall[2])
			if player:quest(MISSION) ~= 3 or not (broken or tile:item(wall.planks)) then
				return false
			end
			local fixed = player:quest(FIXED)
			local which = fixed > 0 and player:data(WHICH) or 0
			if bit.band(which, mark) ~= 0 then
				player:message("You already fixed this wall.")
				return
			end
			if broken then
				tools.change_for(FIXED_FOR, broken, wall.planks)
			end
			player:set_data(WHICH, bit.bor(which, mark))
			player:set_quest(FIXED, fixed + 1)
			player:message("You fixed this broken wall.")
		end,
	})
end

------------------------------------------------- 3: the travelling merchants

local NET, TRAP, CAPTURED, FLOOR = 12186, 12187, 12189, 10480
local FIR, fir = 2768, at(32662, 32190, 7)
local MERCHANT, TRAPS, WAIT = "Travelling Merchant", 5, 5 * 60
local LAID, RELEASED = ROTTIN .. "Trap", ROTTIN .. "Corpse"
local arrivals = {
	at(32656, 32182, 7), at(32660, 32181, 7), at(32661, 32184, 7), at(32662, 32181, 7), at(32657, 32185, 7),
}
local road = world.region({ areas = { { 32651, 32178, 32668, 32190, 7 } } })

local function catch()
	for _, merchant in ipairs(road:monsters(MERCHANT)) do
		world.effect(merchant:position(), "stones")
		merchant:vanish()
	end
	for _, place in ipairs(road:tiles()) do
		if places.take(TRAP, place) then
			world.create(CAPTURED, 1, place)
		end
	end
	places.take(FIR, fir)
end

on.use({
	type = NET,
	run = function(use)
		local player, target = use.player, use.target
		if not target or not target:is_item() or target:type() ~= FLOOR or player:quest(MISSION) ~= 5 then
			return false
		elseif not road:contains(use.at) or places.find(TRAP, use.at) then
			player:refuse("This is no good place for a trap.")
			return
		end
		if not use.item:remove(1) or not world.create(TRAP, 1, use.at) then
			return
		end
		local laid = player:quest(LAID) + 1
		if laid < TRAPS then
			player:set_quest(LAID, laid)
			player:say(
				"You place the trap carefully on the ground. Between twigs and leaves it is almost invisible."
			)
			return
		end
		player:set_quest(LAID, 0)
		player:say(
			"It looks like the merchants are about to arrive, better hide somewhere "
				.. "where you can see what's going on in the area."
		)
		player:teleport(at(32660, 32193, 7))
		world.effect(player:position(), "stones")
		places.put(FIR, fir)
		for _, place in ipairs(arrivals) do
			world.monster(MERCHANT, place)
		end
		after(WAIT * 1000, catch)
	end,
})

on.use({
	type = CAPTURED,
	run = function(use)
		local player = use.player
		local released = player:quest(RELEASED)
		if player:quest(MISSION) ~= 5 or released >= TRAPS or not use.item:remove(1) then
			return false
		end
		player:set_quest(RELEASED, released + 1)
		player:say(
			"You take no more gold than you actually need and release the merchant "
				.. "who makes away the very second you remove the ropes."
		)
	end,
})

----------------------------------------------------------- 3: the lucky charm

-- A knife of either kind gets the foot of a rabbit. ASSUMED(15.40): how often.
local FOOT, NEXT_CORPSE = 12172, 4302
local rabbits = {
	[4173] = { FOOT, NEXT_CORPSE, 25 }, [6017] = { FOOT, NEXT_CORPSE, 25 }, [4301] = { FOOT, NEXT_CORPSE, 25 },
}

quests.want({ "obsidian_knife", "kitchen_knife" }, {
	type = items.types(rabbits), carried = true,
	run = function(use)
		return skinning.try(use, rabbits, "Skin-Deep", 500)
	end,
})

-- With a ribbon around it, it is a present.
local RIBBON, CHARM = 12171, 12173

quests.use_on(RIBBON, {
	type = FOOT, carried = true,
	run = function(use, foot)
		if use.player:quest(MISSION) ~= 1 then
			return false
		end
		items.trade(use.player, { items = { use.item, foot }, gives = { { CHARM, 1 } } })
	end,
})
