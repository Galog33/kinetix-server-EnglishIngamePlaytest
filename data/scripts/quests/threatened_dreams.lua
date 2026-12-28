-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Threatened Dreams: what the fae ask for, at the camp of the poachers, on
-- Ulderek's Rock, along the way to Darashia and on Feyrist. The numbers are in
-- `lib/quests/threatened_dreams.lua`, Kroazur in `scripts/fights/kroazur.lua`.
local dreams, instruments = include("quests/threatened_dreams"), include("items/instruments")
local places, hunts = include("quests/places"), include("quests/hunts")
local at = world.position
local animals, intruders, couple = dreams.animals, dreams.intruders, dreams.couple
local MINUTE, HOUR = 60, 3600

------------------------------------------------------------ troubled animals

-- The book with the added story, on the table of the poachers. Who paid Ahmet
-- before he handed over a new one still has the old book.
local tables = { [12648] = true, [12649] = true }
local CAMP = world.region({ areas = { { 32784, 31974, 32790, 31979, 11 } } })

on.use({
	type = { 25235, 25239 },
	run = function(use)
		local player, target = use.player, use.target
		if not (target and target:is_item() and tables[target:type()] and CAMP:contains(use.at)) then
			return false
		end
		if animals.at(player) ~= 2 then
			player:refuse("You are not on that mission.")
			return
		end
		use.item:remove(1)
		animals.set(player, { ["1"] = 3 })
		world.effect(use.at, "blocked hit")
		player:message("You are placing the book on the table, hopefully the poachers will discover it soon.")
	end,
})

on.step_in({
	position = { at(32949, 31811, 7), at(32950, 31811, 7), at(32951, 31811, 7) },
	run = function(step)
		local player = step.creature
		if player:is_player() and animals.at(player) == 6 then
			animals.set(player, { ["1"] = 7 })
			player:message("You discover a sleeping wolf and a gnawed skeleton in this tent. Could it be the one you are searching for?")
		end
	end,
})

include("quests/findings").add({
	position = at(32949, 31810, 7),
	quest = dreams.QUEST .. "Mission01.PoacherNotes",
	may = function(player) return animals.at(player) == 7 end,
	gives = { { 25242, 1 } },
	found = "You have found notes of a poacher.",
	empty = "It is empty.",
})

local WEEPING_STONE = 25237

on.use({
	type = 25238, -- the fur of the whelp
	run = function(use)
		local player, target = use.player, use.target
		if not (target and target:is_item() and target:type() == WEEPING_STONE) or animals.at(player) ~= 8 then
			return false
		end
		use.item:remove(1)
		animals.set(player, { ["1"] = 9 })
		world.effect(use.at, "blocked hit")
		player:message("You place the whelp fur in the stone's mouth and thus lay it to rest.")
	end,
})

-- The feathers that the wind took, by the marks of the map.
for mark, where in pairs({
	[25024] = "on the grass near the wheat", -- Edron
	[25025] = "in the dustbin", -- east in Darashia
	[25026] = "entangled in the cactus stings", -- the others north of it
	[25027] = "beneath the dragon skull",
	[25028] = "under the dead tree",
}) do
	local taken = "Feathers" .. (mark - 25023)
	on.step_in({
		action_id = mark,
		run = function(step)
			local player = step.creature
			if not player:is_player() or animals.at(player) ~= 13 or animals.get(player, taken) >= 1 then
				return
			end
			local given, reason = player:give(25244, 1)
			if not given then
				player:refuse(reason)
				return
			end
			local count = animals.get(player, "FeathersCount") + 1
			animals.set(player, { [taken] = 1, FeathersCount = count })
			world.effect(player:position(), "poff")
			if count < dreams.FEATHERS then
				player:message(("You found some beautiful swan feathers %s."):format(where))
			else
				animals.set(player, { ["1"] = 14 })
				player:message(("You found some more feathers %s. Now you should have enough for an entire cloak."):format(where))
			end
		end,
	})
end

---------------------------------------------------------- nightmare intruders

local counters = { ["enfeebled silencer"] = "EnfeebledCount", ["weakened frazzlemaw"] = "FrazzlemawsCount" }

hunts.each({
	monster = { "Enfeebled Silencer", "Weakened Frazzlemaw", "Kroazur" },
	party = true,
	run = function(player, event)
		if intruders.at(player) ~= 1 then
			return
		end
		local counter = counters[event.creature:name():lower()]
		if counter then
			intruders.set(player, { [counter] = intruders.get(player, counter) + 1 })
		else
			intruders.set(player, { KroazurKill = 1 })
		end
	end,
})

local CAPTIVE, FREE = 25796, 25797
local FREEDOM = MINUTE -- ASSUMED(15.40): told by players (TibiaWiki)

for number, cage in ipairs({
	at(33576, 32185, 8), at(33621, 32214, 8), at(33559, 32203, 9), at(33505, 32286, 8), at(33440, 32217, 8),
}) do
	local freed = "Fairy0" .. number
	on.use({
		position = cage,
		run = function(use)
			local player = use.player
			if use.item:type() ~= CAPTIVE or intruders.at(player) ~= 3 then
				return false
			end
			world.effect(cage, "purple smoke")
			player:message("My tainted siblings locked me up in the dark far too long. Now I'm finally free! Thank you, mortal being!")
			if intruders.get(player, freed) < 1 then
				places.turn_for(use.item, FREE, FREEDOM)
				world.effect(cage, "green magic")
				intruders.set(player, { [freed] = 1, FairiesCounter = intruders.get(player, "FairiesCounter") + 1 })
			end
		end,
	})
end

-- Fills a vessel in its place; for good for whoever saved Feyrist.
local function fill(use, light)
	local player = use.player
	local stage = intruders.at(player)
	local into = stage == 6 and light.full or stage == 8 and light.worn
	if not into or world.is_night() ~= light.by_night or not light.region:contains(player:position()) then
		player:message(light.nothing)
		return
	end
	use.item:become(into)
	player:message(light.filled)
	local x1, y1, x2, y2, z = unpack(light.area)
	for x = x1, x2 do
		for y = y1, y2 do
			local here = at(x, y, z)
			if world.tile(here) then
				world.effect(here, light.effect)
			end
		end
	end
end

local function pour(use, light)
	local player = use.player
	if world.is_night() ~= light.by_night then
		player:message(light.too_early)
		return
	end
	for number, source in ipairs(light.sources) do
		if use.at == source and intruders.at(player) == 7 and intruders.get(player, light.mark .. number) < 1 then
			intruders.set(player, { [light.mark .. number] = 1 })
			world.effect(player:position(), light.effect)
			if dreams.sources_left(player, light) > 0 then
				player:message(light.infused .. "The barrier strengthens.")
			else
				use.item:become(light.empty)
				player:message(light.infused .. light.last)
			end
			return
		end
	end
	return false
end

for _, light in ipairs(dreams.lights) do
	light.region = world.region({ areas = { light.area } })
	on.use({ type = light.empty, run = function(use) return fill(use, light) end })
	on.use({ type = light.full, run = function(use) return pour(use, light) end })
end

----------------------------------------------------------- an unlikely couple

local PANPIPES, NOTES = 2953, 25782
local FOUNTAIN = world.region({ areas = { { 33539, 32244, 33543, 32248, 7 } } })

-- Whatever comes of it, the tune is heard as anywhere else.
on.use({
	type = PANPIPES,
	run = function(use)
		local player = use.player
		local spell = couple.get(player, "UnlikelyCouple")
		if spell >= 2 and FOUNTAIN:contains(player:position()) and player:wait_left("magical-music-notes") == 0 then
			local given, reason = player:give(NOTES, 1)
			if given then
				player:start_wait("magical-music-notes", 20 * HOUR)
				player:message("Mysteriously some colourful music notes fall of the panpipes. - Hurry, they will fade away quickly.")
				if spell == 2 then
					couple.set(player, { UnlikelyCouple = 3 })
				end
			else
				player:refuse(reason)
			end
		end
		instruments.play(player, use.item)
	end,
})

-- ASSUMED(15.40): what the notes do was told by players (TibiaWiki), and each
-- of the four is as likely as the others.
local tunes = {
	function(player) player:hasten({ plus = 100, lasts = 10 * MINUTE }) end,
	function(player) player:heal(math.random(490, 522)) end,
	function(player) player:fill_mana(math.random(229, 270)) end,
	function(player) player:disguise("Faun", 10 * MINUTE) end,
}

on.use({
	type = NOTES,
	run = function(use)
		use.item:remove(1)
		tunes[math.random(#tunes)](use.player)
		world.effect(use.player:position(), "blue sound")
	end,
})

-- The raven herb grows as the night comes and is gone in the morning.
-- ASSUMED(15.40): where, and how long it takes to find another; from Canary.
local BUSH, HERB, FERN = 25783, 5953, at(33497, 32196, 7)

local function tend()
	if world.is_night() then
		if not places.find(BUSH, FERN) and places.put(BUSH, FERN) then
			world.effect(FERN, "big plants")
		end
	elseif places.take(BUSH, FERN) then
		world.effect(FERN, "big plants")
	end
end
on.startup(tend)
on.every(30, tend)

on.use({
	type = BUSH,
	run = function(use)
		local player = use.player
		if player:wait_left("raven-herb") > 0 then
			player:message("The raven herb cannot be collected right now.")
			return
		end
		local given, reason = player:give(HERB, 1)
		if not given then
			player:refuse(reason)
			return
		end
		player:start_wait("raven-herb", 30 * MINUTE)
		player:message("You have found a raven herb.")
	end,
})

------------------------------------------------------- the swan feather cloak

-- Beside the swans of Feyrist, by day, once the barrier holds.
-- ASSUMED(15.40): how many and how often was told by players (TibiaWiki); that
-- they lie around these swans of the map is ours.
local FEATHER, A_HANDFUL, REST = 26181, 5, 20 * HOUR

for number, swan in ipairs({
	at(33494, 32243, 7), at(33495, 32315, 7), at(33458, 32291, 7), at(33464, 32228, 7),
	at(33500, 32191, 7), at(33547, 32222, 7), at(33591, 32196, 7), at(33531, 32254, 7),
}) do
	local around, wait = {}, "swan-feathers-" .. number
	for x = -2, 2 do
		for y = -2, 2 do
			around[#around + 1] = swan:offset(x, y)
		end
	end
	on.step_in({
		position = around,
		run = function(step)
			local player = step.creature
			if not player:is_player() or intruders.at(player) < 8 or world.is_night() or player:wait_left(wait) > 0 then
				return
			end
			local given, reason = player:give(FEATHER, A_HANDFUL)
			if not given then
				player:refuse(reason)
				return
			end
			player:start_wait(wait, REST)
			world.effect(player:position(), "poff")
			player:message("You found some beautiful swan feathers.")
		end,
	})
end
