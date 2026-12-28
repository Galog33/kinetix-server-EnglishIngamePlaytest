-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Rookie Guard: what new players do in its missions. The tiles that show
-- them the way are in `scripts/quests/rookie_guard_way.lua`, Kraknaknork and
-- his lair in `scripts/fights/kraknaknork.lua`.
-- ASSUMED(15.40): the waits and the experience, from Canary.
local quests = include("tools/quests")
local guard, places, hunts = include("quests/rookie_guard"), include("quests/places"), include("quests/hunts")
local at = world.position
local MINUTE, DAY = 60, 24 * 60 * 60

----------------------------------------------------------- mission 2: defence

local STONE, STONE_WAIT = 12724, "rookie-guard-stone"

on.use({
	action_id = 40005, -- the stone pile
	run = function(use)
		local player = use.player
		local mission = guard.at(player, 2)
		if mission < 1 then
			return
		elseif mission > 3 then
			player:message("You don't need any stones anymore. Rookgaard's defences have been fortified.")
		elseif player:wait_left(STONE_WAIT) > 0 then
			player:message("You have to wait a few minutes before you can pick up a new stone.")
		else
			local given, reason = player:give(STONE, 1)
			if not given then
				player:refuse(reason)
				return
			end
			player:start_wait(STONE_WAIT, 2 * MINUTE)
			if mission == 1 then
				guard.advance(player, 2, 2)
			end
		end
	end,
})

-- On the bar, two on the academy and one on the shop.
for number, mark in ipairs({ 40006, 40007, 40008, 40009 }) do
	local catapult = 2 ^ (number - 1)
	quests.use_on(STONE, {
		action_id = mark,
		run = function(use)
			local player = use.player
			local mission = guard.at(player, 2)
			if mission < 2 or mission > 3 then
				return false
			elseif guard.has(player, "Catapults", catapult) then
				player:message("You have already loaded a stone on this catapult. Look around on other roofs to find the remaining catapults.")
				return
			end
			use.item:remove(1)
			guard.add(player, "Catapults", catapult)
			guard.advance(player, 2, mission + 1)
			player:gain_experience(5)
			player:message(mission == 2
				and "You load the heavy stone on the catapult. Now, get another stone and find the remaining catapult."
				or "You loaded the last stone on the catapults. Time to return to Vascalir.")
		end,
	})
end

------------------------------------------------ mission 3: a rational request

hunts.each({
	monster = "Rat", party = true,
	run = function(player)
		local count = guard.get(player, "RatKills")
		if guard.at(player, 3) == 1 and count < 5 then
			guard.set(player, "RatKills", count + 1)
		end
	end,
})

----------------------------------------------------- mission 5: web of terror

-- How far it is: 1 without grease, 2 with it, 3 with the web, 4 for who the
-- queen caught, and 5 once Vascalir got the web.
local GREASE, HIDDEN_FOR, SAMPLED = 12727, 2 * MINUTE, 3

local function send_back(step, text)
	step.creature:message(text)
	step.creature:teleport(step.from)
end

on.step_in({
	unique_id = 25022, -- the hole to the spiders
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		end
		local mission = guard.at(player, 5)
		if mission < 1 or mission == SAMPLED or mission > 4 then
			send_back(step, "You have no business down there.")
		end
	end,
})

on.use({
	type = GREASE,
	run = function(use)
		local player = use.player
		local mission = guard.at(player, 5)
		if mission < 1 then
			return
		elseif mission == SAMPLED or mission > 4 then
			player:message("You already retrieved some of the spider queen's web. No need to go back down there.")
			return
		end
		player:hide(HIDDEN_FOR)
		guard.advance(player, 5, 2)
		guard.tell(player, "You rub the strange grease on your body. The spider queen will not be able to smell you for about 2 minutes. Hurry!", { 32018, 32098, 11 })
	end,
})

on.step_in({
	unique_id = 25023, -- the hole to the queen
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		end
		local mission = guard.at(player, 5)
		if mission == 1 then
			guard.tell(player, "Don't enter the lair without a protective grease. Use one of the stones to the north to become invisible to her.", { 32014, 32096, 11 })
			player:teleport(step.from)
		elseif mission == SAMPLED then
			guard.tell(player, "You already have the spider queen's web. You should go back to Vascalir and not take any further risks.")
			player:teleport(step.from)
		end
	end,
})

on.use({
	action_id = 40010, -- her webs
	run = function(use)
		local mission = guard.at(use.player, 5)
		if mission ~= 2 and mission ~= 4 then
			return false
		end
		guard.advance(use.player, 5, SAMPLED)
		use.player:message("You retrieved some of the spider queen's web. Hurry back before she can smell you again!")
	end,
})

--------------------------------------------------- mission 6: run like a wolf

-- How far it is: 2 looking for the poacher, 3 with his knife, 4 with the
-- leather, 5 on the run, 6 once out in time.
local KNIFE, LEATHER, DEAD_WOLF = 12672, 12740, at(32109, 32132, 11)
local RUN_FOR, START = 25, at(32109, 32131, 11)

on.step_in({
	unique_id = 25024, -- the hole to the den
	run = function(step)
		local player = step.creature
		if player:is_player() and (guard.at(player, 6) < 1 or guard.at(player, 6) > 5) then
			send_back(step, "You have no business down there.")
		end
	end,
})

guard.chest({
	unique_id = 40044, kind = KNIFE, value = "PoacherCorpse", mission = 6, from = 2, to = 2,
	taken = function(player) guard.advance(player, 6, 3) end,
})
guard.chest({ unique_id = 40076, kind = 7876, value = "WarWolfDenChest", mission = 6, from = 1 })

quests.use_on(KNIFE, {
	position = DEAD_WOLF,
	run = function(use)
		local player = use.player
		if guard.at(player, 6) ~= 3 then
			return false
		end
		use.item:remove(1)
		player:hand(LEATHER, 1)
		guard.advance(player, 6, 4)
		player:gain_experience(50)
		player:message("You got the war wolf leather - but you hear a scary howl behind you. Time to get out of here - FAST!")
	end,
})

on.step_in({
	action_id = 50334,
	run = function(step)
		local player = step.creature
		if not player:is_player() or guard.at(player, 6) ~= 4 then
			return
		end
		guard.advance(player, 6, 5)
		player:message("RUUUUUUUUUUUUUUUUUN!")
		world.effect(player:position(), "poff")
		player:hasten({ plus = math.max(20, math.floor(player:speed() * 0.3) - 24), lasts = RUN_FOR })
		after(RUN_FOR * 1000, function()
			if player:exists() and guard.at(player, 6) == 5 then
				guard.advance(player, 6, 4)
				player:teleport(START)
				player:message("Oh no... you were too slow and the wolves caught up with you. You may try again.")
			end
		end)
	end,
})

-- Who leaves the game does not leave the wolves behind.
on.login(function(player)
	if guard.at(player, 6) == 5 then
		guard.advance(player, 6, 4)
	end
end)

------------------------------------------------------------ mission 7: attack

local FIRE, WEAK_FIRE, WEAK_FOR = 12743, 12744, 25
local FRESH_AIR = at(32089, 32152, 9)

on.step_in({
	action_id = 50339, -- the burning vault
	run = function(step)
		local player = step.creature
		if not player:is_player() or guard.at(player, 7) ~= 1 or math.random(100) > 20 then
			return
		end
		player:say("<cough>", step.position, player)
		world.effect(step.position, "red magic")
		player:hurt(1)
		local health, most = player:health(), player:max_health()
		if health <= most / 3 or math.random(100) <= 100 - health / most * 100 then
			player:teleport(FRESH_AIR)
			player:heal(most)
			player:message("You're coughing so badly that you had to return upstairs. Take a few deep breaths and try again.")
		end
	end,
})

on.step_in({
	action_id = 40011,
	run = function(step)
		if step.creature:is_player() and places.find(FIRE, step.position) then
			send_back(step, "This fire is much too hot to walk through it. Use the destroy field rune on the fire to weaken the flames!")
		end
	end,
})

on.use({
	unique_id = 40046, -- the rune on the table
	run = function(use)
		if guard.at(use.player, 7) ~= 1 or not use.target or not use.target:is_item() or use.target:type() ~= FIRE then
			return false
		end
		places.turn_for(use.target, WEAK_FIRE, WEAK_FOR)
		world.effect(use.at, "poff")
		use.player:message("Fire in this stadium can be crossed without taking damage. Open the chest and get out of here!")
	end,
})

guard.chest({ unique_id = 40047, kind = 12675, value = "LibraryChest", mission = 7, from = 1, to = 1 })

----------------------------------------------------- mission 9: rock 'n troll

on.step_in({
	unique_id = 25028, -- the hole to the tunnel
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		elseif guard.at(player, 9) < 1 then
			send_back(step, "You have no business down there.")
		elseif guard.at(player, 9) >= 7 then
			send_back(step, "The cave has collapsed. It's not safe to go down there anymore.")
		end
	end,
})

guard.chest({ unique_id = 40048, kind = 3559, value = "TrollChests", flag = 1, mission = 9, from = 2 })
guard.chest({ unique_id = 40049, kind = 3456, value = "TrollChests", flag = 2, mission = 9, from = 2 })

-- Five beams hold up the tunnel of the trolls.
local HIT = 10
local MISSION, BEAMS = "U9_1.TheRookieGuard.Mission09", "U9_1.TheRookieGuard.TunnelPillars"
-- The mission goes from 2, with every beam whole, to 7.
local STARTED, DONE = 2, 7

for number = 0, 4 do
	local beam = 2 ^ number
	quests.want("pick", {
		unique_id = 40050 + number,
		run = function(use, _, tile)
			local player = use.player
			local mission, weakened = player:quest(MISSION), player:quest(BEAMS)
			if mission < STARTED or mission > DONE then
				return false
			elseif bit.band(weakened, beam) ~= 0 then
				player:message(
					"You've already weakened this beam. Better leave it alone now so it won't collapse "
						.. "before you are out of here."
				)
				return
			end
			player:set_quest(BEAMS, weakened + beam)
			player:set_quest(MISSION, mission + 1)
			player:say("<crack>", tile.position)
			world.effect(tile.position, HIT)
			if mission + 1 == DONE then
				player:message("This was the last beam. Now, get out of here before the cave collapses!")
				player:gain_experience(100)
			else
				player:message("That should weaken the beam enough to make it collapse soon.")
			end
		end,
	})
end

----------------------------------------------------- mission 10: tomb raiding

guard.chest({ unique_id = 40055, kind = 12674, value = "Sarcophagus", mission = 10, from = 1 })
guard.chest({ unique_id = 40077, kind = 3725, count = 5, value = "UnholyCryptChests", flag = 1, mission = 10, from = 1 })
guard.chest({ unique_id = 40078, kind = 7876, value = "UnholyCryptChests", flag = 2, mission = 10, from = 1 })

----------------------------------------------------- mission 11: sweet poison

local FLASK, POISON, DEAD_WASP = 12785, 12784, 5989

quests.use_on(FLASK, {
	type = DEAD_WASP,
	run = function(use)
		if guard.at(use.player, 11) ~= 2 then
			return false
		end
		use.item:become(POISON)
		guard.advance(use.player, 11, 3)
		use.player:message("You carefully gather some of the wasp poison. Bring it back to Vascalir.")
	end,
})

------------------------------------------------ mission 12: into the fortress

-- How far it is: 2 with the bag, 3 with an orc knocked out, 4 looking like
-- one, 5 inside, 6 past the guard, 7 in the kitchen, 8 with the soup poisoned.
local BAG, TRAP, ROLLING_PIN, BONE = 2853, 12788, 12789, 12674
local BAG_WAIT = "rookie-guard-bag"

on.use({
	unique_id = 40056, -- another bag every day, for who lost something
	run = function(use)
		local player = use.player
		local mission = guard.at(player, 12)
		if mission < 1 then
			return
		elseif mission > 13 or guard.get(player, "AcademyChest") >= 1 and player:wait_left(BAG_WAIT) > 0 then
			player:message("It is empty.")
			return
		end
		local bag, reason = player:give_filled(BAG, { { BONE, 1 }, { POISON, 1 }, { ROLLING_PIN, 1 }, { TRAP, 1 } })
		if not bag then
			player:refuse(reason)
			return
		end
		player:start_wait(BAG_WAIT, DAY)
		guard.set(player, "AcademyChest", 1)
		player:message("You have found a bag.")
	end,
})

local ORC_AT_REST, ORC_ASLEEP = 12790, 12791

on.use({
	type = ROLLING_PIN,
	run = function(use)
		local player, target = use.player, use.target
		local mission = guard.at(player, 12)
		if mission < 2 or mission > 13 or not (target and target:is_item() and target:type() == ORC_AT_REST) then
			player:message("You have no reason to do such an insidious thing.")
			return
		end
		places.turn_for(target, ORC_ASLEEP, MINUTE)
		if mission == 2 then
			guard.advance(player, 12, 3)
			player:gain_experience(50)
		end
		player:message("You knock the unsuspicious orc unconscious. Use him to disguise yourself as orc!")
	end,
})

on.use({
	type = ORC_ASLEEP,
	run = function(use)
		local player = use.player
		local mission = guard.at(player, 12)
		if mission < 3 or mission > 13 then
			return
		end
		player:disguise("Orc", 5 * MINUTE)
		if mission == 3 then
			guard.advance(player, 12, 4)
		end
		player:message("You look almost like an orc. It won't fool all orcs, but the stupid guardsman in front of the fortress should fall for it.")
	end,
})

-- The guard runs after the bone, and wild dogs after the guard.
local GUARD, POST, ASIDE, AWAY_FOR = 12792, at(31977, 32150, 7), at(31977, 32154, 7), 2 * MINUTE

quests.use_on(BONE, {
	type = GUARD,
	run = function(use, target)
		local player = use.player
		local mission = guard.at(player, 12)
		if mission < 5 then
			return false
		end
		target:remove()
		world.effect(POST, "teleport")
		local running = { world.monster("Running Elite Orc Guard", POST:offset(0, 1)) }
		for _ = 1, 8 do
			running[#running + 1] = world.monster("Wild Dog", POST:offset(0, 3))
		end
		after(AWAY_FOR * 1000, function()
			for _, monster in ipairs(running) do
				if monster:exists() then
					world.effect(monster:position(), "teleport")
					monster:vanish()
				end
			end
			places.clear(POST, ASIDE)
			places.put(GUARD, POST)
		end)
		if mission == 5 then
			guard.advance(player, 12, 6)
			player:gain_experience(50)
		end
		player:message("This should be enough distraction for you to sneak into the fortress! Hurry up!")
	end,
})

quests.use_on(POISON, {
	action_id = 40012, -- the cauldron
	run = function(use)
		local player = use.player
		if guard.at(player, 12) ~= 7 then
			return false
		end
		use.item:remove(1)
		guard.advance(player, 12, 8)
		player:gain_experience(50)
		player:message("You poisoned Kraknaknork's soup. This should weaken him immensely. Time to find his room.")
	end,
})

guard.chest({ unique_id = 40079, kind = 3606, count = 30, value = "OrcFortressChests", flag = 1, mission = 10, from = 1 })
guard.chest({ unique_id = 40080, kind = 7876, count = 2, value = "OrcFortressChests", flag = 2, mission = 10, from = 1 })
guard.chest({ unique_id = 40081, kind = 7876, value = "OrcFortressChests", flag = 4, mission = 10, from = 1 })
