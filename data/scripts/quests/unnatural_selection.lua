-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Unnatural Selection.
local at = world.position

local SELECTION = "U8_54.UnnaturalSelection."
local QUESTLINE = SELECTION .. "Questline"

-- Mission 2: a skull that wants to see the world from its highest places, in
-- this order.
local SKULL, TRIP = 10159, SELECTION .. "Mission02"

local pyramid = {}
for x = 33149, 33153 do
	for y = 32841, 32845 do
		-- Around the top of it.
		if x == 33149 or x == 33153 or y == 32841 or y == 32845 then
			pyramid[#pyramid + 1] = at(x, y, 2)
		end
	end
end

for stop, view in ipairs({
	{ at(33263, 31834, 1), "You hold the skull up high. You can resist the urge to have it look through a telescope though." },
	{ at(32711, 31668, 1), "You hold up the skull and let it take a peek over the beautiful elven town through the dense leaves." },
	{ at(32537, 31772, 1), "Thanita gives you a really strange look as you hold up the skull, but oh well." },
	{ at(33216, 32450, 1), "That was a real easy one. And you are used to getting strange looks now, so whatever!" },
	{ pyramid, "Wow, it's hot up here. Luckily the skull can't get a sunburn any more, but you can, so you better descend again!" },
	{
		{ at(32588, 32801, 4), at(32580, 32743, 4), at(32628, 32745, 4), at(32629, 32745, 4), at(32689, 32742, 4) },
		"Considering that higher places around here aren't that easy to reach, you think the view from here is tolerably good.",
	},
	{ at(32346, 32808, 2), "Yep, that's a pretty high spot. If Lazaran ever sees what the skull sees, he'd be pretty satisfied with that nice view." },
	{ at(32789, 31238, 3), "Well, there are higher spots around here, but none of them is as easily reachable as this one. It just has to suffice." },
	{ at(32236, 31096, 2), "Nice! White in white as far as the eye can see. Time to leave before your fingers turn into icicles." },
	{ at(32344, 32265, 0), "That's definitely one of the highest spots in whole Tibia. If that's not simply perfect you don't know what it is." },
	{ at(32316, 31752, 0), "What a beautiful view. Worthy of a Queen indeed! Time to head back to Lazaran and show him what you got." },
}) do
	on.step_in({
		position = view[1],
		run = function(step)
			local player = step.creature
			if player:is_player() and player:quest(TRIP) == stop and player:carries(SKULL) >= 1 then
				player:set_quest(TRIP, stop + 1)
				player:say(view[2])
			end
		end,
	})
end

-- Mission 3: a dance for Krunus. Each step is west or east, and north or
-- south, of the middle.
local STEP, middle = SELECTION .. "DanceStatus", at(32991, 31497, 1)
local dance = {
	{ 0, 0 }, { -1, 1 }, { 0, 0 }, { 1, 1 }, { 0, 0 }, { 0, 1 }, { -1, 0 }, { 0, -1 },
	{ 1, 0 }, { 0, -1 }, { 0, 0 }, { -1, -1 }, { 0, 0 }, { 1, -1 }, { 0, 0 }, { 0, -1 },
}
local floor = {}
for x = -1, 1 do
	for y = -1, 1 do
		floor[#floor + 1] = middle:offset(x, y)
	end
end

local function place_of(step)
	return dance[step] and middle:offset(dance[step][1], dance[step][2])
end

local function show(step)
	world.effect(place_of(step), "small plants")
	world.effect(place_of(step), "biting plant")
end

on.step_in({
	position = floor,
	run = function(step)
		local player = step.creature
		local danced = player:is_player() and player:quest(STEP)
		if not danced or not dance[danced] then
			return
		elseif step.position ~= place_of(danced) then
			player:set_quest(STEP, 1)
			player:say("You did it wrong. now you have to start again.")
			show(1)
			return
		elseif danced == 1 then
			player:say("Dance for the mighty Krunus!")
		end
		player:set_quest(STEP, danced + 1)
		if dance[danced + 1] then
			show(danced + 1)
			return
		end
		player:set_quest(SELECTION .. "Mission03", 3)
		player:set_quest(QUESTLINE, 7)
		player:say("Krunus should be pleased.")
		player:achieve("Talented Dancer")
	end,
})

-- Mission 5: a crystal that catches the sun.
local LIGHT = SELECTION .. "Mission05"

on.use({
	position = at(32982, 31431, 1),
	run = function(use)
		local player = use.player
		if player:quest(LIGHT) ~= 1 then
			return false
		end
		player:set_quest(QUESTLINE, 11)
		player:set_quest(LIGHT, 2)
		player:say(
			"A ray of sunlight comes down from the heaven and hits the crystal. Wow. "
				.. "That probably means Fasuon is supporting."
		)
		world.effect(use.item:position(), "holy area")
	end,
})
