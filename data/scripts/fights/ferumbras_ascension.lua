-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The bosses of the Ferumbras' Ascension: the minions of the Ruthless Seven, two
-- lesser ones on the way to them, and Ferumbras himself. The ways to them are
-- in `../quests/ferumbras_ascension.lua`.
-- ASSUMED(15.40): what happens is as players tell on TibiaWiki; the numbers
-- that nobody tells, such as how often each thing comes, are ours.
local bosses, places = include("bosses"), include("quests/places")

local at = world.position
local MINUTE, HOUR, DAY = 60, 3600, 86400
local ASCENSION = "U10_90.FerumbrasAscension."

local HALLS = at(33319, 32318, 13) -- where everyone comes out
local GATE, OPEN_GATE, GATE_STAYS_OPEN = 1949, 22761, MINUTE

-- A room whose gate leads back to the halls and, once the boss fell, for a
-- while to what is `beyond`.
local function sealed(given)
	local gate, beyond, stays, fell = given.gate, given.beyond, given.stays or GATE_STAYS_OPEN, given.fell
	given.gate, given.beyond, given.stays = nil, nil, nil
	given.exit = HALLS
	given.fell = function(room, players)
		if places.change(GATE, OPEN_GATE, gate) then
			after(stays * 1000, function() places.change(OPEN_GATE, GATE, gate) end)
		end
		if fell then
			fell(room, players)
		end
	end
	on.step_in({
		position = gate,
		run = function(step)
			if step.creature:is_player() then
				local to = places.find(OPEN_GATE, gate) and beyond or HALLS
				step.creature:teleport(to)
				world.effect(to, "teleport")
			end
		end,
	})
	return world.boss_room(given)
end

-- One of the Seven's minions.
local function minion(given)
	given.wait, given.time = 44 * HOUR, 17 * MINUTE
	return sealed(given)
end

-- What the quest keeps of who was there as a boss fell.
local function remembers(quest)
	return function(_, players)
		for _, player in ipairs(players) do
			player:set_quest(ASCENSION .. quest, 1)
		end
	end
end

---------------------------------------------------------- The Lord of the Lice

sealed({
	boss = "The Lord of the Lice", at = at(33220, 31460, 12),
	lever = at(33202, 31475, 11),
	places = world.between(at(33201, 31475, 11), at(33197, 31475, 11)),
	arrives = at(33215, 31470, 12),
	area = { 33187, 31429, 33242, 31487, 12 },
	wait = 2 * DAY,
	gate = at(33226, 31478, 12), beyond = at(33237, 31477, 13),
	fell = remembers("TheLordOfTheLiceAccess"),
})

-------------------------------------------------------------------- Plagirath

minion({
	boss = "Plagirath", at = at(33172, 31501, 13),
	lever = at(33229, 31499, 13),
	places = world.between(at(33229, 31500, 13), at(33229, 31504, 13)),
	arrives = at(33173, 31504, 13),
	area = { 33159, 31488, 33190, 31515, 13 },
	gate = at(33174, 31511, 13), beyond = at(33204, 31510, 13),
})

-- Now and then an ooze goes on as two.
local SPLITS = 10 -- percent

on.death({
	monster = "Disgusting Ooze",
	run = function(event)
		if math.random(100) > SPLITS then
			return
		end
		for _ = 1, 2 do
			local ooze = world.monster("Disgusting Ooze", event.position)
			if ooze then
				ooze:say("The ooze splits and regenerates.")
			end
		end
	end,
})

--------------------------------------------------------------------- Zamulosh

-- He fights among copies of himself, one as strong and five weaker. When one of
-- them is left alone, everyone is pulled to the middle.
local EQUAL, WEAKER, WEAKER_ONES = "Zamulosh2", "Zamulosh3", 5
local COPY_BACK_AFTER, LEFT_ALONE = 10, 20
local AMONG_COPIES = at(33644, 32757, 11)

minion({
	boss = "Zamulosh", at = at(33643, 32756, 11),
	lever = at(33680, 32740, 11),
	places = world.between(at(33680, 32741, 11), at(33680, 32745, 11)),
	arrives = at(33644, 32760, 11),
	area = { 33632, 32747, 33654, 32765, 11 },
	gate = at(33644, 32764, 11), beyond = at(33678, 32758, 13),
	began = function(room, fight)
		local untouched = {} -- those that nobody hurt for now, by number
		local function watch(one)
			untouched[one:number()] = one
			one:when("hurt", function(event)
				untouched[event.creature:number()] = nil
			end)
		end
		local function copy(kind)
			local one = room:bring(kind, room.region:places(1)[1])
			if not one then
				return
			end
			watch(one)
			one:when("death", function()
				room:later(COPY_BACK_AFTER, function()
					if not fight.won then
						copy(kind)
					end
				end)
			end)
		end
		watch(fight.boss)
		copy(EQUAL)
		for _ = 1, WEAKER_ONES do
			copy(WEAKER)
		end
		room:every(LEFT_ALONE, function()
			local alone = false
			for _, one in pairs(untouched) do
				alone = alone or bosses.lives(one)
			end
			if alone then
				for _, player in ipairs(room.region:players()) do
					world.effect(player:position(), "poff")
					player:teleport(player:free_place(AMONG_COPIES, 2) or AMONG_COPIES)
					world.effect(player:position(), "teleport")
				end
			end
			untouched = {}
			for _, one in ipairs(room.region:monsters("Zamulosh")) do
				untouched[one:number()] = one
			end
		end)
	end,
})

---------------------------------------------------------------------- Mazoran

minion({
	boss = "Mazoran", at = at(33584, 32689, 14),
	lever = at(33593, 32643, 14),
	places = world.between(at(33593, 32644, 14), at(33593, 32648, 14)),
	arrives = at(33585, 32693, 14),
	area = { 33570, 32677, 33597, 32700, 14 },
	gate = at(33585, 32699, 14), beyond = at(33614, 32679, 15),
})

-- The floor of the room as he turns it to lava; the spell gives it this mark.
on.step_in({
	action_id = 34200,
	run = function(step)
		if step.creature:is_player() then
			step.creature:wound({ element = "fire", from = 1500, effect = "fire attack" })
		end
	end,
})

---------------------------------------------------------------- The Shatterer

-- He stands in chains, and each of the four levers takes the ones on its side.
local FETTERED, FREED = "The Fettered Shatterer", "The Shatterer"
local LEVER, PULLED = 8911, 8912
local FIELD = 2126
local SIDES = {
	{
		lever = at(33385, 32410, 14), guards = "Fury",
		chains = { { 33401, 21285 }, { 33402, 21284 }, { 33403, 21284 }, { 33404, 21286 }, { 33405, 21285 }, { 33406, 21286 } },
		row = 32419, fields = { at(33403, 32418, 14), at(33404, 32418, 14) },
	},
	{
		lever = at(33403, 32391, 14), guards = "Destroyer",
		chains = { { 32414, 21288 }, { 32415, 21287 }, { 32416, 21289 }, { 32417, 21288 }, { 32418, 21289 } },
		column = 33407, fields = { at(33406, 32415, 14), at(33406, 32416, 14) },
	},
	{
		lever = at(33430, 32418, 14),
		chains = { { 33408, 21285 }, { 33409, 21286 }, { 33410, 21285 }, { 33411, 21284 }, { 33412, 21286 } },
		row = 32419, fields = { at(33408, 32418, 14), at(33409, 32418, 14) },
	},
	{
		lever = at(33410, 32441, 14),
		chains = { { 32420, 21288 }, { 32421, 21289 }, { 32422, 21288 }, { 32423, 21287 }, { 32424, 21289 } },
		column = 33407, fields = { at(33406, 32420, 14), at(33406, 32421, 14) },
	},
}
local GUARDS = 4

-- Every chain and field of a side: change(kind, place) for each.
local function on_each_chain(side, change)
	for _, chain in ipairs(side.chains) do
		change(chain[2], side.row and at(chain[1], side.row, 14) or at(side.column, chain[1], 14))
	end
	for _, place in ipairs(side.fields) do
		change(FIELD, place)
	end
end

local function chain_up()
	for _, side in ipairs(SIDES) do
		on_each_chain(side, places.put)
		places.change(PULLED, LEVER, side.lever)
	end
end

local shatterer = sealed({
	boss = FREED, at = at(33406, 32418, 14),
	lever = at(33402, 32465, 13),
	places = world.between(at(33403, 32465, 13), at(33407, 32465, 13)),
	arrives = at(33398, 32414, 14),
	area = { 33377, 32390, 33446, 32447, 14 },
	wait = 2 * DAY,
	gate = at(33393, 32438, 14), beyond = at(33436, 32443, 15), stays = 2 * MINUTE,
	began = function(room, fight)
		chain_up()
		fight.pulled = 0
		fight.boss:become(FETTERED)
		fight.boss:when("hurt", function()
			return fight.pulled < #SIDES and 0 or nil
		end)
		for _, side in ipairs(SIDES) do
			for _ = 1, side.guards and GUARDS or 0 do
				room:bring(side.guards, fight.boss:free_place(side.lever, 3) or side.lever)
			end
		end
	end,
	fell = remembers("TheShatterer"),
	ended = chain_up,
})

for _, side in ipairs(SIDES) do
	on.use({
		position = side.lever,
		run = function(use)
			local fight = shatterer.fight
			if not fight or fight.won or use.item:type() ~= LEVER then
				return use.player:refuse("Sorry, not possible.")
			end
			use.item:become(PULLED)
			use.player:say("CLICK", side.lever)
			on_each_chain(side, places.take)
			fight.pulled = fight.pulled + 1
			if fight.pulled == #SIDES then
				fight.boss:become(FREED)
				world.effect(fight.boss:position(), "teleport")
			end
		end,
	})
end

-------------------------------------------------------------------- Razzagorn

-- What he brings blows up unless it is destroyed in time: it wounds everyone
-- near, heals him and leaves a demon.
local ERUPTION, ERUPTS_EVERY, BLOWS_UP_AFTER, BLOW_REACH = "Eruption of Destruction", 25, 8, 6
local BLOW = { "physical", "fire", "energy", "mana drain" }

local function erupt(room, razzagorn)
	local eruption = room:bring(ERUPTION, razzagorn:free_place(razzagorn:position(), 3))
	room:later(BLOWS_UP_AFTER, function()
		if not bosses.lives(eruption) then
			return
		end
		local place = eruption:position()
		eruption:vanish()
		for _, element in ipairs(BLOW) do
			bosses.strike(bosses.circle(place, BLOW_REACH), "fire area", { element = element, from = 400, to = 625 })
		end
		if bosses.lives(razzagorn) then
			razzagorn:heal(math.random(11500, 19500))
		end
		room:bring("Demon", place)
	end)
end

minion({
	boss = "Razzagorn", at = at(33422, 32467, 14),
	lever = at(33385, 32455, 14),
	places = world.between(at(33386, 32455, 14), at(33390, 32455, 14)),
	arrives = at(33419, 32467, 14),
	area = { 33407, 32453, 33439, 32481, 14 },
	gate = at(33413, 32467, 14), beyond = at(33357, 32440, 13),
	monsters = function(room)
		return { { "Demon", at = room.region:places(4) } }
	end,
	began = function(room, fight)
		room:every(ERUPTS_EVERY, function()
			if bosses.lives(fight.boss) then
				erupt(room, fight.boss)
			end
		end)
	end,
})

----------------------------------------------------------------------- Ragiaz

-- Now and then he hides in a capsule of bones, and the longer it stands, the
-- more he heals. The dragons come back as soon as they fall.
local CAPSULE, HIDES_EVERY, HEALS_EACH_SECOND = "Bone Capsule", 45, 1500
local DRAGON, AMONG_DRAGONS = "Death Dragon", at(33481, 32334, 13)

minion({
	boss = "Ragiaz", at = AMONG_DRAGONS,
	lever = at(33455, 32356, 13),
	places = world.between(at(33456, 32356, 13), at(33460, 32356, 13)),
	arrives = at(33482, 32339, 13),
	area = { 33468, 32319, 33495, 32347, 13 },
	gate = at(33482, 32345, 13), beyond = at(33466, 32392, 13),
	began = function(room, fight)
		local ragiaz, back, hidden = fight.boss, nil, 0 -- for how many seconds
		local function dragon(place, comes_back)
			local one = room:bring(DRAGON, place)
			if not one then
				return
			end
			if comes_back then
				one:say("Ragiaz power revives his minion!")
			end
			one:when("death", function(event)
				local fell_at = event.creature:position()
				room:later(1, function()
					if not fight.won then
						dragon(fell_at, true)
					end
				end)
			end)
		end
		for _, place in ipairs({ at(33476, 32331, 13), at(33476, 32340, 13), at(33487, 32340, 13), at(33488, 32331, 13) }) do
			dragon(place)
		end
		ragiaz:when("dying", function()
			if not back then
				return
			end
			back()
			back = nil
			ragiaz:heal(hidden * HEALS_EACH_SECOND)
			ragiaz:teleport(AMONG_DRAGONS)
			world.effect(AMONG_DRAGONS, "teleport")
			return false
		end)
		room:every(1, function() hidden = hidden + 1 end)
		room:every(HIDES_EVERY, function()
			if not back and bosses.lives(ragiaz) then
				ragiaz:say("Ragiaz encase himself in bones to regenerate.")
				back, hidden = bosses.turn(ragiaz, CAPSULE), 0
			end
		end)
	end,
})

----------------------------------------------------------------------- Tarbaz

-- At half of his health everyone finds themselves on a long way through
-- despair, where each step is slow, and has to come back from there.
local DESPAIRS_AT, WAY_BEGINS, WAY_ENDS = 50, at(33453, 32872, 12), at(33510, 32853, 12)
local BEFORE_TARBAZ = at(33459, 32848, 11)
local GUILTS = {
	at(33455, 32841, 11), at(33463, 32841, 11), at(33455, 32849, 11), at(33463, 32849, 11),
	at(33454, 32846, 12), at(33462, 32847, 12), at(33481, 32847, 12), at(33486, 32847, 12), at(33503, 32845, 12),
	at(33455, 32853, 12), at(33461, 32856, 12), at(33475, 32851, 12), at(33480, 32855, 12), at(33484, 32852, 12),
	at(33491, 32853, 12), at(33497, 32856, 12), at(33506, 32852, 12), at(33447, 32859, 12), at(33467, 32858, 12),
	at(33475, 32859, 12), at(33486, 32860, 12), at(33492, 32864, 12), at(33495, 32863, 12), at(33503, 32861, 12),
	at(33449, 32869, 12), at(33453, 32865, 12), at(33456, 32870, 12), at(33461, 32865, 12), at(33464, 32869, 12),
	at(33473, 32866, 12), at(33469, 32868, 12), at(33478, 32866, 12), at(33486, 32868, 12), at(33497, 32868, 12),
	at(33493, 32873, 12),
}
local DESPAIRS = { at(33458, 32848, 12), at(33482, 32849, 12), at(33470, 32871, 12), at(33495, 32867, 12) }

minion({
	boss = "Tarbaz", at = at(33459, 32844, 11),
	lever = at(33418, 32848, 11),
	places = world.between(at(33418, 32849, 11), at(33418, 32853, 11)),
	arrives = BEFORE_TARBAZ,
	areas = { { 33447, 32832, 33473, 32856, 11 }, { 33448, 32844, 33514, 32875, 12 } },
	gate = at(33460, 32853, 11), beyond = at(33427, 32852, 13),
	monsters = { { "Guilt", at = GUILTS }, { "Despair", at = DESPAIRS } },
	began = function(room, fight)
		fight.boss:when("hurt", bosses.marks({ DESPAIRS_AT }, function()
			for _, player in ipairs(room.region:players()) do
				world.effect(player:position(), "poff")
				player:teleport(player:free_place(WAY_BEGINS, 2) or WAY_BEGINS)
				world.effect(player:position(), "teleport")
			end
		end))
	end,
})

on.step_in({
	position = WAY_ENDS,
	run = function(step)
		if step.creature:is_player() then
			step.creature:teleport(BEFORE_TARBAZ)
			world.effect(BEFORE_TARBAZ, "teleport")
		end
	end,
})

--------------------------------------------------------------------- Shulgrax

-- Nothing hurts the devourers. A damned soul leaves its purified self behind for
-- some seconds, and that drives one of them out.
local DEVOURER, SOUL, PURIFIED = "Sin Devourer", "Damned Soul", 22698
local DEVOURERS, SOULS, MOST_OF_EACH, COME_EVERY, PURIFIED_LASTS = 5, 4, 8, 2 * MINUTE, 5

local function haunt(room)
	for _, row in ipairs({ { DEVOURER, DEVOURERS }, { SOUL, SOULS } }) do
		local kind = row[1]
		local amount = math.min(row[2], MOST_OF_EACH - #room.region:monsters(kind))
		for _, place in ipairs(room.region:places(math.max(0, amount))) do
			local one = room:bring(kind, place)
			if one and kind == SOUL then
				one:when("death", function(event)
					local purified = event.corpse
					after(PURIFIED_LASTS * 1000, function()
						if purified and purified:exists() then
							purified:remove()
						end
					end)
				end)
			end
		end
	end
end

minion({
	boss = "Shulgrax", at = at(33485, 32786, 13),
	lever = at(33434, 32784, 13),
	places = world.between(at(33434, 32785, 13), at(33434, 32789, 13)),
	arrives = at(33485, 32790, 13),
	area = { 33474, 32775, 33496, 32798, 13 },
	gate = at(33486, 32796, 13), beyond = at(33459, 32820, 14),
	began = function(room)
		haunt(room)
		room:every(COME_EVERY, function() haunt(room) end)
	end,
})

on.use({
	type = PURIFIED,
	run = function(use)
		local devourer = use.target
		if not devourer or not devourer:is_monster() or devourer:name() ~= DEVOURER then
			return false
		end
		world.effect(devourer:position(), "holy area")
		devourer:say("The Sin Devourer has been driven out!")
		devourer:vanish()
		use.item:remove()
	end,
})

-------------------------------------------------------------------- Ferumbras

-- Nobody can hurt him as he ascends. What dies of the rift beside a crystal
-- breaks it little by little; without the eight he bursts into splinters, and
-- the essence of each has to go into a vortex that the rift leaves behind. Then
-- he can be fought, first unstable, at last mortal.
local ASCENDING, UNSTABLE, MORTAL = "Ascending Ferumbras", "Destabilized Ferumbras", "Ferumbras Mortal Shell"
local SPLINTER, ESSENCE, FRAGMENT, FRAGMENTS = "Ferumbras Soul Splinter", "Ferumbras Essence", "Rift Fragment", 15
local INVADER, INVADERS, INVADER_BACK_AFTER = "Rift Invader", 10, 3
local WHOLE, BROKEN, BREAKS_AFTER = 14955, 14961, 9
local VORTEX, VORTEX_LASTS = 20121, 10
local THRONE = at(33392, 31473, 14)
local CRYSTALS = {
	at(33390, 31468, 14), at(33394, 31468, 14), at(33397, 31471, 14), at(33397, 31475, 14),
	at(33394, 31478, 14), at(33390, 31478, 14), at(33387, 31475, 14), at(33387, 31471, 14),
}

local function mend_crystals()
	for _, place in ipairs(CRYSTALS) do
		places.change(BROKEN, WHOLE, place)
	end
end

local function leave_vortex(place)
	local vortex = world.create(VORTEX, 1, place)
	after(VORTEX_LASTS * 1000, function()
		if vortex and vortex:exists() then
			vortex:remove()
		end
	end)
end

-- He is a mortal again.
local function fall_back(room)
	local shell = room:bring(MORTAL, THRONE)
	if shell then
		shell:roar("AAAAAAAAAAAAAAAAAAHHHHHHHHHHHHHH!")
		shell:say("FINALLY YOU FORCED FERUMBRAS BACK INTO A MORTAL FORM - HE IS NOT AMUSED!")
	end
end

local function destabilize(room)
	room.fight.stage = UNSTABLE
	local unstable = room:bring(UNSTABLE, THRONE)
	if unstable then
		unstable:when("death", function() fall_back(room) end)
	end
	for _, place in ipairs(room.region:places(FRAGMENTS)) do
		room:bring(FRAGMENT, place)
	end
end

local function burst(room)
	local fight = room.fight
	fight.stage, fight.essences = SPLINTER, #CRYSTALS
	fight.boss:roar("NOOOOOOOOOOO!")
	fight.boss:say("FERUMBRAS BURSTS INTO SOUL SPLINTERS!")
	fight.boss:vanish()
	local around = bosses.ring(THRONE, 2)
	for index, place in ipairs(CRYSTALS) do
		world.effect(place, "ferumbras")
		local splinter = room:bring(SPLINTER, around[index * 2])
		if splinter then
			splinter:when("death", function(event)
				local essence = room:bring(ESSENCE, event.creature:position())
				if essence then
					essence:when("hurt", function() return 0 end)
				end
			end)
		end
	end
end

-- The crystal beside a place takes what died there.
local function feed_crystal(room, place, invader)
	local fight = room.fight
	for index, crystal in ipairs(CRYSTALS) do
		if crystal:distance(place) <= 1 and fight.fed[index] < BREAKS_AFTER then
			fight.fed[index] = fight.fed[index] + 1
			invader:say("The negative energy of the rift creature is absorbed by the crystal!")
			if bosses.lives(fight.boss) then
				fight.boss:say("ARGH!")
			end
			if fight.fed[index] == BREAKS_AFTER then
				places.change(WHOLE, BROKEN, crystal)
				fight.broken = fight.broken + 1
			end
		end
	end
	if fight.stage == ASCENDING and fight.broken == #CRYSTALS then
		burst(room)
	end
end

local function invade(room, place)
	local invader = room:bring(INVADER, place)
	if not invader then
		return
	end
	invader:when("death", function(event)
		local fell_at = event.creature:position()
		feed_crystal(room, fell_at, event.creature)
		leave_vortex(fell_at)
		room:later(INVADER_BACK_AFTER, function()
			if room.fight.stage == ASCENDING or room.fight.stage == SPLINTER then
				invade(room, room.region:places(1)[1])
			end
		end)
	end)
end

local ferumbras = sealed({
	boss = ASCENDING, at = THRONE, ends_with = MORTAL,
	lever = at(33270, 31476, 14),
	places = world.between(at(33269, 31477, 14), at(33271, 31481, 14)),
	arrives = at(33392, 31479, 14),
	area = { 33379, 31460, 33405, 31485, 14 },
	wait = 13 * DAY + 20 * HOUR, time = 45 * MINUTE,
	gate = at(33392, 31485, 14), beyond = at(33388, 31414, 14),
	-- What sends the enthralled demons, and the sparks along the walls.
	monsters = {
		{ "Void", at = at(33391, 31461, 14) },
		{ "Electric Sparks", at = {
			at(33379, 31468, 14), at(33405, 31468, 14), at(33405, 31478, 14), at(33379, 31478, 14),
			at(33379, 31484, 14), at(33387, 31485, 14), at(33405, 31484, 14), at(33397, 31485, 14),
		} },
	},
	began = function(room, fight)
		mend_crystals()
		fight.stage, fight.broken, fight.fed = ASCENDING, 0, {}
		for index = 1, #CRYSTALS do
			fight.fed[index] = 0
		end
		for _, place in ipairs(room.region:places(INVADERS)) do
			invade(room, place)
		end
	end,
	ended = mend_crystals,
})

on.step_in({
	type = VORTEX,
	run = function(step)
		local essence, fight = step.creature, ferumbras.fight
		if not fight or fight.stage ~= SPLINTER or essence:is_player() or essence:name() ~= ESSENCE then
			return
		end
		essence:vanish()
		world.effect(step.position, "poff")
		fight.essences = fight.essences - 1
		if fight.essences == 0 then
			destabilize(ferumbras)
		end
	end,
})
