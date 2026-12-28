-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The three warzones of Bigfoot's Burden. Each ends with something to do that
-- opens the way to its master for a minute: the crystals to charge, the wall to
-- break and Versperoth.
-- ASSUMED(15.40): how long Versperoth rests, that it gives up once nobody is
-- there, and how often the reward has a piece of a statue or a house.
local bigfoots, hunts = include("quests/bigfoots"), include("quests/hunts")
local passages, findings = include("quests/passages"), include("quests/findings")
local at = world.position
local MINUTE, HOUR = 60, 3600

local OUTSIDE = at(33001, 31900, 9)
local MISSION_CRYSTAL = 16242
local RANK, OPEN_FOR = 4, MINUTE

------------------------------------------------------------------ the entrances

local function access(warzone)
	return ("Warzone%dAccess"):format(warzone)
end

local function reward(warzone)
	return ("Warzone%dReward"):format(warzone)
end

-- `WarzoneStatus` is the last one a player may go to, or beyond them all.
for warzone, way in ipairs({
	{ at(33013, 31880, 9), at(32996, 31922, 10) },
	{ at(33019, 31886, 9), at(33011, 31943, 11) },
	{ at(33022, 31902, 9), at(32989, 31909, 12) },
}) do
	local function is_free(player)
		return bigfoots.get(player, access(warzone)) > 0
	end
	passages.open({
		position = way[1],
		to = way[2],
		may = function(player)
			local status = bigfoots.get(player, "WarzoneStatus")
			if bigfoots.rank(player) < RANK then
				return false, "You are not permitted to enter."
			elseif status < 1 then
				return false, "You finally have enough renown among the gnomes, ask Gnomission for a mission to fight on the warzones."
			elseif status < warzone then
				return false, "You have to defeat the master of the warzone before this one first."
			elseif status == warzone and warzone > 1 and bigfoots.get(player, reward(warzone - 1)) == 1 then
				return false, "You have to collect the reward of the warzone before this one first."
			elseif not is_free(player) and player:carries(MISSION_CRYSTAL) < 1 then
				return false, "You need a mission crystal or a job done with Gnomission to enter."
			end
			return true
		end,
		passed = function(player)
			if not is_free(player) then
				player:take(MISSION_CRYSTAL, 1)
			end
		end,
	})
end

-------------------------------------------------------------------- the masters

-- One of the three. It comes `comes_after` seconds after the way was opened.
local function master(warzone, given)
	local comes_after, lair = given.comes_after, given.lair
	given.comes_after, given.lair = nil, nil
	given.exit, given.wait, given.time = OUTSIDE, 20 * HOUR, 30 * MINUTE
	given.door.seconds = OPEN_FOR
	given.began = function(room)
		room:later(comes_after, function()
			room:bring(given.boss, lair)
			world.effect(lair, "teleport")
		end)
	end
	given.ended = function(room, won)
		if not won then
			room.region:message("You were teleported out by the gnomish emergency device.")
		end
	end
	given.fell = function(room)
		room.region:message("You have one minute to loot the boss and leave the room.")
	end
	local room = world.boss_room(given)
	room.region:on_enter(function(who)
		if who:is_player() and room.door_open then
			who:message(("You have half an hour to heroically defeat %s. Otherwise you'll be teleported out by the gnomish emergency device."):format(given.boss))
		end
	end)

	-- Whoever hurt it gets the reward; the next warzone also asks to stay.
	hunts.each({
		monster = given.boss,
		within = room.region,
		run = function(player)
			bigfoots.set(player, { [reward(warzone)] = 1, BossKills = bigfoots.get(player, "BossKills") + 1 })
			if bigfoots.get(player, "WarzoneStatus") == warzone and room.region:contains(player:position()) then
				bigfoots.set(player, { WarzoneStatus = warzone + 1 })
				if warzone == 3 then
					bigfoots.set(player, { DoorGoldenFruits = 1 })
				end
			end
		end,
	})
	return room
end

----------------------------------------------------- the first: the crystals

local deathstrike = master(1, {
	boss = "Deathstrike", lair = at(33102, 31956, 10), comes_after = 80,
	door = { at = at(33104, 31908, 10), shut = 15467 },
	arrives = at(33096, 31955, 10),
	area = { 33084, 31950, 33122, 31982, 10 },
})

local STATUE, AGAIN_AFTER = 3143, 10 * MINUTE
local WAVES, BETWEEN_WAVES = 10, 20
local cave = world.region({ areas = { { 33094, 31900, 33101, 31916, 10 } } })
local charged_at

on.use({
	unique_id = STATUE,
	run = function(use)
		if deathstrike:is_taken() then
			return use.player:message("Please wait until the room of the master is cleared.")
		elseif charged_at and time() < charged_at + AGAIN_AFTER then
			return use.player:message(("Wait %s to start again."):format(world.in_words(charged_at + AGAIN_AFTER - time())))
		end
		charged_at = time()
		use.player:say("The crystals are charging!", use.item:position())
		for wave = 1, WAVES do
			after(wave * BETWEEN_WAVES * 1000, function()
				for number, place in ipairs(cave:places(math.random(5, 6))) do
					world.monster(number % 2 == 1 and "Humongous Fungus" or "Hideous Fungus", place)
					world.effect(place, "teleport")
				end
				if wave == WAVES then
					deathstrike:open()
				end
			end)
		end
	end,
})

------------------------------------------------------------ the second: the wall

local gnomevil = master(2, {
	boss = "Gnomevil", lair = at(33116, 31956, 11), comes_after = MINUTE,
	door = { at = at(33100, 31978, 11) },
	arrives = at(33106, 31955, 11),
	area = { 33103, 31942, 33131, 31970, 11 },
})

-- It repairs itself, one step at a time; that is written in the items.
local WHOLE, CRACKED, BROKEN = 16169, 16170, 16171
local WALL = world.between(at(33098, 31976, 11), at(33098, 31979, 11))
local BEFORE_THE_WALL = 33097
local behind = world.region({ areas = { { 33098, 31975, 33101, 31980, 11 } } })

local function piece(place)
	local tile = world.tile(place)
	return tile:item(WHOLE) or tile:item(CRACKED) or tile:item(BROKEN)
end

local function rebuild()
	for _, player in ipairs(behind:players()) do
		local place = player:position()
		player:teleport(at(BEFORE_THE_WALL - 1, math.min(math.max(place.y, 31976), 31979), place.z))
	end
	behind:remove_monsters()
	for _, place in ipairs(WALL) do
		world.create(WHOLE, 1, place)
		world.effect(place, "poff")
	end
end

on.death({
	monster = "Parasite",
	run = function(event)
		local place, weeper = event.position, event.creature:master()
		if place.x ~= BEFORE_THE_WALL or place.y < 31976 or place.y > 31979 or place.z ~= 11 or not weeper or weeper:is_player() then
			return
		end
		local first = piece(WALL[1])
		if not first then
			return
		elseif gnomevil:is_taken() then
			return event.creature:say("The wall holds as long as someone fights behind it.")
		end
		local falls = first:type() == BROKEN
		for _, wall in ipairs(WALL) do
			local crystal = piece(wall)
			if crystal and falls then
				crystal:remove()
			elseif crystal then
				crystal:become(crystal:type() + 1)
			end
			world.effect(wall, "explosion")
		end
		if falls then
			gnomevil:open()
			after(OPEN_FOR * 1000, rebuild)
		end
	end,
})

------------------------------------------------------------ the third: Versperoth

local MOUND, HOLE = at(33075, 31878, 12), 16172
local RESTLESS_HOLE = 16173 -- it wakes Versperoth up

local abyssador = master(3, {
	boss = "Abyssador", lair = at(33088, 31910, 12), comes_after = 80,
	door = { at = MOUND, shut = HOLE },
	arrives = at(33083, 31904, 12),
	area = { 33078, 31898, 33102, 31922, 12 },
})

local VERSPEROTH, MINION = "Versperoth", "Minion of Versperoth"
local UP_FOR, DOWN_FOR, MINIONS, MINIONS_LAST = 20, 10, 10, 20
local RESTS_FOR = 30 * MINUTE
local TIMES_ALONE = 3 -- it gives up after coming up so many times to nobody
local cavern = world.region({ areas = { { 33070, 31874, 33081, 31883, 12 } } })
local hall = world.region({ areas = { { 33064, 31868, 33086, 31890, 12 } } })
local health, alone

local function turn_hole(from, to)
	local hole = world.tile(MOUND):item(from)
	if hole then
		hole:become(to)
	else
		world.create(to, 1, MOUND)
	end
end

local come_up

local function go_down(versperoth)
	if not versperoth:exists() or versperoth:health() <= 0 then
		return
	end
	health = versperoth:health()
	versperoth:vanish()
	alone = #hall:players() == 0 and alone + 1 or 0
	if alone >= TIMES_ALONE then
		return world.create(RESTLESS_HOLE, 1, MOUND)
	end
	world.create(HOLE, 1, MOUND)
	world.effect(MOUND, "poff")
	for _, place in ipairs(cavern:places(MINIONS)) do
		local minion = world.monster(MINION, place)
		world.effect(place, "teleport")
		after(MINIONS_LAST * 1000, function()
			if minion and minion:exists() then
				world.effect(minion:position(), "poff")
				minion:vanish()
			end
		end)
	end
	after(DOWN_FOR * 1000, come_up)
end

local function falls()
	world.create(HOLE, 1, MOUND)
	abyssador:open()
	after(RESTS_FOR * 1000, function() turn_hole(HOLE, RESTLESS_HOLE) end)
end

function come_up()
	local hole = world.tile(MOUND):item(HOLE)
	if hole then
		hole:remove()
	end
	local versperoth = world.monster(VERSPEROTH, MOUND)
	if not versperoth then
		return world.create(RESTLESS_HOLE, 1, MOUND)
	end
	world.effect(MOUND, "groundshaker")
	if health then
		versperoth:set_health(health)
	end
	versperoth:when("death", falls)
	after(UP_FOR * 1000, function() go_down(versperoth) end)
end

on.step_in({
	type = RESTLESS_HOLE,
	run = function(step)
		local player = step.creature
		if not player:is_player() or step.position ~= MOUND then
			return
		end
		player:teleport(at(33072, 31877, 12))
		if abyssador:is_taken() then
			return player:message("Please wait until the room of the master is cleared.")
		end
		step.item:remove()
		health, alone = nil, 0
		come_up()
	end,
})

on.step_in({
	type = HOLE,
	run = function(step)
		if step.creature:is_player() and step.position == MOUND and not abyssador.door_open then
			step.creature:message("Versperoth has been defeated not long ago.")
		end
	end,
})

-------------------------------------------------------------------- the rewards

local HOUSE = 15276 -- a miniature house
-- One of the five things gives its place to a piece one time in so many, or to
-- the house.
local GIVES_A_PIECE, GIVES_A_HOUSE = 10, 25

for warzone, chest in ipairs({
	{
		unique_id = 3148, boss = "Deathstrike", feats = { "Final Strike", "Death on Strike" },
		gives = { { 16129, 2 }, { 3043, 3 }, { 16121, 7 }, { 16108, 1 }, { 16102, 1 } },
		pieces = { 16233, 16234, 16235 },
	},
	{
		unique_id = 3149, boss = "Gnomevil", feats = { "Gnomebane's Bane", "Fall of the Fallen" },
		gives = { { 16129, 2 }, { 3043, 4 }, { 16119, 10 }, { 16113, 1 }, { 16102, 1 } },
		pieces = { 16237, 16238, 16239 },
	},
	{
		unique_id = 3150, boss = "Abyssador", feats = { "Death from Below", "Diplomatic Immunity" },
		gives = { { 16129, 2 }, { 3043, 5 }, { 16120, 12 }, { 16114, 1 }, { 16102, 1 } },
		pieces = { 16229, 16230, 16231 },
	},
}) do
	on.use({
		unique_id = chest.unique_id,
		run = function(use)
			local player = use.player
			if bigfoots.get(player, reward(warzone)) ~= 1 then
				return player:message(("%s defends his belongings and will not let you open his chest."):format(chest.boss))
			end
			local gives = { unpack(chest.gives) }
			-- The tokens and the coins, which come first, always stay.
			if math.random(GIVES_A_HOUSE) == 1 then
				gives[math.random(3, #gives)] = { HOUSE, 1 }
			elseif math.random(GIVES_A_PIECE) == 1 then
				gives[math.random(3, #gives)] = { chest.pieces[math.random(#chest.pieces)], 1 }
			end
			local given, reason = player:give(gives)
			if not given then
				return player:refuse(reason)
			end
			bigfoots.set(player, { [reward(warzone)] = 0 })
			player:achieve(chest.feats[1])
			player:count_toward(chest.feats[2], 50)
			player:message(("You have collected the belongings of %s."):format(chest.boss))
		end,
	})
end

findings.add({
	unique_id = 3147,
	quest = bigfoots.QUEST .. "WarzoneStatus", from = 4, to = 5,
	gives = { { 3020, 1 } },
	found = "You have found some golden fruits.",
	empty = "The chest is empty.",
})
