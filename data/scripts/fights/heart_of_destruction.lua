-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Heart of Destruction: the three trials and the five bosses before the World
-- Devourer. The ways between them are in `scripts/quests`, in the file with
-- the same name.
-- ASSUMED(15.40): the marks, the times and the numbers of every fight, as
-- players tell them or as Canary has them.
local bosses = include("bosses")
local passages = include("quests/passages")
local places = include("quests/places")
local at = world.position
local QUEST = "U10_94.HeartOfDestruction."
local MINUTE = 60

------------------------------------------------------------------ the trials

-- A room without a boss, in front of one of them.
local function trial(given)
	given.time = 15 * MINUTE
	return world.boss_room(given)
end

-- Everyone in there may go on to the boss, and hears of it.
local function passes(room, name, text)
	for _, player in ipairs(room.region:players()) do
		player:set_quest(QUEST .. name, 1)
	end
	room.region:message(text)
end

local ENOUGH = "You have reached enough charges to pass further into the destruction!"

------------------------------------------------------- the chargers: Anomaly

local ABOVE = world.region({ areas = { { 32142, 31341, 32174, 31375, 14 } } })
local BELOW = world.region({ areas = { { 32142, 31341, 32174, 31375, 15 } } })
local CHARGERS = {
	at(32151, 31356, 14), at(32154, 31353, 14), at(32153, 31361, 14), at(32158, 31362, 14), at(32161, 31360, 14),
	at(32156, 31357, 14), at(32159, 31354, 14), at(32163, 31356, 14), at(32162, 31352, 14), at(32158, 31350, 14),
}
local OVERCHARGES = {
	at(32152, 31355, 15), at(32154, 31360, 15), at(32160, 31360, 15), at(32162, 31356, 15), at(32158, 31352, 15),
}
local SHIFTS_EVERY, BELOW_FOR, COMES_BACK_IN = 25, 10, 6

local function bring_charger(room, place)
	local charger = room:bring("Charger", place)
	if charger then
		charger:when("death", function()
			room:later(COMES_BACK_IN, function() bring_charger(room, CHARGERS[math.random(#CHARGERS)]) end)
		end)
	end
end

local function change_floor(player, floors)
	player:teleport(player:position():offset(0, 0, floors))
	world.effect(player:position(), "teleport")
end

-- The team is two groups, the first, third and fifth ones and the others. In
-- turns, one of them goes to the overcharges for a while.
local function shift_polarity(room, group)
	room:later(SHIFTS_EVERY, function()
		local goes, others = {}, {}
		for _, player in ipairs(ABOVE:players()) do
			table.insert(room.group_of[player:name()] == group and goes or others, player)
		end
		for _, player in ipairs(#goes > 0 and goes or others) do
			change_floor(player, 1)
		end
		room.region:message(
			"A shift in polarity switches creatures with corresponding polarity into another phase of existence."
		)
		room:later(BELOW_FOR, function()
			for _, player in ipairs(BELOW:players()) do
				change_floor(player, -1)
			end
			shift_polarity(room, 1 - group)
		end)
	end)
end

trial({
	name = "the chargers",
	action_id = 14320,
	places = world.between(at(32091, 31327, 12), at(32095, 31327, 12)),
	arrives = at(32135, 31363, 14),
	areas = { { 32133, 31341, 32174, 31375, 14 }, { 32140, 31340, 32174, 31375, 15 } }, exit = at(32092, 31330, 12),
	began = function(room, _, team)
		room.group_of = {}
		for index, player in ipairs(team) do
			room.group_of[player:name()] = index % 2
		end
		for _, place in ipairs(CHARGERS) do
			bring_charger(room, place)
		end
		local left = #OVERCHARGES
		for _, place in ipairs(OVERCHARGES) do
			local overcharge = room:bring("Overcharge", place)
			if overcharge then
				overcharge:when("death", function()
					left = left - 1
					if left == 0 then
						passes(room, "Chargers", ENOUGH)
					end
				end)
			end
		end
		shift_polarity(room, 1)
	end,
})

------------------------------------------------------ the cracklers: Rupture

local FLOOR, SWIRL = 22893, 23471
local SWIRLS_FOR = 10
local SWIRLS = {
	{ at(32197, 31322, 14), at(32202, 31328, 14), at(32208, 31324, 14), at(32210, 31334, 14) },
	{ at(32202, 31325, 14), at(32201, 31334, 14), at(32215, 31332, 14), at(32208, 31320, 14) },
	{ at(32199, 31329, 14), at(32207, 31335, 14), at(32208, 31327, 14), at(32213, 31322, 14) },
	{ at(32203, 31319, 14), at(32205, 31325, 14), at(32212, 31330, 14), at(32219, 31328, 14) },
}
local cracklers

-- They can be hurt while there is a player on each of the four vortices.
local function polarize(room)
	local held = 0
	for _, place in ipairs(SWIRLS[room.swirls]) do
		for _, creature in ipairs(world.tile(place):creatures()) do
			if creature:is_player() then
				held = held + 1
				break
			end
		end
	end
	if held == #SWIRLS[room.swirls] then
		bosses.swap(room.region, { ["Crackler"] = "Depolarized Crackler" })
	else
		bosses.swap(room.region, { ["Depolarized Crackler"] = "Crackler" })
	end
end

local function close_swirls(room)
	for _, place in ipairs(SWIRLS[room.swirls]) do
		places.change(SWIRL, FLOOR, place)
	end
end

local function move_swirls(room)
	if room.swirls then
		close_swirls(room)
	end
	room.swirls = (room.swirls or 0) % #SWIRLS + 1
	for _, place in ipairs(SWIRLS[room.swirls]) do
		places.change(FLOOR, SWIRL, place)
	end
	polarize(room)
	room:later(SWIRLS_FOR, function() move_swirls(room) end)
end

for _, when in ipairs({ on.step_in, on.step_out }) do
	when({
		type = SWIRL,
		run = function(step)
			if not cracklers.fight or not step.creature:is_player() then
				return
			end
			if when == on.step_in then
				step.creature:message("Your presence begins to polarize the area!")
				world.effect(step.position, "purple energy")
			end
			-- Whoever steps out is still there now.
			after(0, function()
				if cracklers.fight then
					polarize(cracklers)
				end
			end)
		end,
	})
end

cracklers = trial({
	name = "the cracklers",
	action_id = 14326,
	places = world.between(at(32079, 31313, 13), at(32079, 31317, 13)),
	arrives = at(32219, 31325, 14),
	area = { 32192, 31311, 32225, 31343, 14 }, exit = at(32078, 31320, 13),
	least = 4,
	began = function(room)
		local all = {
			at(32200, 31322, 14), at(32202, 31327, 14), at(32199, 31330, 14), at(32201, 31334, 14), at(32207, 31335, 14),
			at(32211, 31334, 14), at(32215, 31332, 14), at(32208, 31327, 14), at(32207, 31323, 14), at(32213, 31323, 14),
		}
		local left = #all
		for _, place in ipairs(all) do
			local crackler = room:bring("Crackler", place)
			if crackler then
				crackler:when("death", function()
					left = left - 1
					if left == 0 then
						passes(room, "Cracklers", ENOUGH)
					end
				end)
			end
		end
		move_swirls(room)
	end,
	ended = function(room)
		close_swirls(room)
		room.swirls = nil
	end,
})

------------------------------------------------ the unstable sparks: Realityquake

local SPARK_PLACES = {
	at(32132, 31306, 14), at(32133, 31309, 14), at(32132, 31312, 14), at(32136, 31302, 14), at(32136, 31307, 14),
	at(32137, 31311, 14), at(32138, 31314, 14), at(32139, 31304, 14), at(32141, 31307, 14), at(32141, 31310, 14),
	at(32141, 31315, 14), at(32145, 31317, 14), at(32144, 31313, 14), at(32145, 31309, 14), at(32145, 31302, 14),
	at(32149, 31304, 14), at(32152, 31302, 14), at(32154, 31305, 14), at(32148, 31315, 14), at(32150, 31312, 14),
	at(32153, 31315, 14), at(32157, 31313, 14), at(32154, 31310, 14), at(32157, 31308, 14), at(32157, 31302, 14),
}
local SPARKS_NEEDED, SPARKS_AT_ONCE, SPARKS_LAST = 10, 15, 8

local function erupt(room)
	local free = { unpack(SPARK_PLACES) }
	for _ = 1, SPARKS_AT_ONCE do
		local spark = room:bring("Unstable Spark", table.remove(free, math.random(#free)))
		if spark then
			spark:when("death", function()
				room.sparks = room.sparks + 1
				if room.sparks < SPARKS_NEEDED then
					room.region:message("The death of the spark charges the room!")
				elseif room.sparks == SPARKS_NEEDED then
					passes(room, "Sparks", "The room is fully charged up! You are permeated with its power and can"
						.. " venture deeper into the heart of destruction now!")
				end
			end)
		end
	end
	room:later(SPARKS_LAST, function()
		for _, spark in ipairs(room.region:monsters("Unstable Spark")) do
			world.effect(spark:position(), "poff")
			spark:vanish()
		end
		if room.sparks < SPARKS_NEEDED then
			room:later(1, function() erupt(room) end)
		end
	end)
end

trial({
	name = "the unstable sparks",
	action_id = 14328,
	places = world.between(at(32227, 31343, 11), at(32227, 31347, 11)),
	arrives = at(32151, 31301, 14),
	area = { 32126, 31296, 32162, 31322, 14 }, exit = at(32225, 31347, 11),
	began = function(room)
		room.sparks = 0
		room.region:message("The room slowly begins to crackle. An eruption seems imminent!")
		room:later(10, function() erupt(room) end)
	end,
})

------------------------------------------------------------------- the bosses

local CLOSED, OPEN = 23483, 23482 -- the vortex that leads out, red or green
local HUB = at(32216, 31380, 14)
local CHARGES = QUEST .. "Charges"

-- The four sparks that come with each boss, and again as it changes.
local function bring_sparks(room)
	for _, place in ipairs(room.sparks_at) do
		room:bring("Spark of Destruction", place)
	end
end

-- The rooms of the five are alike: sparks at four places, and a vortex to the
-- hub that opens as the boss falls; before, it only leads out. Each victory gives a charge, and it takes
-- five of them to get to the World Devourer.
local function minion_room(given)
	local vortex, sparks_at, began = given.vortex, given.sparks_at, given.began
	given.vortex, given.sparks_at = nil, nil
	given.began = function(room, ...)
		places.change(OPEN, CLOSED, vortex)
		bring_sparks(room)
		began(room, ...)
	end
	given.fell = function(room, players)
		places.change(CLOSED, OPEN, vortex)
		for _, player in ipairs(players) do
			player:set_quest(QUEST .. room:name(), 1)
			player:set_quest(CHARGES, player:quest(CHARGES) + 1)
			player:message(("Charges of destruction within you: %d."):format(player:quest(CHARGES)))
		end
	end
	local room = world.boss_room(given)
	room.sparks_at = sparks_at
	passages.open({
		position = vortex,
		to = function() return places.find(OPEN, vortex) and HUB or room.exit end,
	})
	return room
end

------------------------------------------------------------------- Anomaly

local RED_VORTEX, VORTEX_HURTS = 22894, 6000

-- At each mark it charges up. Nothing but red vortices hurts it then, and as
-- it has no health left it is what it was.
minion_room({
	boss = "Anomaly", at = at(32271, 31249, 14),
	lever = at(32245, 31244, 14),
	places = world.between(at(32245, 31245, 14), at(32245, 31249, 14)),
	arrives = at(32271, 31257, 14),
	area = { 32258, 31237, 32284, 31262, 14 }, exit = at(32104, 31329, 12),
	vortex = at(32261, 31250, 14),
	sparks_at = { at(32267, 31253, 14), at(32274, 31255, 14), at(32274, 31249, 14), at(32267, 31249, 14) },
	began = function(room, fight)
		fight.boss:when("hurt", bosses.marks({ 75, 50, 25, 5 }, function(boss)
			local back = bosses.turn(boss, "Charged Anomaly")
			bring_sparks(room)
			boss:when("dying", function()
				boss:when("dying", nil)
				after(0, back)
				return false
			end)
		end))
	end,
})

on.step_in({
	type = RED_VORTEX,
	run = function(step)
		if step.creature:is_player() then
			step.creature:wound({ element = "energy", from = 100, effect = "energy hit" })
		elseif step.creature:name() == "Charged Anomaly" then
			world.effect(step.position, "purple energy")
			step.creature:hurt(VORTEX_HURTS)
		end
	end,
})

------------------------------------------------------------------- Rupture

local RESONANCE_HEALS = 5000

-- At each mark a resonance comes. Until it is gone, what players do to Rupture
-- heals it.
minion_room({
	boss = "Rupture", at = at(32332, 31250, 14),
	lever = at(32309, 31247, 14),
	places = world.between(at(32309, 31248, 14), at(32309, 31252, 14)),
	arrives = at(32335, 31257, 14),
	area = { 32324, 31239, 32347, 31263, 14 }, exit = at(32088, 31321, 13),
	vortex = at(32326, 31250, 14),
	sparks_at = { at(32331, 31254, 14), at(32338, 31254, 14), at(32330, 31250, 14), at(32338, 31250, 14) },
	began = function(room, fight)
		local resonance
		local marks = bosses.marks({ 80, 60, 40, 25, 10 }, function()
			resonance = room:bring("Damage Resonance", at(32332, 31250, 14))
			bring_sparks(room)
		end)
		fight.boss:when("hurt", function(event)
			if not (resonance and resonance:exists() and resonance:health() > 0) then
				return marks(event)
			elseif event.by and event.by:is_player() then
				event.creature:recover(RESONANCE_HEALS)
				world.effect(event.creature:position(), "green magic")
			end
			return 0
		end)
	end,
})

-------------------------------------------- Foreshock, Aftershock, Realityquake

local MIDDLE = at(32208, 31248, 14)
local SHOCK_MARKS = { 80, 60, 40, 20, 10 }

-- Two of them share one body: at each mark one gives way to the other, which
-- has the health it had left before. Once both fell, Realityquake comes.
local function shock(room, name, other_name, left)
	local health, marks = { [name] = left[1], [other_name] = left[2] }, {}
	local function turn(monster, from, into)
		health[from] = monster:health()
		monster:become(into)
		monster:teleport(MIDDLE)
		if health[into] then
			monster:set_health(health[into])
		end
		bring_sparks(room)
	end
	marks[name] = bosses.marks(SHOCK_MARKS, function(monster) turn(monster, name, other_name) end)
	marks[other_name] = bosses.marks(SHOCK_MARKS, function(monster) turn(monster, other_name, name) end)
	local monster = room:bring(name, MIDDLE)
	if not monster then
		return
	end
	if left[1] then
		monster:set_health(left[1])
	end
	monster:when("hurt", function(event) return marks[event.creature:name()](event) end)
	return monster, health
end

-- Aftershock as it comes once Foreshock fell: nothing changes it any more.
local function last_shock(room, name, health, falls)
	local monster = room:bring(name, MIDDLE)
	if monster then
		if health then
			monster:set_health(health)
		end
		monster:when("death", falls)
		bring_sparks(room)
	end
end

minion_room({
	boss = "Realityquake", ends_with = "Realityquake",
	lever = at(32182, 31243, 14),
	places = world.between(at(32182, 31244, 14), at(32182, 31248, 14)),
	arrives = at(32208, 31256, 14),
	area = { 32197, 31236, 32220, 31260, 14 }, exit = at(32230, 31358, 11),
	vortex = at(32199, 31248, 14),
	sparks_at = { at(32203, 31246, 14), at(32205, 31251, 14), at(32210, 31251, 14), at(32212, 31246, 14) },
	began = function(room)
		local monster, health = shock(room, "Foreshock", "Aftershock", {})
		if not monster then
			return
		end
		monster:when("death", function(event)
			local other = event.creature:name() == "Foreshock" and "Aftershock" or "Foreshock"
			last_shock(room, other, health[other], function()
				room:bring("Realityquake", MIDDLE)
				bring_sparks(room)
			end)
		end)
	end,
})

------------------------------------------------------------------- Eradicator

local STRONG_FOR, WEAK_FOR = 74, 9

-- From time to time it can be hurt more for a few seconds.
minion_room({
	boss = "Eradicator", at = at(32309, 31283, 14),
	lever = at(32334, 31283, 14),
	places = world.between(at(32334, 31284, 14), at(32334, 31288, 14)),
	arrives = at(32309, 31290, 14),
	area = { 32297, 31272, 32321, 31296, 14 }, exit = at(32218, 31375, 14),
	vortex = at(32318, 31284, 14),
	sparks_at = { at(32304, 31282, 14), at(32305, 31287, 14), at(32312, 31287, 14), at(32314, 31282, 14) },
	began = function(room, fight)
		local function change(kind, seconds, other, other_seconds)
			room:later(seconds, function()
				if fight.boss:exists() and fight.boss:health() > 0 then
					fight.boss:become(other, true)
					if other == "Eradicator2" then
						bring_sparks(room)
					end
					change(other, other_seconds, kind, seconds)
				end
			end)
		end
		change("Eradicator", STRONG_FOR, "Eradicator2", WEAK_FOR)
	end,
})

------------------------------------------------------------------- Outburst

local OUTBURST_AT = at(32234, 31284, 14)
local CHARGES_FOR, REACH = 12, 6
local BLAST = { element = "energy", from = 1500, to = 2000 }
local bring_outburst

local function blow_up(room, charging)
	local place = charging:position()
	-- Nobody in the room is out of its reach.
	for _, player in ipairs(room.region:players()) do
		if player:position():distance(place) > REACH then
			player:teleport(place:offset(0, -1))
		end
		player:wound(BLAST)
	end
	for across = -REACH, REACH do
		for down = -REACH, REACH do
			local tile = across * across + down * down <= REACH * REACH + 1 and world.tile(place:offset(across, down))
			if tile then
				world.effect(tile.position, "purple energy")
			end
		end
	end
	charging:vanish()
	bring_outburst(room, room.health)
end

function bring_outburst(room, health)
	local boss = room:bring("Outburst", OUTBURST_AT)
	if boss then
		boss:set_health(health or boss:max_health())
		boss:when("hurt", room.marks)
	end
end

-- At each mark it leaves something behind that blows up unless it is killed in
-- time. Either way it comes back.
minion_room({
	boss = "Outburst", ends_with = "Outburst",
	lever = at(32207, 31283, 14),
	places = world.between(at(32207, 31284, 14), at(32207, 31288, 14)),
	arrives = at(32234, 31292, 14),
	area = { 32223, 31273, 32246, 31297, 14 }, exit = at(32208, 31372, 14),
	vortex = at(32225, 31285, 14),
	sparks_at = { at(32229, 31282, 14), at(32230, 31287, 14), at(32237, 31287, 14), at(32238, 31282, 14) },
	began = function(room)
		room.marks = bosses.marks({ 80, 60, 40, 20 }, function(boss)
			room.health = boss:health()
			boss:vanish()
			bring_sparks(room)
			local charging = room:bring("Charging Outburst", OUTBURST_AT)
			if charging then
				charging:when("death", function() bring_outburst(room, room.health) end)
				room:later(CHARGES_FOR, function()
					if charging:exists() and charging:health() > 0 then
						blow_up(room, charging)
					end
				end)
			end
		end)
		bring_outburst(room)
	end,
})
