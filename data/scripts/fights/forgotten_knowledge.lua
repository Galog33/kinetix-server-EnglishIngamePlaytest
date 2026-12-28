-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The seven fights of Forgotten Knowledge. The ways to them are in
-- `../quests/forgotten_knowledge.lua`.
-- ASSUMED(15.40): what happens is as players tell on TibiaWiki; the numbers
-- that nobody tells, such as how often each thing comes, are ours.
local bosses, places, passages = include("bosses"), include("quests/places"), include("quests/passages")

local at = world.position
local MINUTE, DAY = 60, 86400
local KNOWLEDGE = "U11_02.ForgottenKnowledge."

-- What the quest keeps of who was there as a boss fell.
local function remembers(quest)
	return function(_, players)
		for _, player in ipairs(players) do
			player:set_quest(KNOWLEDGE .. quest, 1)
		end
	end
end

-- Keeps so many of a monster in the room, some of them back each time.
local function keep(room, seconds, name, amount)
	room:every(seconds, function()
		local free = room.region:places(math.max(0, amount - #room.region:monsters(name)))
		for _, place in ipairs(free) do
			room:bring(name, place)
		end
	end)
end

--------------------------------------------------------- Lloyd, the lonely mage

-- He comes back to life for as long as one of the prisms stands, and each time
-- one of them can be destroyed for a while.
local PRISMS = {
	{ "Cosmic Energy Prism A", at(32801, 32827, 14) }, { "Cosmic Energy Prism B", at(32798, 32827, 14) },
	{ "Cosmic Energy Prism C", at(32803, 32826, 14) }, { "Cosmic Energy Prism D", at(32796, 32826, 14) },
}
local AMONG_PRISMS, BACK_AT, REFOCUSES = at(32799, 32826, 14), at(32799, 32829, 14), 10

world.boss_room({
	boss = "Lloyd", at = at(32799, 32828, 14),
	lever = at(32759, 32867, 14),
	places = world.between(at(32759, 32868, 14), at(32759, 32872, 14)),
	arrives = at(32800, 32831, 14),
	area = { 32785, 32813, 32812, 32838, 14 }, exit = at(32815, 32873, 13),
	level = 250,
	began = function(room, fight)
		local lloyd, prisms, open = fight.boss, {}, nil
		local function comes_back()
			if bosses.lives(lloyd) then
				lloyd:teleport(BACK_AT)
				world.effect(BACK_AT, "teleport")
			end
			open = nil
		end
		for _, row in ipairs(PRISMS) do
			local prism = room:bring(row[1] .. " Invu", row[2])
			prisms[#prisms + 1] = { prism, row[1] }
			prism:when("hurt", function(event)
				if not open or open[1] ~= event.creature then
					event.creature:say("*zap!*")
					world.effect(event.creature:position(), "energy hit")
					return 0
				end
			end)
			prism:when("death", function()
				table.remove(prisms, 1)
				comes_back()
			end)
		end
		lloyd:when("hurt", function() return open and 0 or nil end)
		lloyd:when("dying", function()
			if #prisms == 0 then
				return
			end
			lloyd:set_health(lloyd:max_health())
			lloyd:teleport(AMONG_PRISMS)
			world.effect(AMONG_PRISMS, "teleport")
			lloyd:say("The cosmic energies in the chamber refocus on Lloyd!")
			local chosen = prisms[1]
			open = chosen
			chosen[1]:become(chosen[2])
			room:later(REFOCUSES, function()
				if open == chosen then
					chosen[1]:become(chosen[2] .. " Invu")
					comes_back()
				end
			end)
			return false
		end)
	end,
	fell = remembers("LloydKilled"),
})

---------------------------------------------------------------- Lady Tenebris

local TENTACLES_AT = { at(32910, 31599, 14), at(32912, 31597, 14), at(32914, 31599, 14) }
local MIDDLE, CALLS_EVERY, BURSTS_AFTER, BURST_REACH = at(32912, 31599, 14), 90, 4, 7
local FIEND, FIENDS = "Shadow Fiend", 6

world.boss_room({
	boss = "Lady Tenebris", at = MIDDLE:offset(0, 1),
	lever = at(32902, 31622, 14),
	places = world.between(at(32902, 31623, 14), at(32902, 31627, 14)),
	arrives = at(32911, 31603, 14),
	area = { 32899, 31587, 32923, 31612, 14 }, exit = at(32902, 31629, 14),
	level = 250,
	monsters = { { "Shadow Tentacle", at = TENTACLES_AT } },
	began = function(room, fight)
		local lady = fight.boss
		room:every(10, function()
			if #room.region:monsters("Shadow Tentacle") == 0 and #room.region:monsters(FIEND) < FIENDS then
				local fiend = room:bring(FIEND, room.region:places(1)[1])
				if fiend then
					fiend:say("The shadow fiend revives!")
				end
			end
		end)
		room:every(CALLS_EVERY, function()
			lady:teleport(MIDDLE)
			for _, player in ipairs(room.region:players()) do
				player:teleport(player:free_place(MIDDLE, 2) or MIDDLE)
				world.effect(player:position(), "teleport")
			end
			room:later(BURSTS_AFTER, function()
				if bosses.lives(lady) then
					bosses.strike(bosses.circle(lady:position(), BURST_REACH), "death area", {
						element = "death", from = 1500, to = 2500,
					})
				end
			end)
		end)
	end,
	fell = remembers("LadyTenebrisKilled"),
})

---------------------------------------------------------------- Thorn Knight

local KNIGHTS = { "Mounted Thorn Knight", "The Shielded Thorn Knight", "The Enraged Thorn Knight" }
local UNBOUND = { "Unbound Blightwalker", "Unbound Demon", "Unbound Demon Outcast", "Unbound Defiler" }
local TREES, TREE_GROWS_AFTER, DEATH_HEALS = 8, MINUTE, 10 -- the last is how many times the damage

local function grow(room, place)
	local tree = room:bring("Possessed Tree", place)
	if not tree then
		return
	end
	tree:when("death", function()
		world.effect(place, "small plants")
		room:later(1, function()
			local unbound = room:bring(UNBOUND[math.random(#UNBOUND)], place)
			if unbound then
				unbound:say(("The destruction of the tree unleashes the %s!"):format(unbound:name():lower()))
			end
		end)
		room:later(TREE_GROWS_AFTER, function()
			if not room.fight.won then
				grow(room, place)
			end
		end)
	end)
end

world.boss_room({
	boss = KNIGHTS[3], at = at(32624, 32880, 14),
	lever = at(32657, 32876, 14),
	places = world.between(at(32657, 32877, 14), at(32657, 32881, 14)),
	arrives = at(32624, 32886, 14),
	area = { 32613, 32869, 32636, 32892, 14 }, exit = at(32678, 32888, 14),
	level = 250,
	began = function(room, fight)
		local knight, form = fight.boss, 1
		knight:become(KNIGHTS[form])
		knight:when("dying", function()
			if form == #KNIGHTS then
				return
			end
			form = form + 1
			knight:become(KNIGHTS[form])
			if form == 2 then
				knight:say("The thorn knight unmounts!")
				room:bring("Thorn Steed", knight:position())
			end
			return false
		end)
		-- Death gives him what it would take, which the engine has done once; the
		-- rest comes here. Only what is healed by an element has nobody behind it.
		local heals = false
		knight:when("healed", function(event)
			if not event.by and not heals then
				heals = true
				knight:heal(event.amount * (DEATH_HEALS - 1))
				heals = false
			end
		end)
		for _, place in ipairs(room.region:places(TREES)) do
			grow(room, place)
		end
	end,
	fell = function(_, players)
		for _, player in ipairs(players) do
			player:set_quest(KNOWLEDGE .. "ThornKnightKilled", 1)
			-- The glade has to be helped again before the next time.
			player:set_quest(KNOWLEDGE .. "PlantCounter", 0)
			player:set_quest(KNOWLEDGE .. "BirdCounter", 0)
		end
	end,
})

--------------------------------------------------------- Dragonking Zyrtarch

-- Nothing hurts the king above. Three corrupted souls that fall on one tile
-- open the way to the room below, where he is mortal for a while.
local KING, SOUL = "Dragonking Zyrtarch", "Soul of Dragonking Zyrtarch"
local CATCHERS_AT = { at(33352, 31187, 10), at(33363, 31187, 10), at(33353, 31176, 10), at(33363, 31176, 10) }
local ABOVE, BELOW, WAY_BACK = at(33358, 31183, 10), at(33358, 31183, 11), at(33359, 31176, 11)
local VORTEXES = { 23726, 23727, 23728 } -- green, purple and red
local MORTAL_FOR, VORTEX_STAYS = 30, 2 * MINUTE
local CATCHER_REACH, CATCHER_HEALS = 3, 1500
local FORCEFIELD = 1949

local king_room

local vortexes_at = {}

local function take_vortexes()
	for _, place in ipairs(vortexes_at) do
		for _, kind in ipairs(VORTEXES) do
			places.take(kind, place)
		end
	end
	vortexes_at = {}
end

local function open_vortex(room, place)
	for step, kind in ipairs(VORTEXES) do
		if places.change(kind, VORTEXES[step + 1] or kind, place) then
			return
		end
	end
	if places.put(VORTEXES[1], place) then
		vortexes_at[#vortexes_at + 1] = place
		room:later(VORTEX_STAYS, function()
			for _, kind in ipairs(VORTEXES) do
				places.take(kind, place)
			end
		end)
	end
end

king_room = world.boss_room({
	boss = SOUL, at = at(33357, 31182, 10),
	lever = at(33391, 31177, 10),
	places = world.between(at(33391, 31178, 10), at(33391, 31182, 10)),
	arrives = at(33359, 31186, 10),
	area = { 33348, 31172, 33368, 31190, 10, 12 }, exit = at(33407, 31172, 10),
	level = 250, time = 17 * MINUTE,
	monsters = {
		{ "Soulcatcher", at = CATCHERS_AT },
		{ "Dragon Servant", at = { at(33355, 31180, 10), at(33361, 31180, 10) } },
		{ "Dragon Wrath", at = { at(33355, 31180, 11), at(33361, 31180, 11) } },
	},
	began = function(room, fight)
		fight.boss:become(KING, true)
		room:every(3, function()
			local king = fight.boss
			if king:name() == KING then
				for _, catcher in ipairs(room.region:monsters("Soulcatcher")) do
					if catcher:position().z == king:position().z
						and catcher:position():distance(king:position()) <= CATCHER_REACH then
						king:heal(CATCHER_HEALS)
						world.effect(king:position(), "red magic")
					end
				end
			end
		end)
	end,
	fell = remembers("DragonkingKilled"),
	ended = take_vortexes,
})

on.death({
	monster = "Corrupted Soul",
	run = function(event)
		if king_room.fight and event.position.z == ABOVE.z and king_room.region:contains(event.position) then
			open_vortex(king_room, event.position)
		end
	end,
})

local function rise(room)
	local king = room.fight.boss
	if not bosses.lives(king) then
		return
	end
	king:become(KING, true)
	king:teleport(ABOVE)
	for _, player in ipairs(room.region:players()) do
		if player:position().z == BELOW.z then
			player:teleport(ABOVE)
			world.effect(player:position(), "teleport")
		end
	end
	take_vortexes()
end

on.step_in({
	type = VORTEXES[3],
	run = function(step)
		local creature, fight = step.creature, king_room.fight
		if not fight or not king_room.region:contains(step.position) then
			return
		elseif creature:is_player() then
			creature:teleport(BELOW)
		elseif creature == fight.boss and creature:name() == KING then
			creature:teleport(BELOW)
			creature:become(SOUL, true)
			king_room:later(MORTAL_FOR, function() rise(king_room) end)
		else
			return
		end
		world.effect(BELOW, "teleport")
	end,
})

on.startup(function() places.put(FORCEFIELD, WAY_BACK) end)
passages.open({ position = WAY_BACK, to = ABOVE:offset(0, 3) })

---------------------------------------------------------- the Frozen Horror

-- Nothing hurts it until the egg between the icicles is hot, and then only for
-- a while. Fire warms the egg, and the icicles cool it unless a wall is there.
local SOLID, MELTING, EGG = "Solid Frozen Horror", "Melting Frozen Horror", "Dragon Egg"
local EGG_AT, ICICLES_AT = at(32269, 31084, 14), { at(32266, 31084, 14), at(32272, 31084, 14) }
local EGG_BEGINS_WITH, EGG_COOLS, MELTS_FOR = 500, 150, 20
local MINIONS, MINION_REACH, MINION_HEALS = 4, 3, 500

local function has_way(from, to)
	local step = from.x < to.x and 1 or -1
	for x = from.x + step, to.x - step, step do
		if not world.tile(at(x, from.y, from.z)):is_free() then
			return false
		end
	end
	return true
end

world.boss_room({
	boss = MELTING, at = at(32269, 31091, 14),
	lever = at(32302, 31087, 14),
	places = world.between(at(32302, 31088, 14), at(32302, 31092, 14)),
	arrives = at(32271, 31097, 14),
	area = { 32260, 31082, 32280, 31100, 14 }, exit = at(32319, 31091, 14),
	time = 17 * MINUTE,
	monsters = { { "Icicle", at = ICICLES_AT } },
	began = function(room, fight)
		local horror, egg, melts = fight.boss, room:bring(EGG, EGG_AT), 0
		horror:become(SOLID, true)
		egg:set_health(EGG_BEGINS_WITH)
		egg:when("dying", function()
			egg:set_health(1)
			return false
		end)
		egg:when("healed", function(event)
			if fight.won or egg:health() + event.amount < egg:max_health() then
				return
			end
			egg:say("The egg sends out a fiery eruption!\nWeakening the frozen horror significantly!")
			world.effect(EGG_AT, "fire area")
			melts = melts + 1
			local this = melts
			if horror:name() == SOLID then
				horror:become(MELTING, true)
			end
			after(0, function()
				if egg:exists() then
					egg:set_health(EGG_BEGINS_WITH)
				end
			end)
			room:later(MELTS_FOR, function()
				if melts == this and bosses.lives(horror) then
					horror:become(SOLID, true)
				end
			end)
		end)
		room:every(4, function()
			for _, from in ipairs(ICICLES_AT) do
				if egg:exists() and has_way(from, EGG_AT) then
					world.missile(from, EGG_AT, "ice")
					egg:set_health(math.max(1, egg:health() - EGG_COOLS))
				end
			end
			for _, minion in ipairs(room.region:monsters("Frozen Minion")) do
				if minion:position():distance(horror:position()) <= MINION_REACH then
					horror:heal(MINION_HEALS)
					world.effect(horror:position(), "ice area")
				end
			end
		end)
		keep(room, 15, "Frozen Minion", MINIONS)
	end,
	fell = function(room, players)
		for _, egg in ipairs(room.region:monsters(EGG)) do
			egg:become("Baby Dragon")
		end
		remembers("HorrorKilled")(room, players)
	end,
})

---------------------------------------------------------- The Time Guardian

local GUARDIAN = "The Time Guardian"
local TIMES = { GUARDIAN, "The Freezing Time Guardian", GUARDIAN, "The Blazing Time Guardian" }
-- What comes of hurting it, once for so much damage.
local CALLED_BY = { ["The Freezing Time Guardian"] = "Lost Time", ["The Blazing Time Guardian"] = "Time Waster" }
local CHANGES_EVERY, DAMAGE_FOR_ONE, MOST_CALLED, LOST_TIME = 30, 6000, 8, 23729

world.boss_room({
	boss = GUARDIAN, at = at(32977, 31662, 14),
	lever = at(33010, 31659, 14),
	places = world.between(at(33010, 31660, 14), at(33010, 31664, 14)),
	arrives = at(32977, 31667, 14),
	area = { 32967, 31654, 32989, 31677, 14 }, exit = at(32870, 32724, 14),
	level = 250,
	began = function(room, fight)
		local guardian, turn, taken = fight.boss, 1, 0
		room:every(CHANGES_EVERY, function()
			turn = turn % #TIMES + 1
			guardian:become(TIMES[turn], true)
			world.effect(guardian:position(), "purple energy")
		end)
		guardian:when("hurt", function(event)
			local called = CALLED_BY[guardian:name()]
			taken = called and taken + event.damage or 0
			if taken >= DAMAGE_FOR_ONE and #room.region:monsters(called) < MOST_CALLED then
				taken = 0
				room:bring(called, guardian:position())
			end
		end)
		keep(room, 20, "Time Keeper", 4)
	end,
	fell = remembers("TimeGuardianKilled"),
})

on.use({
	type = LOST_TIME,
	run = function(use)
		local waster = use.target
		if not waster or not waster:is_monster() or waster:name() ~= "Time Waster" or not use.item:remove(1) then
			return false
		end
		world.effect(waster:position(), "poff")
		waster:vanish()
		use.player:message("The time waster hungrily consumes the time and vanishes.")
	end,
})

------------------------------------------------------- The Last Lore Keeper

-- A glyph that draws on a source, and the source on four powers in rooms
-- below. Once it is drawn full, everyone is expelled; each power that falls
-- gives more time. With the source at its end the glyph loses its shield, and
-- when the glyph falls the Lore Keeper himself comes.
local KEEPER, SHIELDED, GLYPH = "The Last Lore Keeper", "A Shielded Astral Glyph", "An Astral Glyph"
local SOURCE, DISTORTED, POWER = "The Astral Source", "The Distorted Astral Source", "Bound Astral Power"
local SOURCE_AT = at(31986, 32847, 14)
local SOURCE_ENDS_AT, SOURCE_WHOLE_AT, SOURCE_BACK_TO = 5, 36, 50 -- percent of its health
local EXPELS_AFTER, POWER_GIVES, MOST_TIME, POWERS_BACK = 180, MINUTE, 300, 150
local SWORDS = 10
local SIDES = {
	-- { the vortex above, the vortex below, where the power is }
	{ at(31978, 32842, 14), at(31977, 32845, 15), at(31975, 32839, 15) },
	{ at(31994, 32842, 14), at(31993, 32845, 15), at(31991, 32839, 15) },
	{ at(31994, 32852, 14), at(31993, 32861, 15), at(31991, 32855, 15) },
	{ at(31978, 32852, 14), at(31977, 32861, 15), at(31975, 32855, 15) },
}

local lore_room

local function shield(room, whole)
	local fight = room.fight
	if fight.keeper_came then
		return
	end
	fight.distorted = false
	fight.source:become(SOURCE, true)
	if not whole then
		fight.source:set_health(math.floor(fight.source:max_health() * SOURCE_BACK_TO / 100))
	end
	fight.boss:become(SHIELDED, true)
	fight.boss:say("Drawing upon the power of the source, the Glyph becomes shielded again!")
end

local function call_powers(room)
	local fight = room.fight
	if fight.keeper_came then
		return
	end
	fight.powers, fight.kept_out = 0, {}
	for side, places_of in ipairs(SIDES) do
		local power = room:bring(POWER, places_of[3])
		if power then
			fight.powers = fight.powers + 1
			fight.alive[side] = true
			power:when("death", function()
				fight.alive[side] = false
				fight.powers = fight.powers - 1
				fight.time = math.min(MOST_TIME, fight.time + POWER_GIVES)
				room.region:message("The destruction of the power source gained you more time until the glyph is "
					.. "powered up!")
				if fight.powers == 0 then
					room:later(POWERS_BACK, function()
						if fight.distorted then
							shield(room)
						end
						call_powers(room)
					end)
				end
			end)
		end
	end
end

local function call_keeper(room)
	local fight = room.fight
	fight.keeper_came = true
	fight.boss:become(KEEPER)
	fight.source:vanish()
	for _, power in ipairs(room.region:monsters(POWER)) do
		power:vanish()
	end
	for _, player in ipairs(room.region:players()) do
		if player:position().z ~= SOURCE_AT.z then
			player:teleport(room.arrives[1])
		end
	end
end

lore_room = world.boss_room({
	boss = KEEPER, at = at(31986, 32841, 14),
	lever = at(32019, 32843, 14),
	places = world.between(at(32018, 32844, 14), at(32020, 32848, 14)),
	arrives = at(31984, 32851, 14),
	area = { 31968, 32821, 32004, 32865, 14, 15 }, exit = at(32035, 32859, 14),
	level = 250, wait = 14 * DAY - 4 * 60 * MINUTE, time = 30 * MINUTE,
	began = function(room, fight)
		local glyph = fight.boss
		fight.time, fight.alive, fight.source = EXPELS_AFTER, {}, room:bring(SOURCE, SOURCE_AT)
		glyph:become(SHIELDED)
		glyph:when("dying", function()
			if not fight.keeper_came then
				call_keeper(room)
				return false
			end
		end)
		local source = fight.source
		source:when("hurt", function(event)
			local ends_at = source:max_health() * SOURCE_ENDS_AT / 100
			if source:health() - event.damage > ends_at then
				return
			elseif not fight.distorted then
				fight.distorted = true
				after(0, function()
					if not fight.keeper_came and source:exists() and glyph:exists() then
						source:say("Your damage distorted the source and prevents the Glyph to draw its power!")
						source:become(DISTORTED, true)
						glyph:become(GLYPH, true)
						glyph:say("Without the power of the source, the Glyph loses its protection!")
					end
				end)
			end
			return math.max(0, source:health() - ends_at) / event.damage
		end)
		room.region:message("The Astral Glyph begins to draw upon bound astral power to expel you from the room!")
		call_powers(room)
		room:every(1, function()
			if fight.keeper_came then
				return
			elseif fight.distorted then
				if source:health() >= source:max_health() * SOURCE_WHOLE_AT / 100 then
					shield(room, true)
				end
				return
			end
			fight.time = fight.time - 1
			if fight.time <= 0 then
				room:empty()
			end
		end)
		room:every(20, function()
			if #room.region:monsters("Animated Sword") < SWORDS then
				for _, place in ipairs(room.region:places(2)) do
					room:bring("Animated Sword", place)
				end
			end
		end)
	end,
	fell = remembers("LastLoreKilled"),
})

for side, places_of in ipairs(SIDES) do
	on.step_in({
		position = places_of[1],
		run = function(step)
			local player, fight = step.creature, lore_room.fight
			if not player:is_player() then
				return
			elseif not fight or fight.keeper_came or fight.kept_out[player:name()] then
				player:teleport(step.from)
			else
				player:teleport(places_of[2]:offset(0, -1))
			end
			world.effect(player:position(), "teleport")
		end,
	})
	on.step_in({
		position = places_of[2],
		run = function(step)
			local player, fight = step.creature, lore_room.fight
			if not player:is_player() then
				return
			elseif fight and not fight.alive[side] then
				-- Who stays behind until the power falls waits for the next ones.
				fight.kept_out[player:name()] = true
			end
			player:teleport(places_of[1]:offset(places_of[1].x < SOURCE_AT.x and 1 or -1, 0))
			world.effect(player:position(), "teleport")
		end,
	})
end
