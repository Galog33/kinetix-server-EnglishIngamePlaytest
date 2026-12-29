-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Demon's Lullaby: from the server save of May 7 to that of May 14 the Demon
-- Mother, in the Jakundaf Desert, gives each player one of her babies. Used once
-- it tells what it wants, and used on that thing within fifteen seconds it is
-- happy and sleeps for twenty hours. After six wishes it goes back to her for a
-- doll. With enough babies back, the world learns more for a week. The sources
-- are the pages of the fansites.
-- ASSUMED(15.40): the words of the messages.
local gathering, lullaby = include("events/gathering"), include("events/demons_lullaby")
local quest = lullaby.quest

local MOTHER_AT = world.position(32640, 32112, 7)
local LISTENS_FOR, SLEEPS_FOR = 15, 20 * 60 * 60 -- seconds
local BOG_RAIDER, SICK_FOR = 299, 5

local listens = {} -- until when the baby of each player does, by character

local function is_in(place, at)
	local floors = place[5]
	return at.x >= place[1] and at.y >= place[2] and at.x <= place[3] and at.y <= place[4]
		and at.z >= floors[1] and at.z <= floors[2]
end

local function is_named(names, name)
	for _, wanted in ipairs(names) do
		if name == wanted then
			return true
		end
	end
	return false
end

-- Whether it is what the baby wants, and whether that is the very thing it was
-- used on, and not the ground below.
local function serves(wish, use)
	if wish.place then
		return is_in(wish.place, use.player:position())
	end
	local target = use.target
	if target and target ~= use.item and not target:is_player() and is_named(wish.names, target:name():lower()) then
		return true, true
	end
	local tile = use.at and world.tile(use.at)
	return tile ~= nil and is_named(wish.names, (kind(tile:types()[1], "name") or ""):lower())
end

local function please(player, baby)
	local pleased = (quest:mark(player, "pleased") or 0) + 1
	quest:set_mark(player, "pleased", pleased)
	listens[player:character()] = nil
	world.effect(player:position(), "hearts")
	if pleased >= lullaby.WISHES then
		baby:become(lullaby.PLEASED)
		return player:message("The baby is pleased. Bring it back to its mother!")
	end
	quest:set_mark(player, "sleeps_until", time() + SLEEPS_FOR)
	lullaby.new_wish(player)
	baby:become(lullaby.ASLEEP)
	player:message("The baby is happy and falls asleep.")
end

local function listen(player, baby, wish)
	local character = player:character()
	baby:become(wish.kisses and lullaby.KISSING or lullaby.WISHING)
	listens[character] = time() + LISTENS_FOR
	player:message(wish.text)
	after((LISTENS_FOR + 1) * 1000, function()
		if baby:exists() and listens[character] and time() >= listens[character] then
			listens[character] = nil
			baby:become(lullaby.AWAKE)
			if player:exists() then
				player:message("The baby starts to cry again.")
			end
		end
	end)
end

local function offer(use, wish)
	local player, baby = use.player, use.item
	local character = player:character()
	if time() > (listens[character] or 0) then
		baby:become(lullaby.AWAKE)
		return player:message("The baby starts to cry again. Get its attention first.")
	end
	local served, itself = serves(wish, use)
	if not served then
		return player:message("The baby does not want this.")
	end
	if wish.eats and itself then
		world.effect(use.at or player:position(), "blood")
		if use.target:is_item() then
			use.target:remove(1)
		else
			use.target:vanish()
		end
	end
	if wish.sick then
		player:disguise_as(BOG_RAIDER, SICK_FOR)
	end
	local times = quest:mark(player, "times") - 1
	if times <= 0 then
		return please(player, baby)
	end
	quest:set_mark(player, "times", times)
	listens[character] = time() + LISTENS_FOR
	player:message(wish.found and ("You fish out %s. There is still something."):format(wish.found[math.random(#wish.found)])
		or "The baby wants more!")
end

on.use({
	type = { lullaby.AWAKE, lullaby.WISHING, lullaby.ASLEEP, lullaby.PLEASED, lullaby.KISSING },
	far = true,
	run = function(use)
		local player, baby = use.player, use.item
		local type, wish = baby:type(), lullaby.wish_of(player)
		if not quest.is_on then
			player:message("The baby does not react any more.")
		elseif not wish then
			player:message("This is not your baby.")
		elseif type == lullaby.PLEASED then
			player:message("The baby is pleased. Bring it back to its mother!")
		elseif type == lullaby.ASLEEP then
			if time() < (quest:mark(player, "sleeps_until") or 0) then
				player:message("The baby is fast asleep.")
			else
				baby:become(lullaby.AWAKE)
				player:message("The baby wakes up and starts to cry.")
			end
		elseif type == lullaby.AWAKE then
			listen(player, baby, wish)
		else
			offer(use, wish)
		end
	end,
})

quest:on_open(function() gathering.visitor("Demon Mother", MOTHER_AT) end)

on.login(function(player)
	if quest:has_reward() then
		player:message("Your world has pleased the demon mother. You gain more experience!", "login")
	elseif not quest.is_on and quest:is_recent() then
		player:message("The demon mother is disappointed with your world.", "login")
	end
end)
