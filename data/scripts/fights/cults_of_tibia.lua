-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The seven bosses of Cults of Tibia.
-- ASSUMED(15.40): the hour to win, the five minutes to leave, and the marks,
-- times and numbers of every fight, as players tell them or as Canary has them.
local bosses = include("bosses")
local hunts = include("quests/hunts")
local places = include("quests/places")
local at = world.position
local MINUTE = 60

-- The seven rooms share the lever, the times and the size of the team.
local function cult_room(given)
	given.time, given.time_after = 60 * MINUTE, 5 * MINUTE
	return world.boss_room(given)
end

-- How far each one takes the quest.
for name, step in pairs({
	["Ravenous Hunger"] = { "Barkless", 6 },
	["The Souldespoiler"] = { "Misguided", 4 },
	["Essence of Malice"] = { "Humans", 2 },
	["The Unarmored Voidborn"] = { "Orcs", 2 },
	["The False God"] = { "Minotaurs", 4 },
	["The Sandking"] = { "Life", 8 },
	["The Source of Corruption"] = { "FinalBoss", 2 },
}) do
	local quest = "U11_40.CultsOfTibia." .. step[1] .. ".Mission"
	hunts.each({
		monster = name,
		run = function(player)
			if player:quest(quest) < step[2] then
				player:set_quest(quest, step[2])
			end
		end,
	})
end

local function anyone(room, name)
	for _, monster in ipairs(room.region:monsters(name)) do
		if monster:health() > 0 then
			return monster
		end
	end
end

---------------------------------------------------------- the barkless: Leiden

-- Leiden comes weak. Blows heal it, and what heals it hurts it.
local function turn_around(leiden)
	leiden:when("hurt", function(event)
		if event.by then
			event.creature:recover(event.damage)
		end
		return 0
	end)
	leiden:when("healed", function(event)
		if event.by and event.by:is_player() then
			event.creature:hurt(event.amount)
			return 0
		end
	end)
end

-- As a spirit evaporates it hurts Leiden, or heals what comes after.
local FUMES, FUMES_DO = 3, { 3000, 6000 }

local function evaporate(room, spirit)
	local place = spirit:position()
	spirit:say("The liquor spirit evaporates!")
	spirit:vanish()
	for across = -FUMES, FUMES do
		for down = -FUMES, FUMES do
			if math.abs(across) + math.abs(down) < 2 * FUMES - 1 then
				world.effect(place:offset(across, down), "purple smoke")
			end
		end
	end
	local amount = math.random(FUMES_DO[1], FUMES_DO[2])
	local leiden, hunger = anyone(room, "Leiden"), anyone(room, "Ravenous Hunger")
	if leiden and leiden:position():distance(place) <= FUMES then
		leiden:hurt(amount)
	elseif hunger and hunger:position():distance(place) <= FUMES then
		hunger:recover(amount)
	end
end

-- Each time it is hurt a bit the cask spills a spirit, and is full again.
local function fill_cask(room, cask)
	cask:when("hurt", bosses.marks({ 85 }, function()
		cask:say("SPLASH!")
		cask:recover(cask:max_health())
		local spirit = room:bring("Liquor Spirit", at(33160, 31945, 15))
		if spirit then
			spirit:when("hurt", bosses.marks({ 60 }, function() evaporate(room, spirit) end))
		end
		fill_cask(room, cask)
	end))
end

cult_room({
	boss = "Ravenous Hunger",
	action_id = 5501,
	places = world.between(at(33138, 31953, 15), at(33138, 31957, 15)),
	arrives = at(33161, 31959, 15),
	area = { 33151, 31942, 33176, 31966, 15 }, exit = at(33121, 31951, 15),
	began = function(room)
		local cask = room:bring("Wine Cask", at(33162, 31945, 15))
		if cask then
			fill_cask(room, cask)
		end
		local leiden = room:bring("Leiden", at(33162, 31950, 15))
		if leiden then
			leiden:set_health(math.floor(leiden:health() / 2))
			turn_around(leiden)
			leiden:when("death", function(event) room:bring("Ravenous Hunger", event.creature:position()) end)
		end
	end,
})

------------------------------------------------- the minotaurs: The False God

local IDOL = 25300

-- Statues that come to life one by one, and spheres of wrath as it is hurt.
local function wake_idols(room, fight)
	local idols = {}
	for _, row in ipairs({ 31910, 31921 }) do
		for column = 33158, 33168, 2 do
			table.insert(idols, at(column, row, 15))
		end
	end
	for turn, place in ipairs(idols) do
		places.put(IDOL, place)
		room:later(turn * 15, function()
			places.take(IDOL, place)
			room:bring("Minotaur Idol", place)
		end)
	end
	fight.boss:when("hurt", bosses.marks({ 80, 60, 40, 20 }, function()
		room:bring("Sphere Of Wrath", at(math.random(33158, 33169), math.random(31912, 31919), 15))
	end))
end

cult_room({
	boss = "The False God", at = at(33159, 31914, 15),
	action_id = 5502,
	places = world.between(at(33162, 31893, 15), at(33162, 31897, 15)),
	arrives = at(33169, 31915, 15),
	area = { 33152, 31908, 33175, 31923, 15 }, exit = at(33181, 31894, 15),
	began = wake_idols,
})

------------------------------------------------ the humans: Essence of Malice

-- Each of the five is safe while its pillar stands. Once all of them fell, what
-- they serve comes.
local SERVANTS = {
	{ "Eshtaba The Conjurer", at(33094, 31919, 15), "Pillar of Summoning", at(33093, 31919, 15) },
	{ "Malkhar Deathbringer", at(33098, 31916, 15), "Pillar of Death", at(33098, 31915, 15) },
	{ "Eliz The Unyielding", at(33102, 31919, 15), "Pillar of Protection", at(33103, 31919, 15) },
	{ "Mezlon The Defiler", at(33101, 31924, 15), "Pillar of Healing", at(33101, 31925, 15) },
	{ "Dorokoll The Mystic", at(33095, 31924, 15), "Pillar of Draining", at(33095, 31925, 15) },
}

cult_room({
	boss = "Essence of Malice",
	action_id = 5500,
	places = world.between(at(33095, 31943, 15), at(33095, 31947, 15)),
	arrives = at(33098, 31921, 15),
	area = { 33084, 31907, 33114, 31933, 15 }, exit = at(33091, 31963, 15),
	began = function(room)
		local left = #SERVANTS
		for _, row in ipairs(SERVANTS) do
			local name, place, pillar_name, pillar_at = unpack(row)
			local servant, pillar = room:bring(name .. " Stop", place), room:bring(pillar_name, pillar_at)
			if servant and pillar then
				pillar:when("death", function()
					-- Its place is free only once it is gone.
					room:later(0, function()
						room:bring("Destroyed Pillar", pillar_at)
						servant:become(name)
					end)
				end)
				servant:when("death", function()
					left = left - 1
					if left == 0 then
						room:bring("Essence of Malice", at(33098, 31920, 15))
					end
				end)
			end
		end
	end,
})

--------------------------------------------- the misguided: The Souldespoiler

local GEYSER, ERUPTING = 25509, 25510
local GEYSERS = {
	at(33132, 31917, 15), at(33135, 31919, 15), at(33135, 31923, 15), at(33128, 31922, 15),
	at(33128, 31918, 15), at(33124, 31920, 15), at(33124, 31925, 15), at(33131, 31927, 15),
	at(33135, 31926, 15), at(33128, 31929, 15), at(33133, 31930, 15), at(33127, 31933, 15),
}

-- Every nine seconds one of the geysers erupts, for as long.
local function erupt(room)
	room:later(9, function()
		local place = GEYSERS[math.random(#GEYSERS)]
		if places.find(GEYSER, place) and not places.find(ERUPTING, place) then
			room:later(5, function()
				places.put(ERUPTING, place)
				local anyone = room.region:players()[1]
				if anyone then
					anyone:say("SPLASH!", place)
				end
				-- Even if the fight ends before.
				after(9000, function() places.take(ERUPTING, place) end)
			end)
		end
		erupt(room)
	end)
end

-- The hermit can be hurt only while it is washed clean, on a geyser and a
-- little longer. Vermin comes each time it changes.
local CLEAN, DIRTY = "The Sinister Hermit", "The Sinister Hermit Dirty"
local CLEAN_FOR = 4

local function wash(room, hermit, clean_for)
	room:later(1, function()
		if not hermit:exists() or hermit:health() == 0 then
			return
		end
		local soaked = places.find(ERUPTING, hermit:position()) ~= nil
		local left = soaked and CLEAN_FOR or math.max(0, clean_for - 1)
		if (left > 0) ~= (clean_for > 0) then
			hermit:become(left > 0 and CLEAN or DIRTY, true)
			for _ = 1, 2 do
				room:bring("Vermin Swarm", hermit:position())
			end
		end
		wash(room, hermit, left)
	end)
end

cult_room({
	boss = "The Souldespoiler",
	action_id = 5503,
	places = world.between(at(33127, 31892, 15), at(33127, 31896, 15)),
	arrives = at(33130, 31919, 15),
	area = { 33119, 31913, 33142, 31936, 15 }, exit = at(33109, 31887, 15),
	began = function(room)
		erupt(room)
		local hermit = room:bring(DIRTY, at(33131, 31925, 15))
		if hermit then
			hermit:when("death", function(event) room:bring("The Souldespoiler", event.creature:position()) end)
			wash(room, hermit, 0)
		end
	end,
})

--------------------------------------------- the orcs: The Armored Voidborn

-- Beams between four crystals close the boss in until the machine is gone.
local CRYSTAL, BROKEN_CRYSTAL, BEAM_ACROSS, BEAM_DOWN = 7805, 7809, 6116, 6117
local CORNERS = { at(33133, 31856, 15), at(33140, 31856, 15), at(33140, 31863, 15), at(33133, 31863, 15) }

-- With `places.put` or `places.take`.
local function beams(run)
	for _, row in ipairs({ 31856, 31863 }) do
		for _, place in ipairs(world.between(at(33134, row, 15), at(33139, row, 15))) do
			run(BEAM_ACROSS, place)
		end
	end
	for _, column in ipairs({ 33133, 33140 }) do
		for _, place in ipairs(world.between(at(column, 31857, 15), at(column, 31862, 15))) do
			run(BEAM_DOWN, place)
		end
	end
end

local function close_in()
	for _, corner in ipairs(CORNERS) do
		places.take(BROKEN_CRYSTAL, corner)
		places.put(CRYSTAL, corner)
	end
	beams(places.put)
end

-- A crystal that is struck bursts with water, the only thing that gets through
-- the armor, and calls voidshards.
local BURST_REACH, BURST_EVERY, BURST_DOES = 4, 2, { 6000, 7500 }

local function burst(room, crystal)
	local place = crystal:position()
	world.effect(place, "water splash")
	local boss = anyone(room, "The Armored Voidborn")
	if not boss or boss:position():distance(place) > BURST_REACH then
		return
	end
	world.effect(boss:position(), "water splash")
	if #room.region:monsters("Voidshard") == 0 then
		for _ = 1, 2 do
			room:bring("Voidshard", boss:position())
		end
	end
	boss:hurt(math.random(BURST_DOES[1], BURST_DOES[2]))
end

local function wake_crystals(room)
	beams(places.take)
	for _, corner in ipairs(CORNERS) do
		places.take(CRYSTAL, corner)
		local crystal = room:bring("Containment Crystal", corner)
		if crystal then
			local ready = true
			crystal:when("hurt", function()
				if ready then
					ready = false
					room:later(BURST_EVERY, function() ready = true end)
					after(0, function()
						if crystal:exists() and room.fight then
							burst(room, crystal)
						end
					end)
				end
			end)
			crystal:when("death", function() places.put(BROKEN_CRYSTAL, corner) end)
		end
	end
end

cult_room({
	boss = "The Armored Voidborn", at = at(33135, 31859, 15),
	ends_with = "The Unarmored Voidborn",
	action_id = 5504,
	places = world.between(at(33164, 31859, 15), at(33164, 31863, 15)),
	arrives = at(33137, 31867, 15),
	area = { 33123, 31846, 33149, 31871, 15 }, exit = at(33179, 31840, 15),
	monsters = {
		{ "Security Golem", at = { at(33131, 31855, 15), at(33142, 31855, 15), at(33141, 31863, 15), at(33132, 31863, 15) } },
	},
	began = function(room, fight)
		close_in()
		local machine = room:bring("Containment Machine", at(33133, 31864, 15))
		if machine then
			machine:when("death", function() wake_crystals(room) end)
		end
		fight.boss:when("death", function(event)
			room:bring("The Unarmored Voidborn", event.creature:position())
		end)
	end,
})

------------------------------------------------------- the life: The Sandking

-- It hides in the sand at the first marks, and comes back once enough of its
-- brood fell. At the last one there are three of it, which share one life.
-- Once they fall, the real one comes, weak.
local KING_AT, KING = at(33099, 31859, 15), "The Sandking"
local HIDES_AT, SPLITS_AT = { 84, 67 }, 50
local BROODS_TO_KILL, BROOD_EVERY, ENRAGED_EVERY, MOST_ENRAGED = 9, 5, 15, 4
local BROOD_CORPSE, CORPSE_HEALS = 6023, 7500
local VORTICES = { at(33095, 31854, 15), at(33102, 31854, 15), at(33095, 31864, 15), at(33102, 31864, 15) }
local THREE = { at(33097, 31857, 15), at(33099, 31856, 15), at(33102, 31857, 15) }
local sandking

local function in_the_sand()
	return at(math.random(33092, 33105), math.random(31853, 31865), 15)
end

-- While `goes_on()`, more of the brood comes.
local function enrage(room, goes_on)
	room:later(ENRAGED_EVERY, function()
		if goes_on() then
			if #room.region:monsters("Enraged Sand Brood") < MOST_ENRAGED then
				room:bring("Enraged Sand Brood", in_the_sand())
			end
			enrage(room, goes_on)
		end
	end)
end

local function split(room, king)
	king:vanish()
	local three = {}
	for _, place in ipairs(THREE) do
		local one = room:bring("The Sandking Fake", place)
		if one then
			one:set_health(math.floor(one:max_health() * SPLITS_AT / 100))
			three[#three + 1] = one
		end
	end
	bosses.share_life(three)
	-- Those that share a life tell as each one falls; the first is enough.
	local fallen = false
	for _, one in ipairs(three) do
		one:when("dying", function()
			if not fallen then
				fallen = true
				room:later(1, function()
					local last = room:bring(KING, KING_AT)
					if last then
						last:set_health(math.floor(last:max_health() / 2))
						last:set_speed(math.floor(last:speed() * 0.7))
					end
				end)
			end
		end)
	end
	enrage(room, function() return not fallen end)
end

local come_back

local function hide(room, king, hidden)
	local health = king:health()
	king:say("THE SANDKING VANISHES INTO THE SAND AND HIS BROOD EMERGES!")
	king:vanish()
	for _, place in ipairs(VORTICES) do
		local vortex = room:bring("Sand Vortex", place)
		if vortex then
			bosses.reflect(vortex)
		end
	end
	local killed = 0
	local function send_brood()
		if killed >= BROODS_TO_KILL then
			return
		end
		local brood = room:bring("Sand Brood", in_the_sand())
		if brood then
			brood:when("death", function()
				killed = killed + 1
				if killed == BROODS_TO_KILL then
					room:later(1, function() come_back(room, health, hidden) end)
				end
			end)
		end
		room:later(BROOD_EVERY, send_brood)
	end
	send_brood()
end

function come_back(room, health, hidden)
	for _, vortex in ipairs(room.region:monsters("Sand Vortex")) do
		vortex:vanish()
	end
	local king = room:bring("The Sandking Fake", KING_AT)
	if not king then
		return
	end
	if health then
		king:set_health(health)
		king:say("THE BROOD RETREATS AND THE SANDKING REEMERGES TO PROTECT HIS OFFSPRING!")
	end
	local mark = HIDES_AT[hidden + 1]
	king:when("hurt", bosses.marks({ mark or SPLITS_AT }, function()
		if mark then
			hide(room, king, hidden + 1)
		else
			split(room, king)
		end
	end))
end

sandking = cult_room({
	boss = KING, ends_with = KING,
	action_id = 5505,
	places = world.between(at(33507, 32228, 10), at(33507, 32232, 10)),
	arrives = at(33099, 31864, 15),
	area = { 33087, 31848, 33109, 31871, 15 }, exit = at(33459, 32269, 10),
	began = function(room) come_back(room, nil, 0) end,
})

-- It eats what is left of its brood.
on.step_in({
	type = BROOD_CORPSE,
	run = function(step)
		local king = step.creature
		if king:is_monster() and king:name() == KING and sandking.region:contains(step.position) then
			step.item:remove()
			king:recover(CORPSE_HEALS)
			world.effect(step.position, "green magic")
		end
	end,
})

---------------------------------------------- the end: The Source Of Corruption

-- The two rooms above that the souls of the dark come to.
local SHRINES = {
	{ room = world.region({ areas = { { 33023, 31904, 33037, 31915, 14 } } }), west = 33028, east = 33036 },
	{ room = world.region({ areas = { { 33039, 31902, 33052, 31916, 14 } } }), west = 33042, east = 33051 },
}
local MOST_SOULS = 4

-- Every half a minute a dark soul comes to each shrine with someone in it. As
-- the fifth one would come, those before go down as soul reapers.
local function bring_dark_souls(room)
	room:later(30, function()
		for _, shrine in ipairs(SHRINES) do
			if #shrine.room:players() > 0 then
				local souls = shrine.room:monsters("Dark Soul")
				for _, soul in ipairs(#souls >= MOST_SOULS and souls or {}) do
					soul:vanish()
					room:bring("Soul Reaper", at(math.random(33034, 33048), math.random(31916, 31927), 15))
				end
				room:bring("Dark Soul", at(math.random(shrine.west, shrine.east), math.random(31908, 31914), 14))
			end
		end
		bring_dark_souls(room)
	end)
end

local function bring_stolen_souls(room)
	room:later(30, function()
		local name = math.random(2) == 1 and "Stolen Soul" or "Soul Reaper"
		room:bring(name, at(math.random(33034, 33048), math.random(31916, 31927), 15))
		bring_stolen_souls(room)
	end)
end

-- What dark souls leave behind weighs on the corruptor, who can be hurt for a
-- while then: used on it, or thrown at its feet.
local GUILT, GUILTY_FOR = 25774, 30
local corruption

local function weigh_down(room)
	room.guilty = GUILTY_FOR
	local corruptor = anyone(room, "The Remorseless Corruptor")
	if corruptor then
		corruptor:become("The Corruptor of Souls", true)
	end
	room.region:message("You have raised the guilt of the corruptor.")
end

on.use({
	type = GUILT, far = true,
	run = function(use)
		local target = use.target
		if not corruption.fight or not target or target:is_item() or not target:is_monster()
			or target:name() ~= "The Remorseless Corruptor" and target:name() ~= "The Corruptor of Souls" then
			return false
		elseif use.item:remove(1) then
			weigh_down(corruption)
		end
	end,
})

local function watch_corruptor(room)
	room:later(1, function()
		local corruptor = anyone(room, "The Corruptor of Souls")
		room.guilty = room.guilty - 1
		if corruptor and room.guilty <= 0 then
			corruptor = corruptor:become("The Remorseless Corruptor", true) and corruptor
		end
		corruptor = corruptor or anyone(room, "The Remorseless Corruptor")
		if corruptor then
			if places.take(GUILT, corruptor:position()) then
				weigh_down(room)
			end
			watch_corruptor(room)
		end
	end)
end

corruption = cult_room({
	boss = "The Source Of Corruption", ends_with = "The Source Of Corruption",
	action_id = 5506,
	places = {
		at(33074, 31884, 15), at(33073, 31885, 15), at(33074, 31885, 15), at(33075, 31885, 15), at(33073, 31886, 15),
		at(33074, 31886, 15), at(33075, 31886, 15), at(33073, 31887, 15), at(33074, 31887, 15), at(33075, 31887, 15),
	},
	arrives = at(33039, 31925, 15),
	area = { 33023, 31904, 33052, 31932, 14, 15 }, exit = at(33072, 31867, 15),
	monsters = {
		{ "Stolen Soul", at = at(33039, 31920, 15) },
		{ "Soul Reaper", at = at(33039, 31919, 15) },
	},
	began = function(room)
		bring_dark_souls(room)
		bring_stolen_souls(room)
		-- Whoever hurts this one hurts itself, and three times as much.
		local zarcorix = room:bring("Zarcorix Of Yalahar", at(33039, 31921, 15))
		if zarcorix then
			bosses.reflect(zarcorix, 3)
		end
		local corruptor = room:bring("The Remorseless Corruptor", at(33039, 31922, 15))
		if corruptor then
			room.guilty = 0
			corruptor:when("death", function()
				if zarcorix and zarcorix:exists() then
					zarcorix:vanish()
				end
				room:bring("The Source Of Corruption", at(33039, 31922, 15))
			end)
			watch_corruptor(room)
		end
	end,
})
