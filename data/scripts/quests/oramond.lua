-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What is done around Rathleton for the votes of its magistrate, and the room
-- of the Glooth Fairy. How many a vote takes is in `lib/quests/oramond.lua`,
-- and how long roots and flowers take to grow back is written in the items.
local oramond, places = include("quests/oramond"), include("quests/places")
local at = world.position
local MINUTE = 60

---------------------------------------------------------------- to take roots

local JUICY_ROOTS = 21291
local HARVESTED = { [21104] = 21106, [21105] = 21107 }
local LUCK = 50 -- ASSUMED(15.40): half of the attempts are in vain

on.use({
	type = { 21104, 21105 },
	run = function(use)
		local player, root = use.player, use.item
		local works = math.random(100) <= LUCK
		if works then
			local given, reason = player:give(JUICY_ROOTS, 1)
			if not given then
				return player:refuse(reason)
			end
			oramond.begin(player)
			if oramond.get(player, "ToTakeRoots.Mission") < 1 then
				oramond.set(player, "ToTakeRoots.Mission", 1)
			end
			oramond.add(player, "ToTakeRoots.Count")
		end
		world.effect(root:position(), "green rings")
		root:become(HARVESTED[root:type()])
		player:message(works and "You successfully harvest some juicy roots."
			or "Your harvesting attempt destroyed more of the juicy roots than you could salvage.")
	end,
})

on.use({
	type = { 21106, 21107 },
	run = function(use)
		use.player:message("This root has already been harvested, nothing to gain here.")
	end,
})

------------------------------------------------------- the powder of the stars

local BELL, EMPTY_BELL, POLLEN = 21088, 21090, 21089
local DIZZY, DIZZY_FOR = 30, 10 -- ASSUMED(15.40): the odds, in percent

on.use({
	type = BELL,
	run = function(use)
		local player, bell = use.player, use.item
		local given, reason = player:give(POLLEN, 1)
		if not given then
			return player:refuse(reason)
		end
		oramond.add(player, "ThePowderOfTheStars.Harvested")
		local place = bell:position()
		world.effect(place, "blue magic")
		bell:become(EMPTY_BELL)
		if math.random(100) <= DIZZY then
			player:afflict("drunkenness", DIZZY_FOR)
			player:say("Achoo! You spill the pollen into your bag.", place)
		else
			player:say("You collected the smelly pollen into a bag.", place)
		end
	end,
})

------------------------------------------------------------ the ancient sewers

local TIGHT, BREAKS_AFTER = 21792, 2 * MINUTE
local TRAIL = "U10_50.DarkTrails.Mission03"
local LEAKS = {
	[21039] = {
		"<squeeak> <squeaaal> <scrit scrit click> This should hold tight.",
		"<squeaaak> <skreeek> There. This valve is tight again.",
	},
	[21040] = {
		"<screech> <scrit scrit click> This should hold tight.",
		"<squeal> <whirrrrr> <click> Alright, this valve's closed now.",
	},
}

on.use({
	type = { 21039, 21040 },
	run = function(use)
		local player, leak = use.player, use.item
		local place, sounds = leak:position(), LEAKS[leak:type()]
		if not places.turn_for(leak, TIGHT, BREAKS_AFTER) then
			return
		end
		player:say(sounds[math.random(#sounds)], place)
		world.effect(place, "blocked hit")
		if oramond.get(player, "TheAncientSewers.Door") < 1 then
			return
		end
		oramond.add(player, "TheAncientSewers.Repairs")
		if oramond.get(player, "TheAncientSewers.Repairs") >= oramond.REPAIRS and player:quest(TRAIL) < 1 then
			player:set_quest(TRAIL, 1)
		end
	end,
})

----------------------------------------------------------------------- probing

local DETECTOR, DEVICE, ACTIVE, ASHES, PRINTOUT = 21192, 21208, 21211, 21212, 21301
local NEW_SEWERS = world.region({ areas = { { 33612, 31867, 33679, 31983, 10 }, { 33607, 31905, 33664, 31953, 11 } } })
local REACH, HOLDS_FOR = 15, MINUTE -- ASSUMED(15.40): how close is close enough, and how long it lasts
local spots, placed = {}, {}

-- Each player has a spot of their own, until it was probed.
local function is_abnormal(player, place)
	local who = player:number()
	spots[who] = spots[who] or NEW_SEWERS:places(1)[1]
	local spot = spots[who]
	return spot ~= nil and spot.z == place.z
		and math.max(math.abs(spot.x - place.x), math.abs(spot.y - place.y)) <= REACH
end

local function burn_out(place)
	local ashes = world.create(ASHES, 1, place)
	after(MINUTE * 1000, function()
		if ashes and ashes:exists() then
			ashes:remove()
		end
	end)
end

on.use({
	type = DETECTOR,
	run = function(use)
		if oramond.get(use.player, "Probing.Mission") ~= 1 then
			return use.player:refuse("Sorry, not possible.")
		end
		use.player:message(is_abnormal(use.player, use.player:position())
			and "The device reads: 'abnormal glooth structure detected, possible probing location'"
			or "Hm... the device reads: 0,0,zero,0,zero which may roughly translate to: NOTHING OF INTEREST HERE")
	end,
})

on.use({
	type = DEVICE,
	run = function(use)
		local player, device = use.player, use.item
		if oramond.get(player, "Probing.Mission") ~= 1 then
			return player:refuse("Sorry, not possible.")
		elseif device:carrier() then
			return player:message("You should place it on the ground first, at the right spot.")
		end
		local place = device:position()
		if not is_abnormal(player, place) then
			device:remove()
			world.effect(place, "poff")
			burn_out(place)
			return player:message("This was not the right spot. The device has just disintegrated.")
		end
		device:become(ACTIVE)
		world.effect(place, "energy hit")
		local mark = { who = player:number(), at = place }
		placed[#placed + 1] = mark
		after(HOLDS_FOR * 1000, function()
			if not mark.done and places.take(ACTIVE, place) then
				burn_out(place)
			end
			for index, other in ipairs(placed) do
				if other == mark then
					table.remove(placed, index)
				end
			end
		end)
	end,
})

on.use({
	type = ACTIVE,
	run = function(use)
		local player, place = use.player, use.item:position()
		for _, mark in ipairs(placed) do
			if not mark.done and mark.at == place and mark.who == player:number() then
				local given, reason = player:give(PRINTOUT, 1)
				if not given then
					return player:refuse(reason)
				end
				mark.done, spots[mark.who] = true, nil
				use.item:remove()
				burn_out(place)
				return player:message("You have successfully gathered the data.")
			end
		end
		player:refuse("Sorry, not possible.")
	end,
})

-------------------------------------------------------------- the Glooth Fairy

local FAIRY, WARNING, OPENS_EVERY = "Glooth Fairy", MINUTE, 15 * MINUTE
local ENTRANCE = world.region({ areas = { { 33658, 31934, 33670, 31940, 9 } } })
local HIDEOUT = world.region({ areas = { { 33678, 31922, 33699, 31943, 9 } } })
local COMES, ARRIVES, OUTSIDE = at(33688, 31937, 9), at(33684, 31932, 9), at(33657, 31943, 9)
local opens_at = 0

local function send(players, to)
	for _, player in ipairs(players) do
		world.effect(player:position(), "teleport")
		player:teleport(to)
	end
	if #players > 0 then
		world.effect(to, "teleport")
	end
end

on.use({
	unique_id = 1020,
	run = function(use)
		if time() < opens_at then
			return use.player:message(("You need to wait %d minutes to use it again."):format(math.ceil((opens_at - time()) / MINUTE)))
		end
		opens_at = time() + OPENS_EVERY
		ENTRANCE:message("Everyone in this place will be teleported into Glooth Fairy's hideout in one minute. No way back!!!")
		after(WARNING * 1000, function()
			send(HIDEOUT:players(), OUTSIDE)
			HIDEOUT:remove_monsters()
			local team = ENTRANCE:players()
			if #team > 0 then
				world.monster(FAIRY, COMES)
				send(team, ARRIVES)
			end
		end)
	end,
})
