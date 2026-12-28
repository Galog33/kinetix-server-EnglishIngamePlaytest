-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Barbarian Test of Svargrond: ten sips of mead, a bear to hug and a
-- mammoth to push.
local TEST = "U8_0.BarbarianTest."
local QUESTLINE = TEST .. "Questline"

------------------------------------------------------------------ 1: the mead

local ROUND, IN_A_ROW = 20, 10 -- sips
local STAYS_UP = 80 -- percent
local ON_THE_FLOOR = 111 -- what who passed out looks like
local SIPS, GOOD_SIPS = TEST .. "MeadTotalSips", TEST .. "MeadSuccessSips"

local function sip(player)
	player:set_quest(SIPS, player:quest(SIPS) + 1)
	if math.random(100) > STAYS_UP then
		player:say("The mead was too strong. You passed out for a moment.")
		player:disguise_as_item(ON_THE_FLOOR, 1)
		world.effect(player:position(), "green rings")
		player:set_quest(GOOD_SIPS, 0)
		return
	end
	local good = player:quest(GOOD_SIPS) + 1
	player:set_quest(GOOD_SIPS, good)
	if good < IN_A_ROW then
		player:say("The world seems to spin but you manage to stay on your feet.")
		return
	end
	player:say("10 sips in a row. Yeah!")
	player:set_quest(QUESTLINE, 3)
	player:set_quest(TEST .. "Mission01", 3)
end

on.use({
	position = world.position(32201, 31154, 7),
	run = function(use)
		local player = use.player
		local step = player:quest(QUESTLINE)
		if step >= 3 then
			player:say("You already passed the test, no need to torture yourself anymore.")
		elseif step >= 1 and player:quest(SIPS) >= ROUND then
			player:say("Ask Sven for another round.")
			player:set_quest(QUESTLINE, 1)
			player:set_quest(TEST .. "Mission01", 1)
		elseif step == 2 then
			sip(player)
		else
			return false
		end
	end,
})

------------------------------------------------------------------ 2: the bear

local BUCKET, HORN, FULL_HORN = 7142, 7140, 7141
local BEAR, SLEEPING = 7174, 7175
-- ASSUMED(15.40): that the horn is empty then. The bear wakes up by itself.

on.use({
	type = HORN,
	run = function(use)
		if not use.target or not use.target:is_item() or use.target:type() ~= BUCKET then
			return false
		end
		if use.item:become(FULL_HORN) then
			use.player:say("You fill your horn with ale.")
			world.effect(use.at, "blue magic")
		end
	end,
})

on.use({
	type = FULL_HORN,
	run = function(use)
		local bear = use.target
		if not bear or not bear:is_item() or bear:type() ~= BEAR then
			return false
		end
		if use.item:become(HORN) and bear:become(SLEEPING) then
			use.player:say("The bear is now unconscious.")
			world.effect(use.at, "stun")
		end
	end,
})

on.use({
	type = BEAR,
	run = function(use)
		local player = use.player
		player:say("Grr.", use.item:position())
		player:say("The bear is not amused by the disturbance.")
		player:hurt(math.random(10, 30))
		world.effect(player:position(), "poff")
	end,
})

on.use({
	type = SLEEPING,
	run = function(use)
		local player, bear = use.player, use.item
		if player:quest(QUESTLINE) ~= 4 then
			player:say("You don't feel like hugging an unconcious bear.")
			return
		end
		player:say("You hug the unconcious bear.")
		player:set_quest(QUESTLINE, 5)
		player:set_quest(TEST .. "Mission02", 2)
		player:achieve("Bearhugger")
		world.effect(bear:position(), "sleep")
		bear:become(BEAR)
	end,
})

--------------------------------------------------------------- 3: the mammoth

local MAMMOTH, PUSHED = 7176, 7177

on.use({
	type = MAMMOTH,
	run = function(use)
		local player, mammoth = use.player, use.item
		if player:quest(QUESTLINE) ~= 6 then
			return false
		elseif not player:has_condition("drunkenness") then
			player:say("You are not drunk enought to hustle a mammoth.")
			return
		end
		player:say("You hustle the mammoth. What a fun. *hicks*.")
		player:set_quest(QUESTLINE, 7)
		player:set_quest(TEST .. "Mission03", 2)
		world.effect(mammoth:position(), "sleep")
		mammoth:become(PUSHED)
	end,
})
