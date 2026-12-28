-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The fights of The Secret Library. The ways to them are in
-- `../quests/secret_library.lua`.
-- ASSUMED(15.40): what happens is as players tell on TibiaWiki; the numbers
-- that nobody tells, such as how often each thing comes, are ours.
local bosses, places = include("bosses"), include("quests/places")

local at = world.position
local MINUTE, HOUR = 60, 60 * 60
local LIBRARY = "U11_80.TheSecretLibrary."

local function name_of(player)
	return player:name()
end

--------------------------------------------------------------------- Lokathmor

-- He draws everyone to him and closes them in with force fields, where nothing
-- hurts him. What a Dark Knowledge leaves, laid on the desk, sets him free.
local STANCE_AT, STUCK = at(32751, 32689, 10), "Lokathmor Stuck"
local DESK, PARCHMENT, KNOWLEDGE_AT = at(32743, 32689, 10), 28488, at(32751, 32682, 10)
local FIELDS_AWAY, FREE_FOR, KNOWLEDGE_BACK, PULSES_EVERY = 3, 20, 60, 2
local FIRST_PULSE, PULSE_GROWS = 700, 1.3

local lokathmor_room

local function call_knowledge(room)
	local knowledge = room:bring("Dark Knowledge", KNOWLEDGE_AT)
	if knowledge then
		knowledge:when("death", function(event)
			world.create(PARCHMENT, 1, event.creature:position())
		end)
	end
end

local function close_in(room)
	local fight, boss = room.fight, room.fight.boss
	if not bosses.lives(boss) then
		return
	end
	fight.stuck, fight.charged, fight.pulse = true, false, FIRST_PULSE
	boss:teleport(STANCE_AT)
	boss:become(STUCK, true)
	for _, player in ipairs(room.region:players()) do
		player:teleport(player:free_place(STANCE_AT, FIELDS_AWAY - 1) or STANCE_AT)
		world.effect(player:position(), "teleport")
	end
	for _, place in ipairs(bosses.ring(STANCE_AT, FIELDS_AWAY)) do
		if world.tile(place):is_free() then
			room:bring("Force Field", place)
		end
	end
	fight.waits = 0
	call_knowledge(room)
end

lokathmor_room = world.boss_room({
	boss = "Lokathmor", at = STANCE_AT,
	lever = at(32720, 32749, 10),
	places = world.between(at(32721, 32749, 10), at(32725, 32749, 10)),
	arrives = at(32751, 32685, 10),
	area = { 32742, 32681, 32758, 32696, 10 }, exit = at(32466, 32654, 12),
	level = 250, time = 17 * MINUTE,
	monsters = {
		{ "Knowledge Raider", at = {
			at(32747, 32684, 10), at(32755, 32684, 10), at(32755, 32694, 10), at(32747, 32694, 10),
		} },
	},
	began = function(room, fight)
		local begun = false
		fight.boss:when("hurt", function()
			if fight.stuck then
				return 0
			elseif not begun then
				begun = true
				room:later(3, function() close_in(room) end)
			end
		end)
		room:every(PULSES_EVERY, function()
			if not fight.stuck then
				return
			end
			-- It reaches one step beyond the fields, and grows each time.
			bosses.strike(bosses.square(STANCE_AT, FIELDS_AWAY + 1), "death area", {
				element = "death", from = fight.pulse, to = math.floor(fight.pulse * 1.2),
			})
			fight.pulse = math.floor(fight.pulse * PULSE_GROWS)
			-- The parchment may have been lost.
			fight.waits = #room.region:monsters("Dark Knowledge") == 0 and fight.waits + PULSES_EVERY or 0
			if fight.waits >= KNOWLEDGE_BACK and not fight.charged then
				fight.waits = 0
				call_knowledge(room)
			end
		end)
	end,
})

on.use({
	type = PARCHMENT,
	run = function(use)
		local fight = lokathmor_room.fight
		if use.at ~= DESK then
			return false
		elseif not fight or not fight.stuck or fight.charged or not use.item:remove(1) then
			use.player:refuse("Nothing happens.")
			return
		end
		fight.charged = true
		use.player:say("THE DARK KNOWLEDGE FILLS THE BOOK WITH RAW POWER. READY TO BE UNLEASHED!")
	end,
})

on.use({
	position = DESK,
	run = function(use)
		local fight = lokathmor_room.fight
		if not fight or not fight.charged then
			return false
		end
		fight.stuck, fight.charged = false, false
		for _, field in ipairs(lokathmor_room.region:monsters("Force Field")) do
			world.effect(field:position(), "poff")
			field:vanish()
		end
		if bosses.lives(fight.boss) then
			fight.boss:become("Lokathmor", true)
			fight.boss:say("THE DISCHARGE OF THE BOOK BREAKS LOKATHMORS STANCE!")
			lokathmor_room:later(FREE_FOR, function() close_in(lokathmor_room) end)
		end
		world.effect(use.at or DESK, "energy area")
	end,
})

---------------------------------------------------------------------- Mazzinor

-- Now and then he charges up, and the whole room bursts but for who has the
-- form of a Knowledge Elemental, from the vortex that a Wild Knowledge leaves.
local MAZZINOR, SUPERCHARGED = "Mazzinor", "Supercharged Mazzinor"
local VORTEX, CHARGES_EVERY, BURSTS_AFTER, FORM_LASTS = 28673, 35, 8, 8
local WILD, WILD_AMOUNT, WILD_EVERY = "Wild Knowledge", 6, 12
local MIDDLE = at(32724, 32720, 10)
local BURSTS_AT = { { 0, 0 }, { 5, 0 }, { -5, 0 }, { 0, 5 }, { 0, -5 }, { 4, 4 }, { -4, 4 }, { 4, -4 }, { -4, -4 } }
local BURST_REACH = 5

local mazzinor_room
local left_vortexes = {}

mazzinor_room = world.boss_room({
	boss = MAZZINOR, at = at(32725, 32719, 10),
	lever = at(32720, 32773, 10),
	places = world.between(at(32721, 32773, 10), at(32725, 32773, 10)),
	arrives = at(32726, 32726, 10),
	area = { 32716, 32713, 32732, 32728, 10 }, exit = at(32616, 32531, 13),
	level = 250, time = 17 * MINUTE,
	monsters = {
		{ WILD, at = {
			at(32719, 32718, 10), at(32723, 32719, 10), at(32728, 32718, 10), at(32724, 32724, 10),
		} },
	},
	began = function(room, fight)
		local boss = fight.boss
		fight.formed = {}
		boss:when("hurt", function() return fight.charging and 0 or nil end)
		room:every(CHARGES_EVERY, function()
			fight.charging = true
			boss:become(SUPERCHARGED, true)
			world.effect(boss:position(), "energy area")
			room:later(BURSTS_AFTER, function()
				for _, way in ipairs(BURSTS_AT) do
					for _, place in ipairs(bosses.circle(MIDDLE:offset(way[1], way[2]), BURST_REACH)) do
						local tile = world.tile(place)
						for _, creature in ipairs(tile and tile:creatures() or {}) do
							if creature:is_player() and (fight.formed[name_of(creature)] or 0) <= time() then
								creature:wound({ element = "energy", from = 2000, to = 2600 })
							end
						end
					end
				end
				for _, place in ipairs(room.region:places(60)) do
					world.effect(place, "energy hit")
				end
				if bosses.lives(boss) then
					boss:become(MAZZINOR, true)
				end
				fight.charging = false
			end)
		end)
		room:every(WILD_EVERY, function()
			for _, place in ipairs(room.region:places(math.max(0, WILD_AMOUNT - #room.region:monsters(WILD)))) do
				room:bring(WILD, place)
			end
		end)
	end,
	ended = function()
		for _, place in ipairs(left_vortexes) do
			places.take(VORTEX, place)
		end
		left_vortexes = {}
	end,
})

on.death({
	monster = WILD,
	run = function(event)
		local fight = mazzinor_room.fight
		if fight and mazzinor_room.region:contains(event.position) then
			places.put(VORTEX, event.position)
			left_vortexes[#left_vortexes + 1] = event.position
		end
	end,
})

on.step_in({
	type = VORTEX,
	run = function(step)
		local player, fight = step.creature, mazzinor_room.fight
		-- A new form only comes once the old one is over.
		if not fight or not player:is_player() or (fight.formed[name_of(player)] or 0) > time() then
			return
		end
		fight.formed[name_of(player)] = time() + FORM_LASTS
		player:disguise("Knowledge Elemental", FORM_LASTS)
		player:message("The remains depolarize you temporarily.")
		world.effect(step.position, "energy hit")
		step.item:remove(1)
	end,
})

---------------------------------------------------------------------- Ghulosh

-- Three times he turns into a gaze that only its own beam hurts, thrown back
-- by the death that comes out of the book.
local GHULOSH, GAZE, BOOK, DEATH = "Ghulosh", "Ghulosh' Deathgaze", "The Book of Death", "Concentrated Death"
local BOOK_AT, BOOK_BACK, BEAMS_EVERY, BEAM_LENGTH = at(32756, 32718, 10), 12, 4, 7
local BEAMS_BACK = { 1, 1, 3 } -- how many it has to take each time

local function call_book(room)
	local book = room:bring(BOOK, BOOK_AT)
	if not book then
		return
	end
	book:when("death", function(event)
		local where = event.creature:position()
		after(0, function()
			local death = room:bring(DEATH, where)
			if death then
				death:when("death", function()
					room:later(BOOK_BACK, function() call_book(room) end)
				end)
			end
		end)
	end)
end

world.boss_room({
	boss = GHULOSH, at = at(32756, 32720, 10),
	lever = at(32746, 32773, 10),
	places = world.between(at(32747, 32773, 10), at(32751, 32773, 10)),
	arrives = at(32757, 32727, 10),
	area = { 32748, 32713, 32764, 32729, 10 }, exit = at(32660, 32713, 13),
	level = 250, time = 17 * MINUTE,
	began = function(room, fight)
		local boss, times, left = fight.boss, 0, 0
		call_book(room)
		boss:when("hurt", bosses.marks({ 75, 50, 25 }, function()
			times = times + 1
			left = BEAMS_BACK[times]
			boss:become(GAZE, true)
			boss:say("FEEL MY WRATH!!")
		end))
		room:every(BEAMS_EVERY, function()
			if boss:name() ~= GAZE then
				return
			end
			local place, thrown = boss:position(), false
			local beam = {}
			for _ = 1, BEAM_LENGTH do
				place = place:ahead(boss:direction())
				local tile = world.tile(place)
				if not tile or not tile:is_free() and #tile:creatures() == 0 then
					break
				end
				beam[#beam + 1] = place
				for _, creature in ipairs(tile:creatures()) do
					thrown = thrown or creature:is_monster() and creature:name() == DEATH
				end
			end
			bosses.strike(beam, "death area", { element = "drown", from = 2000, to = 3500 })
			if thrown then
				world.effect(boss:position(), "blood")
				boss:set_health(math.max(1, boss:health() - math.random(6000, 8600)))
				left = left - 1
				if left <= 0 then
					boss:become(GHULOSH, true)
				end
			end
		end)
		room:every(20, function()
			if #room.region:monsters("Bone Jaw") < 6 then
				for _, free in ipairs(room.region:places(2)) do
					room:bring("Bone Jaw", free)
				end
			end
		end)
	end,
})

-------------------------------------------------------------------- Gorzindel

-- Nothing hurts him while one of the books he stole is there. Each is in a
-- cell of its own, that the way out of the Tome of Portals leads to.
local TOME, TOME_AT, FORCEFIELD = "Stolen Tome of Portals", at(32688, 32715, 10), 1949
local GORZINDEL_MIDDLE, PORTAL_STAYS, IN_CELL = at(32687, 32719, 10), 10, 10
local CELLS = {
	-- { the book, where it is }
	{ "Stolen Knowledge of Armor", at(32687, 32707, 10) }, { "Stolen Knowledge of Summoning", at(32698, 32715, 10) },
	{ "Stolen Knowledge of Lifesteal", at(32693, 32729, 10) }, { "Stolen Knowledge of Spells", at(32681, 32729, 10) },
	{ "Stolen Knowledge of Healing", at(32676, 32715, 10) },
}
local MINIONS = { "Mean Minion", "Malicious Minion", "Malicious Minion" }
local MOST_MINIONS = 9

local gorzindel_room

local function call_tome(room)
	places.take(FORCEFIELD, TOME_AT)
	local tome = room:bring(TOME, TOME_AT)
	if tome then
		tome:when("death", function()
			places.put(FORCEFIELD, TOME_AT)
			room:later(PORTAL_STAYS, function() call_tome(room) end)
		end)
	end
end

gorzindel_room = world.boss_room({
	boss = "Gorzindel", at = at(32687, 32715, 10),
	lever = at(32746, 32749, 10),
	places = world.between(at(32747, 32749, 10), at(32751, 32749, 10)),
	arrives = at(32686, 32721, 10),
	area = { 32674, 32705, 32700, 32731, 10 }, exit = at(32660, 32734, 12),
	level = 250, time = 17 * MINUTE,
	monsters = {
		{ "Mean Minion", at = at(32687, 32717, 10) },
		{ "Malicious Minion", at = at(32687, 32720, 10) },
	},
	began = function(room, fight)
		fight.books, fight.held = #CELLS, {}
		for cell, row in ipairs(CELLS) do
			local book = room:bring(row[1], row[2])
			room:bring("Malicious Minion", row[2])
			book:when("death", function()
				fight.held[cell] = "gone"
				fight.books = fight.books - 1
				if fight.books == 0 then
					for _, minion in ipairs(room.region:monsters("Mean Minion")) do
						world.effect(minion:position(), "poff")
						minion:vanish()
					end
				end
			end)
		end
		fight.boss:when("hurt", function() return fight.books > 0 and 0 or nil end)
		call_tome(room)
	end,
	ended = function() places.take(FORCEFIELD, TOME_AT) end,
})

on.step_in({
	position = TOME_AT,
	run = function(step)
		local player, room = step.creature, gorzindel_room
		local fight = room.fight
		if not fight or not player:is_player() or not places.find(FORCEFIELD, TOME_AT) then
			return
		end
		for cell, row in ipairs(CELLS) do
			if not fight.held[cell] then
				fight.held[cell] = "taken"
				player:teleport(player:free_place(row[2], 1) or row[2])
				world.effect(player:position(), "teleport")
				room:later(IN_CELL, function()
					if fight.held[cell] == "taken" then
						fight.held[cell] = nil
					end
					if not player:exists() or not room.region:contains(player:position()) then
						return
					end
					player:teleport(GORZINDEL_MIDDLE)
					world.effect(GORZINDEL_MIDDLE, "teleport")
					local here = 0
					for _, name in ipairs({ MINIONS[1], MINIONS[2] }) do
						here = here + #room.region:monsters(name)
					end
					for _, name in ipairs(here < MOST_MINIONS and MINIONS or {}) do
						room:bring(name, GORZINDEL_MIDDLE:offset(math.random(-3, 3), math.random(-3, 3)))
					end
				end)
				return
			end
		end
	end,
})

------------------------------------------------------- the invasion of the library

-- Waves in the hall, four wings that open one after the other with one of the
-- invaders in each, and their leader at the end.
local LEADER, HALL_AT = "The Scourge of Oblivion", at(32726, 32733, 11)
local WAVES_BEGIN, WAVE_EVERY, WING_AFTER, MOST_INVADERS = 30, 10, MINUTE, 14
local INVADERS = { "Rift Spawn", "Rift Minion", "Imp Intruder", "Ravenous Beyondling", "Yalahari Despoiler" }
local WAVES_AT = world.between(at(32719, 32726, 11), at(32733, 32728, 11))
local BOOKSTAND, BOOK_CHARGES = at(32726, 32734, 11), 30

local library_room

local function shout(room, text)
	room.region:message(text)
	local tile = world.tile(HALL_AT)
	for _, creature in ipairs(tile and tile:creatures() or {}) do
		creature:say(text)
		return
	end
end

-- One that takes the power of one of two vortexes, and is only hurt after it
-- was led onto the one of its colour.
local function spellstealer(room, wing)
	local FORMS = {
		{ "The Spellstealer (Creator)", at(32738, 32710, 11), "creation" },
		{ "The Spellstealer (Destructor)", at(32751, 32723, 11), "destruction" },
	}
	local stealer = room:bring("The Spellstealer", at(32744, 32716, 11))
	local form
	local function absorb()
		form = FORMS[math.random(#FORMS)]
		stealer:become(form[1], true)
		stealer:say(("The spellstealer absorbs the power of %s!"):format(form[3]))
	end
	local marks = bosses.marks({ 80, 60, 40, 20 }, absorb)
	stealer:when("hurt", function(event)
		if form then
			return 0
		end
		return marks(event)
	end)
	absorb()
	room.fight.stealer_steps = function(creature, place)
		if form and creature == stealer and place == form[2] then
			stealer:say(("The %s vortex consumes the stolen energy!"):format(form[3]))
			world.effect(place, "energy area")
			form = nil
			stealer:become("The Spellstealer", true)
		end
	end
	wing.keeps = { "Demon Slave", 4 }
	return { stealer }
end

-- What is close to it as one of its spawns bursts is healed.
local function scion(room, wing)
	local havoc = room:bring("The Scion of Havoc", at(32744, 32754, 11))
	wing.keeps = { "Spawn of Havoc", 4, function(spawn)
		spawn:when("death", function(event)
			local where = event.creature:position()
			bosses.strike(bosses.circle(where, 3), "fire area", { element = "fire", from = 1000, to = 1400 })
			if bosses.lives(havoc) and havoc:position():distance(where) <= 3 then
				havoc:heal(10000)
			end
		end)
	end }
	return { havoc }
end

-- The two and their colds heal each other, if they are close.
local function brothers(room, wing)
	local both = {
		room:bring("Brother Chill", at(32704, 32754, 11)), room:bring("Brother Freeze", at(32709, 32754, 11)),
	}
	wing.keeps = { "Biting Cold", 4 }
	room:every(3, function()
		for _, brother in ipairs(both) do
			if bosses.lives(brother) then
				local others = room.region:monsters("Biting Cold")
				for _, other in ipairs(both) do
					if bosses.lives(other) and other ~= brother then
						others[#others + 1] = other
					end
				end
				for _, other in ipairs(others) do
					if other:position():distance(brother:position()) <= 3 then
						brother:heal(1500)
						world.effect(brother:position(), "ice area")
					end
				end
			end
		end
	end)
	return both
end

-- Each book that falls makes it stronger, and its servants tear at them.
local function devourer(room, wing)
	local one, lost = room:bring("The Devourer of Secrets", at(32706, 32716, 11)), 0
	local books = {}
	for _, place in ipairs({ at(32701, 32711, 11), at(32711, 32711, 11), at(32701, 32721, 11), at(32711, 32721, 11) }) do
		local book = room:bring("The Book of Secrets", place)
		books[#books + 1] = book
		book:when("death", function()
			lost = lost + 1
			if bosses.lives(one) then
				one:heal(20000)
				one:set_speed(one:speed() + 30)
			end
		end)
	end
	one:when("hurt", function() return 1 - 0.2 * lost end)
	wing.keeps = { "War Servant", 4 }
	room:every(5, function()
		for _, book in ipairs(books) do
			for _, servant in ipairs(bosses.lives(one) and bosses.lives(book) and room.region:monsters("War Servant") or {}) do
				if servant:position():distance(book:position()) <= 3 then
					book:hurt(300)
					break
				end
			end
		end
	end)
	return { one }
end

local WINGS = {
	{
		name = "NORTH EASTERN", what = "spellstealer", calls = spellstealer,
		door = at(32734, 32724, 11), within = at(32736, 32724, 11), step = 1, area = { 32736, 32707, 32754, 32726 },
	},
	{
		name = "SOUTH EASTERN", what = "scion of havoc", calls = scion,
		door = at(32734, 32748, 11), within = at(32736, 32748, 11), step = 1, area = { 32736, 32745, 32754, 32766 },
	},
	{
		name = "SOUTH WESTERN", what = "frozen brothers", calls = brothers,
		door = at(32717, 32748, 11), within = at(32715, 32748, 11), step = -1, area = { 32697, 32745, 32715, 32766 },
	},
	{
		name = "NORTH WESTERN", what = "devourer of secrets", calls = devourer,
		door = at(32717, 32724, 11), within = at(32715, 32724, 11), step = -1, area = { 32697, 32707, 32715, 32726 },
	},
}

local REFLECTS_FOR, CHARGES_FOR, FIGHTS_FOR, CROSS = 8, 4, 20, 7

local function call_leader(room)
	local fight = room.fight
	shout(room, "The Leader of the invasion finally joins the battle! Beware, the scourge of oblivion enters the fray!")
	local leader, stage = room:bring(LEADER, at(32726, 32729, 11)), nil
	fight.boss = leader
	leader:when("hurt", function(event)
		if stage == "charging" then
			return 0
		elseif stage == "reflecting" then
			local by = event.by and (event.by:master() or event.by)
			if by and by:is_player() then
				by:hurt(math.floor(event.damage))
			end
			return 0.1
		end
	end)
	local function turn()
		room:later(FIGHTS_FOR, function()
			if not bosses.lives(leader) then
				return
			end
			stage = "reflecting"
			leader:say("The Scourge of Oblivion activated its reflective shields!")
			world.effect(leader:position(), "blocked hit")
			room:later(REFLECTS_FOR, function()
				if not bosses.lives(leader) then
					return
				end
				stage = "charging"
				local speed = leader:speed()
				leader:set_speed(60)
				leader:say("The Scourge of Oblivion prepares a devastating attack!")
				room:later(CHARGES_FOR, function()
					if not bosses.lives(leader) then
						return
					end
					stage = nil
					leader:set_speed(speed)
					local cross = {}
					for direction = 0, 3 do
						local place = leader:position()
						for _ = 1, CROSS do
							place = place:ahead(direction)
							cross[#cross + 1] = place
						end
					end
					bosses.strike(cross, "death area", { element = "death", from = 8000, to = 11000 })
					turn()
				end)
			end)
		end)
	end
	turn()
end

local open_wing

-- The wing is over once all that lead it have fallen.
local function wing_fell(room, number)
	local fight, wing = room.fight, WINGS[number]
	fight.wing = nil
	fight.done = number
	shout(room, ("After the death of the %s the invasion of the central chamber continues!"):format(wing.what))
	room:later(WING_AFTER, function()
		if WINGS[number + 1] then
			open_wing(room, number + 1)
		else
			call_leader(room)
		end
	end)
end

function open_wing(room, number)
	local fight, wing = room.fight, WINGS[number]
	fight.opened = number
	fight.wing = { region = wing.region }
	shout(room, ("THE %s WING HAS BEEN BREACHED! RUSH TO CRUSH THE INTRUDERS!"):format(wing.name))
	local leaders = wing.calls(room, fight.wing)
	local left = #leaders
	for _, leader in ipairs(leaders) do
		leader:when("death", function()
			left = left - 1
			if left == 0 then
				wing_fell(room, number)
			end
		end)
	end
end

for _, wing in ipairs(WINGS) do
	local w, n, e, s = unpack(wing.area)
	wing.region = world.region({ areas = { { w, n, e, s, 11 } } })
end

library_room = world.boss_room({
	boss = LEADER,
	lever = at(32675, 32743, 11),
	places = world.between(at(32676, 32741, 11), at(32677, 32745, 11)),
	arrives = HALL_AT,
	area = { 32696, 32706, 32755, 32766, 11 }, exit = at(32480, 32599, 15),
	-- ASSUMED(15.40): nobody tells how long it may take.
	level = 250, time = HOUR,
	began = function(room, fight)
		fight.done, fight.opened = 0, 0
		room:later(WAVES_BEGIN, function()
			fight.charged = true
			shout(room, "THE MASTERBOOK HAS FILLED UP WITH THE WRATH OF THE LIBRARY!")
			room:later(WING_AFTER, function() open_wing(room, 1) end)
			room:every(WAVE_EVERY, function()
				local wing = fight.wing
				if wing then
					-- While a wing is open, its own guards come instead.
					local name, most, met = unpack(wing.keeps)
					local free = wing.region:places(math.max(0, most - #wing.region:monsters(name)))
					for _, place in ipairs(free) do
						local guard = room:bring(name, place)
						if guard and met then
							met(guard)
						end
					end
					return
				end
				local here = 0
				for _, name in ipairs(INVADERS) do
					here = here + #room.region:monsters(name)
				end
				for _ = 1, math.min(3, MOST_INVADERS - here) do
					room:bring(INVADERS[math.random(#INVADERS)], WAVES_AT[math.random(#WAVES_AT)])
				end
				if fight.done > 0 and #room.region:monsters("Invading Demon") < 4 then
					room:bring("Invading Demon", WAVES_AT[math.random(#WAVES_AT)])
				end
			end)
		end)
	end,
	fell = function(room)
		for _, text in ipairs({
			"NOOOO! WE HAVE BEEN FOOLED! THE ATTACK WAS A RUSE!",
			"AMIDST THE DISTRACTION THE KNOWLEDGE ABOUT THE GODBREAKER HAS BEEN STOLEN!",
			"COME TO ME! WE HAVE TO TALK!",
		}) do
			shout(room, text)
		end
	end,
})

for number, wing in ipairs(WINGS) do
	on.step_in({
		position = wing.door,
		run = function(step)
			local player, fight = step.creature, library_room.fight
			if player:is_player() then
				local open = fight and fight.opened >= number
				player:teleport(open and wing.within:offset(wing.step, 0) or step.from)
				world.effect(player:position(), "teleport")
			end
		end,
	})
	on.step_in({
		position = wing.within,
		run = function(step)
			if step.creature:is_player() then
				step.creature:teleport(wing.door:offset(-wing.step, 0))
				world.effect(step.creature:position(), "teleport")
			end
		end,
	})
end

for _, place in ipairs({ at(32738, 32710, 11), at(32751, 32723, 11) }) do
	on.step_in({
		position = place,
		run = function(step)
			local fight = library_room.fight
			if fight and fight.stealer_steps then
				fight.stealer_steps(step.creature, place)
			end
		end,
	})
end

on.use({
	position = BOOKSTAND,
	run = function()
		local fight = library_room.fight
		if not fight or not fight.charged then
			return false
		end
		fight.charged = false
		local beam = world.between(at(BOOKSTAND.x - 1, 32725, 11), at(BOOKSTAND.x + 1, BOOKSTAND.y - 1, 11))
		bosses.strike(beam, "energy area", { element = "drown", from = 1500, to = 2500 })
		for _, place in ipairs(beam) do
			for _, creature in ipairs(world.tile(place):creatures()) do
				if creature:is_monster() then
					creature:hurt(math.random(3000, 5000))
				end
			end
		end
		library_room:later(BOOK_CHARGES, function()
			fight.charged = true
			shout(library_room, "THE MASTERBOOK HAS FILLED UP WITH THE WRATH OF THE LIBRARY!")
		end)
	end,
})

----------------------------------------------------------------------- Brokul

world.boss_room({
	boss = "Brokul", at = at(33483, 31437, 15),
	action_id = 34000, places = world.between(at(33520, 31465, 15), at(33524, 31465, 15)), arrives = at(33484, 31446, 15),
	area = { 33472, 31427, 33496, 31450, 15 }, exit = at(33528, 31464, 14),
	may = function(player)
		return player:quest(LIBRARY .. "LiquidDeath.Questline") >= 6,
			"You have not come far enough in the Liquid Death mission."
	end,
	fell = function(_, players)
		for _, player in ipairs(players) do
			if player:quest(LIBRARY .. "LiquidDeath.Questline") == 6 then
				player:set_quest(LIBRARY .. "LiquidDeath.Questline", 7)
			end
		end
	end,
})

------------------------------------------------------------ Grand Master Oberon

-- Three times he is healed at the end of his strength, and only the right
-- answer to what he says then lets anyone hurt him again.
local ARGUMENTS = {
	{ "You appear like a worm among men!", "How appropriate, you look like something worms already got the better of!" },
	{ "The world will suffer for its idle laziness!", "Are you ever going to fight or do you prefer talking!" },
	{ "People fall at my feet when they see me coming!", "Even before they smell your breath?" },
	{ "This will be the end of mortal men!", "Then let me show you the concept of mortality before it!" },
	{ "I will remove you from this plane of existence!", "Too bad you barely exist at all!" },
	{ "Dragons will soon rule this world, I am their herald!", "Excuse me but I still do not get the message!" },
	{
		"The true virtues of chivalry are my belief!",
		"Dare strike up a Minnesang and you will receive your last accolade!",
	},
	{
		"I lead the most honourable and formidable following of knights!",
		"Then why are we fighting alone right now?",
	},
	{ "ULTAH SALID'AR, ESDO LO!", "SEHWO ASIMO, TOLIDO ESD" },
}
local ARGUES, ARGUES_AT, SAYS_EVERY = 3, 20, 6 -- times, percent of his health, seconds
local FOLLOWERS = { "Falcon Knight", "Falcon Paladin" }

world.boss_room({
	boss = "Grand Master Oberon", at = at(33365, 31318, 9),
	action_id = 57605, places = world.between(at(33362, 31344, 9), at(33366, 31344, 9)), arrives = at(33364, 31322, 9),
	area = { 33356, 31311, 33376, 31328, 9 }, exit = at(33297, 31285, 9),
	began = function(room, fight)
		local oberon, left, argument = fight.boss, ARGUES, nil
		oberon:when("hurt", function(event)
			if argument then
				oberon:heal(math.max(1, math.floor(event.damage)))
				return 0
			elseif left > 0 and oberon:health() - event.damage <= oberon:max_health() * ARGUES_AT / 100 then
				left = left - 1
				argument = ARGUMENTS[math.random(#ARGUMENTS)]
				oberon:heal(oberon:max_health())
				oberon:say(argument[1])
				room:bring(FOLLOWERS[math.random(#FOLLOWERS)], oberon:position())
				return 0
			end
		end)
		oberon:when("heard", function(event)
			if not argument or not event.by:is_player() then
				return
			end
			-- Many say several of the answers at once.
			if event.text:lower():find(argument[2]:lower(), 1, true) then
				argument = nil
				oberon:say("GRRRAAANNGH!")
			else
				oberon:say("HAHAHAHA!")
			end
		end)
		room:every(SAYS_EVERY, function()
			if argument then
				oberon:say(argument[1])
			end
		end)
	end,
	fell = function(_, players)
		for _, player in ipairs(players) do
			player:set_quest(LIBRARY .. "FalconBastion.KillingBosses", 6)
			if player:quest(LIBRARY .. "FalconBastion.Questline") < 2 then
				player:set_quest(LIBRARY .. "FalconBastion.Questline", 2)
			end
			player:achieve("Millennial Falcon")
			player:achieve("Master Debater")
		end
	end,
})

---------------------------------------------------------- those who fight alone

local TEN_MINUTES = "You have ten minutes to kill and loot this monster, else you will lose that chance and will be "
	.. "kicked out."
local ARMOR, SHIELD, CHIMES = 4, 5, 28494
-- Red and not of metal.
local RED = { 3566, 3379, 3388, 8039, 8053, 8064, 22534, 3381, 7991, 3380, 10439, 3564 }

local function wears(player, slot, kinds)
	local worn = player:worn(slot)
	for _, kind in ipairs(worn and kinds or {}) do
		if worn:type() == kind then
			return true
		end
	end
	return false
end

-- Each of the three True Asuri is only hurt by who came as she likes it.
for _, solo in ipairs({
	{
		boss = "Raxias", at = at(33466, 32161, 8), alone = at(33464, 32157, 7), arrives = at(33466, 32156, 8),
		area = { 33454, 32151, 33477, 32171, 8 }, exit = at(33462, 32159, 7),
	},
	{
		boss = "The Diamond Blossom", at = at(32882, 32795, 11), alone = at(32858, 32766, 10),
		arrives = at(32882, 32791, 11), area = { 32877, 32790, 32887, 32800, 11 }, portal = at(32882, 32790, 11),
		exit = at(32858, 32767, 10),
		pleases = function(player) return wears(player, ARMOR, RED) end,
	},
	{
		boss = "The Lily of Night", at = at(32857, 32744, 11), alone = at(32818, 32780, 11),
		arrives = at(32857, 32740, 11), area = { 32852, 32739, 32862, 32749, 11 }, portal = at(32857, 32739, 11),
		exit = at(32818, 32781, 11),
		pleases = function(player) return player:quest(LIBRARY .. "Asuras.Fragrance") > time() end,
	},
	{
		boss = "The Blazing Rose", at = at(32860, 32774, 11), alone = at(32854, 32737, 10),
		arrives = at(32860, 32770, 11), area = { 32855, 32769, 32865, 32779, 11 }, portal = at(32860, 32769, 11),
		exit = at(32854, 32738, 10),
		pleases = function(player) return wears(player, SHIELD, { CHIMES }) end,
	},
}) do
	local pleases = solo.pleases
	solo.pleases = nil
	solo.time, solo.time_after = 10 * MINUTE, 0
	solo.began = function(room, fight)
		room.region:players()[1]:say(TEN_MINUTES)
		if pleases then
			fight.boss:when("hurt", function(event)
				local by = event.by and (event.by:master() or event.by)
				if by and by:is_player() and not pleases(by) then
					return 0
				end
			end)
		end
	end
	world.boss_room(solo)
end

world.boss_room({
	boss = "Furious Scorpion", at = at(32951, 32309, 8),
	alone = at(32963, 32312, 8), arrives = at(32958, 32309, 8),
	area = { 32943, 32303, 32960, 32315, 8 }, exit = at(32963, 32307, 8),
	time = 5 * MINUTE, time_after = 0, wait = 2 * HOUR,
	monsters = function(room)
		local rows, free = {}, room.region:places(6)
		for index, place in ipairs(free) do
			rows[index] = { index <= 4 and "Skeleton Elite Warrior" or "Undead Elite Gladiator", at = place }
		end
		return rows
	end,
	began = function(room)
		room.region:players()[1]:say("You have to master this very last challenge within 5 minutes!")
	end,
})
