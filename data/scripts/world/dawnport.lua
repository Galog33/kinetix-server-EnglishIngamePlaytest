-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Dawnport: the pedestals where a vocation is tried out, the rooms with the
-- gear of the chosen one, and what those who are new are told on their way.
-- ASSUMED(15.40): the official servers no longer have this island. This is how
-- it was, as players tell on TibiaWiki.
local dawnport = include("dawnport")
local at = world.position

local LEAVES_AT = 20 -- from this level on nobody tries out another vocation
local HEALTH_POTION, MANA_POTION, MISSILE, SHOWER, MEAT = 7876, 268, 21352, 21351, 3577
local TWO_HANDS, SLOTS = { 5, 6 }, { backpack = 3 }
local ARROW, SQUARE = 56, 57 -- the effects that point somewhere

local function point_at(place)
	world.effect(place, ARROW)
	world.effect(place, SQUARE)
end

local function go(player, to)
	player:teleport(to)
	world.effect(player:position(), "teleport")
end

------------------------------------------------------------------ the pedestals

local MIDDLE = at(32063, 31889, 5)
local CLOTHES = { 3355, 3562, 3559, 3552 } -- leather helmet, coat, leather legs and boots

-- gear    what goes into the hands
-- gifts   only for the first time
-- given   the number that keeps whether they were
-- next    the pedestal that is pointed at for who tries out the first one
local trials = {
	{
		at = at(32063, 31900, 5), vocation = 1, name = "sorcerer", given = 52269, lesson = 5,
		next = at(32063, 31881, 5),
		spells = "As a sorcerer, you can use the following spells: Magic Patch, Buzz, Scorch.",
		looks = { male = 130, female = 138 }, colours = { 95, 109, 112, 128 },
		gear = { 21348, 21400 },
		gifts = { { HEALTH_POTION, 2 }, { MANA_POTION, 10 }, { MISSILE, 2 }, { SHOWER, 2 }, { MEAT, 1 } },
	},
	{
		at = at(32063, 31881, 5), vocation = 2, name = "druid", given = 52270, lesson = 6,
		next = at(32074, 31889, 5),
		spells = "As a druid, you can use these spells: Mud Attack, Chill Out, Magic Patch.",
		looks = { male = 130, female = 138 }, colours = { 95, 123, 9, 118 },
		gear = { 21350, 21400 },
		gifts = { { HEALTH_POTION, 2 }, { MANA_POTION, 10 }, { MISSILE, 2 }, { SHOWER, 2 }, { MEAT, 1 } },
	},
	{
		at = at(32055, 31889, 5), vocation = 3, name = "paladin", given = 52271, lesson = 4,
		next = at(32063, 31900, 5),
		spells = "As a paladin, you can use the following spells: Magic Patch, Arrow Call.",
		looks = { male = 129, female = 137 }, colours = { 95, 117, 98, 78 },
		gear = { 3350, 35562 }, arrows = { 21470, 100 },
		gifts = { { HEALTH_POTION, 7 }, { MANA_POTION, 5 }, { MISSILE, 1 }, { SHOWER, 1 }, { MEAT, 1 } },
	},
	{
		at = at(32074, 31889, 5), vocation = 4, name = "knight", given = 52272, lesson = 3,
		next = at(32055, 31889, 5),
		spells = "As a knight, you can use the following spells: Bruise Bane.",
		looks = { male = 131, female = 139 }, colours = { 95, 38, 94, 115 },
		gear = { 3267, 3412 },
		gifts = { { HEALTH_POTION, 10 }, { MANA_POTION, 2 }, { MEAT, 1 } },
	},
	{
		at = at(32060, 31894, 5), vocation = 9, name = "monk", given = 52285, lesson = 11,
		spells = "As a monk, you can use the following spells: Magic Patch, Swift Jab, Tiger Clash.",
		looks = { male = 1824, female = 1825 }, colours = { 95, 38, 94, 115 },
		gear = { 50166 },
		gifts = { { HEALTH_POTION, 7 }, { MANA_POTION, 5 }, { MISSILE, 2 }, { SHOWER, 2 }, { MEAT, 1 } },
	},
}

-- What is in the hands goes into the backpack, for the gear to be held.
local function free_hands(player)
	local backpack = player:worn(SLOTS.backpack)
	for _, slot in ipairs(TWO_HANDS) do
		local held = player:worn(slot)
		if held and backpack then
			held:move_into(backpack)
		end
	end
end

local function equip(player, trial)
	dawnport.put_down(player)
	free_hands(player)
	for _, kind in ipairs(trial.gear) do
		player:hand(kind)
	end
	if trial.arrows then
		local quiver = player:find(trial.gear[2])
		if quiver then
			quiver:put_inside(trial.arrows[1], trial.arrows[2])
		end
	end
end

local function try_out(player, trial)
	local is_new, is_first = player:vocation() == 0, player:storage(trial.given) ~= 1
	if is_new then
		player:message("As this is the first time you try out a vocation, the Guild has kitted you out. " .. trial.spells)
		if trial.next then
			point_at(trial.next)
		end
		for _, kind in ipairs(CLOTHES) do
			player:hand(kind)
		end
	elseif is_first then
		player:message(("As this is your first time as a %s, you received a few extra items. %s"):format(trial.name, trial.spells))
	else
		player:message(("You have received the weapons of a %s. %s"):format(trial.name, trial.spells))
	end
	player:retrain(trial.vocation)
	dawnport.limit_magic(player)
	equip(player, trial)
	if is_first then
		player:set_storage(trial.given, 1)
		player:show_lesson(trial.lesson)
		for _, gift in ipairs(trial.gifts) do
			player:hand(gift[1], gift[2])
		end
	end
	player:set_look(player:is_male() and trial.looks.male or trial.looks.female, trial.colours)
	world.effect(player:position(), "blocked hit")
end

for _, trial in ipairs(trials) do
	on.step_in({
		position = trial.at,
		run = function(step)
			local player = step.creature
			-- Whoever comes back from behind it only walks by.
			local comes_from_middle = MIDDLE:distance(step.from) <= MIDDLE:distance(trial.at)
			if player:is_player() and comes_from_middle and player:vocation() ~= trial.vocation
				and player:level() < LEAVES_AT and not dawnport.has_chosen(player) then
				try_out(player, trial)
			end
		end,
	})
end

---------------------------------------------------------------------- the rooms

-- Once Oressa made someone what they are, one door leads to their chest, and
-- the way back is closed.
local REWARD = "U10_55.Dawnport.VocationReward"
local rooms = {
	{ vocation = 1, name = "sorcerer", door = at(32055, 31885, 6), x = 32054 },
	{ vocation = 2, name = "druid", door = at(32073, 31885, 6), x = 32073 },
	{ vocation = 3, name = "paladin", door = at(32059, 31885, 6), x = 32059 },
	{ vocation = 4, name = "knight", door = at(32069, 31885, 6), x = 32068 },
}

for _, room in ipairs(rooms) do
	local inside, beyond = at(room.x, 31883, 6), at(room.x, 31879, 6)

	on.use({
		position = room.door,
		run = function(use)
			local player = use.player
			if player:storage(dawnport.CHOSEN) ~= room.vocation then
				return player:message("The door seems to be sealed against unwanted intruders.")
			end
			dawnport.leave_behind(player)
			go(player, inside)
			player:message(("Open the chest and take your gear, young %s!"):format(room.name))
		end,
	})

	on.step_in({
		position = world.between(at(room.x - 1, 31884, 6), at(room.x + 1, 31884, 6)),
		run = function(step)
			local player = step.creature
			if player:is_player() and dawnport.has_chosen(player) then
				player:message("You have chosen your vocation. You cannot go back.")
				go(player, inside)
			end
		end,
	})

	on.step_in({
		position = at(room.x, 31880, 6),
		run = function(step)
			local player = step.creature
			if not player:is_player() then
				return
			elseif player:vocation() ~= room.vocation then
				go(player, beyond)
				player:message("You have not the right vocation to enter this room.")
			elseif player:quest(REWARD) == 1 then
				go(player, beyond)
				player:message("You should leave for the Mainland now. Go left to reach the ship.")
			else
				player:message(("You should check the chest for your %s equipment."):format(room.name))
			end
		end,
	})
end

-- The stairs up from the temple of Oressa.
on.step_in({
	position = world.between(at(32063, 31889, 6), at(32066, 31889, 6)),
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		elseif dawnport.has_chosen(player) then
			go(player, at(32063, 31891, 6))
			player:message("You cannot go upstairs. You have chosen a vocation and must now leave for the Mainlands.")
		elseif player:level() >= LEAVES_AT then
			go(player, step.from)
		end
	end,
})

--------------------------------------------------------------- the first steps

local BEGUN, MAINLAND = "U10_55.Dawnport.Questline", "U10_55.Dawnport.GoMain"

local function tell(places, run)
	on.step_in({
		position = places,
		run = function(step)
			if step.creature:is_player() then
				run(step.creature)
			end
		end,
	})
end

tell(at(32069, 31901, 6), function(player)
	if player:last_login() == 0 then
		player:message("Use these stairs to enter the Adventurer's Outpost on Dawnport.")
		player:show_lesson(1)
		point_at(at(32075, 31900, 6))
	end
end)

tell(at(32075, 31898, 5), function(player)
	if player:quest(BEGUN) < 1 then
		player:message("Welcome to Dawnport! Walk around and explore on your own, or talk to Inigo if you need directions.")
		player:show_lesson(2)
		player:set_quest(BEGUN, 1)
		player:set_quest(MAINLAND, 1)
		player:set_town(dawnport.TOWN)
	end
end)

tell({
	at(32075, 31896, 5), at(32074, 31896, 5), at(32073, 31896, 5), at(32072, 31896, 5), at(32072, 31895, 5),
}, function(player)
	if player:storage(dawnport.WALKED) ~= 0 then
		player:message("To walk on STAIRS, use your arrow keys on your keyboard. You can also use them to walk in general.")
		world.effect(player:position(), "teleport")
		player:set_storage(dawnport.WALKED, 0)
	end
end)

tell({
	at(32063, 31906, 6), at(32064, 31906, 6), at(32065, 31906, 6),
	at(32049, 31890, 6), at(32049, 31891, 6), at(32049, 31892, 6),
	at(32079, 31890, 6), at(32079, 31891, 6), at(32079, 31892, 6),
	at(32063, 31875, 6), at(32064, 31875, 6), at(32065, 31875, 6),
}, function(player)
	if player:storage(dawnport.TOLD_TO_ATTACK) < 1 then
		player:message(
			"To ATTACK, click on a target in the battle list next to the game window. "
				.. "A red frame shows which enemy you're attacking."
		)
		world.effect(player:position(), "teleport")
		player:set_storage(dawnport.TOLD_TO_ATTACK, 1)
	end
end)

-- What led there does not lead back.
tell(at(32069, 31900, 6), function(player)
	player:teleport(at(32070, 31900, 6))
end)

tell(at(32075, 31900, 5), function(player)
	player:teleport(at(32075, 31899, 5))
	player:message("<krrk> <krrrrrk> You move away hurriedly.")
end)

-- The four gates of the outpost.
tell({
	at(32064, 31880, 5), at(32065, 31880, 5), at(32066, 31880, 5),
	at(32075, 31890, 5), at(32075, 31891, 5), at(32075, 31892, 5),
	at(32064, 31901, 5), at(32065, 31901, 5), at(32066, 31901, 5),
	at(32054, 31890, 5), at(32054, 31891, 5), at(32054, 31892, 5),
}, function(player)
	if player:is_ill("poison") then
		player:cure("poison")
		world.effect(player:position(), "red magic")
		player:message("You are cured.")
	end
end)

-------------------------------------------------------------------- growing up

local CHOOSES_AT, HAS_TO_LEAVE_IN = 8, 5 * 60 -- a level; seconds
local called = {} -- to the temple soon, by the number of the character

on.login(function(player) dawnport.limit_magic(player) end)

on.advance(function(event)
	local player = event.player
	if player:town() ~= dawnport.TOWN then
		return
	elseif event.skill == "magic" then
		if dawnport.limit_magic(player) then
			player:message("You cannot train your magic level any further. If you want to improve it further, you must go to the mainland.")
		end
	elseif event.skill ~= "level" then
		return
	elseif event.to >= LEAVES_AT then
		player:message("You have reached the limit level and have to choose your vocation and leave Dawnport.")
		local character = player:character()
		if not called[character] then
			called[character] = true
			after(HAS_TO_LEAVE_IN * 1000, function()
				called[character] = nil
				if player:exists() and player:town() == dawnport.TOWN and not dawnport.has_chosen(player) then
					go(player, world.town(dawnport.TOWN).temple)
				end
			end)
		end
	elseif event.from < CHOOSES_AT and event.to >= CHOOSES_AT then
		player:message("Congratulations! You may now choose your vocation and leave Dawnport. Talk to Oressa in the temple.")
	end
end)

-- Lightning over the pedestals.
local THUNDER = {
	at(32054, 31889, 5), at(32056, 31889, 5), at(32063, 31880, 5), at(32063, 31882, 5),
	at(32073, 31889, 5), at(32075, 31889, 5), at(32063, 31899, 5), at(32063, 31901, 5),
}

on.every(5, function()
	for _, place in ipairs(THUNDER) do
		world.effect(place, "thunder")
	end
end)

---------------------------------------------------------------- the drawbridge

local places = include("quests/places")
local LEVER, PULLED, WATER, BRIDGE = 9125, 21290, 4598, 5769
local SPANS = world.between(at(32105, 31903, 7), at(32106, 31904, 7))
local HEARD_AT, STAYS = at(32107, 31904, 7), 8 -- seconds

on.use({
	position = { at(32107, 31901, 7), at(32104, 31906, 7) },
	run = function(use)
		if use.item:type() ~= LEVER then
			return false
		end
		local rises = places.find(BRIDGE, SPANS[1]) ~= nil
		for _, span in ipairs(SPANS) do
			if rises then
				places.clear(span, HEARD_AT)
				places.change(BRIDGE, WATER, span)
			else
				places.change(WATER, BRIDGE, span)
			end
		end
		use.player:say(rises and "<crrk>" or "<squeaak>", HEARD_AT)
		places.turn_for(use.item, PULLED, STAYS)
	end,
})
