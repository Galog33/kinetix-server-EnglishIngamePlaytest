-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Gravedigger of Drefia: a skeleton who wants to live again sends one to
-- gather his parts, hallow five altars and find five pieces of a scroll. What
-- step means what is told in the NPC, Omrabas.
local drefia = include("quests/drefia")
local tools = include("tools/quests")

local MINUTE = 60 * 1000
local at = world.position

local function go(player, to, effect)
	player:teleport(to)
	world.effect(player:position(), effect or "teleport")
end

------------------------------------------------- rooms for one player at a time

-- Portals to a room that belongs to one player for five minutes.
local STAYS, TAKEN = 5, "Someone is in there already. Come back in a few minutes."
local function chamber(given)
	local region = world.region({ areas = given.areas })
	local leaving
	local function empty()
		leaving = nil
		for _, player in ipairs(region:players()) do
			go(player, given.away, "poff")
		end
	end
	on.step_in({
		action_id = given.entrance,
		run = function(step)
			local player = step.creature
			if not player:is_player() then
				return
			elseif not given.may(player) then
				go(player, given.away, "poff")
			elseif #region:players() > 0 then
				player:message(TAKEN)
				go(player, given.away, "poff")
			else
				if leaving then
					cancel(leaving)
				end
				leaving = after(STAYS * MINUTE, empty)
				go(player, given.to)
				if given.hint then
					player:message(given.hint)
				end
			end
		end,
	})
	on.step_in({
		action_id = given.exit,
		run = function(step)
			if step.creature:is_player() then
				go(step.creature, given.away)
			end
		end,
	})
	return region
end

local function at_steps(from, to)
	return function(player)
		return drefia.between(player, from, to)
	end
end

-- Where his heart is hidden, and the machine for brains.
chamber({
	entrance = 4530, exit = 4531, to = at(32987, 32401, 9), away = at(32988, 32397, 9),
	areas = { { 32969, 32400, 32988, 32433, 9 } }, may = at_steps(5, 5),
})
chamber({
	entrance = 4532, exit = 4533, to = at(33022, 32334, 10), away = at(33022, 32338, 10),
	areas = { { 33016, 32327, 33030, 32335, 10 } }, may = at_steps(8, 8),
})
-- Below the dormitory.
local SERVANT = "Necromancer Servant"
local dormitory = chamber({
	entrance = 4534, exit = 4535, to = at(33015, 32440, 10), away = at(33018, 32437, 10),
	areas = { { 33015, 32435, 33016, 32442, 10 }, { 33004, 32431, 33024, 32440, 11 } }, may = at_steps(55, 56),
	hint = "You should hurry, try not to dwell here any longer than a few minutes.",
})
-- The altar of the last rite.
chamber({
	entrance = 4541, exit = 4542, to = at(33017, 32419, 11), away = at(33018, 32425, 11),
	areas = { { 33011, 32417, 33019, 32423, 11 } }, may = at_steps(74, 74),
})

------------------------------------------------------- things used on the places

-- `rite{ item, on = action id, from, to, ... }`: at one of the steps from
-- `from`, a list or one, an item used on a place brings one to the step `to`.
local rites = {}
local function rite(given)
	local list = rites[given.item]
	if not list then
		list = {}
		rites[given.item] = list
		on.use({
			type = given.item,
			run = function(use)
				local target = use.target
				local mark = target and target:is_item() and target:action_id()
				for _, one in ipairs(list) do
					if mark == one.on and one.may(use.player) then
						return one.run(use) ~= false
					end
				end
				return false
			end,
		})
	end
	list[#list + 1] = {
		on = given.on,
		may = at_steps(given.from, given.till or given.from),
		run = given.run or function(use)
			if given.gives then
				if not use.player:exchange({ item = use.item, gives = { given.gives } }) then
					return
				end
			else
				use.item:remove(1)
			end
			drefia.mark(use.player, given.to)
			if given.text then
				use.player:message(given.text)
			end
		end,
	}
end

-- The heart. The amphoras mend after five minutes, all of them for the next.
local AMPHORA, REMAINS, HEART = 19075, 19076, 19077
-- ASSUMED(15.40): how often it is in the amphora one breaks.
local HEART_IN = 5
on.use({
	action_id = 4630,
	run = function(use)
		local player, amphora = use.player, use.item
		if amphora:type() ~= AMPHORA or not drefia.between(player, 5, 5) then
			return false
		end
		-- With the last one broken it was in there.
		local whole = 0
		for _, place in ipairs({
			at(32969, 32421, 9), at(32970, 32420, 9), at(32975, 32421, 9), at(32974, 32425, 9), at(32977, 32425, 9),
		}) do
			whole = whole + (world.tile(place):item(AMPHORA) and 1 or 0)
		end
		world.effect(amphora:position(), "poff")
		amphora:become(REMAINS)
		amphora:start_fading()
		if whole > 1 and math.random(HEART_IN) > 1 then
			player:say("Keep it trying!")
			return
		end
		drefia.mark(player, 6)
		player:hand(HEART)
		player:say("You've got an amazing heart!")
		world.effect(player:position(), "hearts")
	end,
})

-- The brain: one half on each side of the machine, and a whole one comes out.
local HALF, BRAIN = 9659, 19078
local SIDES, MIDDLE = { at(33020, 32332, 10), at(33025, 32332, 10) }, at(33022, 32332, 10)
on.use({
	action_id = 4631,
	run = function(use)
		if not drefia.between(use.player, 8, 8) then
			return false
		end
		local halves = {}
		for index, side in ipairs(SIDES) do
			halves[index] = world.tile(side):item(HALF)
		end
		if #halves < #SIDES then
			use.player:message("No brains")
			return
		end
		for _, half in ipairs(halves) do
			half:remove(1)
		end
		world.create(BRAIN, 1, MIDDLE)
		world.effect(MIDDLE, "energy hit")
		drefia.mark(use.player, 9)
		use.player:message("<brzzl> <frzzp> <fsssh>")
	end,
})

-- The guts: a snake that still lives.
local FLASK, FULL_FLASK = 19085, 19086
on.use({
	type = FLASK,
	run = function(use)
		local snake = use.target
		if not snake or snake:is_item() or snake:name():lower() ~= "snake" then
			return false
		elseif not drefia.between(use.player, 11, 11) then
			return false
		end
		if use.player:exchange({ item = use.item, gives = { { FULL_FLASK, 1 } } }) then
			snake:vanish()
			drefia.mark(use.player, 12)
			use.player:message("Done! Report back to Omrabas.")
		end
	end,
})

--------------------------------------------------------------- the five altars

-- The first asks for three dragon tears, dug out beside the dragon skulls.
-- ASSUMED(15.40): which of the three texts belongs to which place.
local DRAGON_TEAR = 19084
local TEARS = {
	{ at(33064, 32435, 10), "This one is warm to the touch and burns in a fiery light." },
	{ at(33061, 32428, 10), "It glows in an unearthly orange light." },
	{ at(33065, 32423, 10), "This one shines and shimmers as if still liquid." },
}
local function find(player, type, text)
	player:hand(type)
	player:message(text)
	world.effect(player:position(), "poff")
end

for number, tear in ipairs(TEARS) do
	local taken = "SmallDragonTears" .. number
	tools.want("shovel", {
		position = tear[1],
		run = function(use)
			local player = use.player
			if drefia.has(player, taken) or not drefia.between(player, 14, 14) then
				player:message("You find nothing of interest.")
				return
			end
			drefia.mark(player, taken)
			find(player, DRAGON_TEAR, "You found a dragon tear. " .. tear[2])
		end,
	})
end
rite({
	item = DRAGON_TEAR, on = 4632, from = 14,
	run = function(use)
		if use.player:carries(DRAGON_TEAR) >= #TEARS and use.player:take(DRAGON_TEAR, #TEARS) then
			drefia.mark(use.player, 15)
			use.player:message("The dragon tears glow and disappear. The old powers are appeased.")
		end
	end,
})

-- The second wants a bone that was hallowed in the Gardens of Night.
for bone, hallowed in pairs({ [19090] = 19089, [19091] = 19088 }) do
	rite({ item = bone, on = 4633, from = 17, to = 19, gives = { hallowed, 1 } })
	rite({
		item = hallowed, on = 4634, from = 19, to = 20,
		text = "The flames roar and eat the bone hungrily. The Dark Lord is satisfied with your gift",
	})
end

-- Altars with several stones, each of which asks for the same.
local function stones(given)
	rite({
		item = given.item, on = given.on, from = given.from,
		run = function(use)
			local player, place = use.player, use.target:position()
			local number
			for index, stone in ipairs(given.stones) do
				number = place:distance(stone) <= 1 and index or number
			end
			local new, all = false, false
			if number then
				new, all = drefia.each(player, given.name, number, #given.stones)
			end
			if not new then
				return false
			end
			-- Only one pile of ashes serves both stones.
			if all or not given.keeps then
				use.item:remove(1)
			end
			player:message(given.text)
			if all then
				drefia.mark(player, given.to)
			end
		end,
	})
end

-- The third: blood on each of four stones, and then the gong.
stones({
	item = 18928, on = 4635, from = 23, to = 24, name = "blood",
	stones = { at(32996, 32417, 11), at(33000, 32417, 11), at(32996, 32426, 11), at(33000, 32426, 11) },
	text = "You crash the vial and spill the blood tincture. This altar is anointed.",
})
on.use({
	action_id = 4636,
	run = function(use)
		if not drefia.between(use.player, 24, 24) then
			return false
		end
		drefia.mark(use.player, 25)
		use.player:message("<BOOOOOOOONGGGGGG> A slow throbbing, like blood pulsing, runs through the floor.")
		world.effect(use.item:position(), "green sound")
	end,
})

-- The fourth: ashes of magic chalk, for two stones.
local CHALK, ASHES, HEARTH = 18930, 19129, at(32983, 32376, 11)
rite({
	item = CHALK, on = 4637, from = 27, till = 28,
	run = function(use)
		-- Who has lost the ashes burns another piece.
		if use.player:carries(ASHES) > 0 then
			return false
		end
		use.item:remove(1)
		world.create(ASHES, 1, HEARTH)
		drefia.mark(use.player, 28)
		use.player:message("The flame wavers as it engulfs the chalk. Strange ashes appear beside it.")
	end,
})
stones({
	item = ASHES, on = 4638, from = 28, to = 29, name = "ashes", keeps = true,
	stones = { at(32993, 32401, 11), at(32993, 32406, 11) },
	text = "The ashes swirl with a life of their own, mixing with the sparks of the altar.",
})

-- The fifth: three candles, hidden below a trapdoor of the lich caves.
local PARCHMENT, CANDLE = 19132, 18931
rite({
	item = 19166, on = 4639, from = 31, till = 32,
	run = function(use)
		use.item:remove(1)
		go(use.player, at(33071, 32442, 12), "poff")
		use.player:message("<swoosh> <oomph> <cough, cough>")
	end,
})
rite({
	item = PARCHMENT, on = 4640, from = 31, to = 32, gives = { CANDLE, 3 },
	text = "Reading the parchment, you identify three human tallow candles and pocket them.",
})
for index, text in ipairs({
	"Shadows rise and engulf the candle. The statue flickers in an unearthly light.",
	"The shadows of the statue swallow the candle hungrily.",
	"A shade emerges and snatches the candle from your hands.",
}) do
	local marks = { "Mission32a", "Mission32b", 33 }
	rite({
		item = CANDLE, on = 4640 + index, from = 32,
		run = function(use)
			local player = use.player
			if drefia.has(player, marks[index]) or index > 1 and not drefia.has(player, marks[index - 1]) then
				return false
			end
			use.item:remove(1)
			drefia.mark(player, marks[index])
			player:message(text)
		end,
	})
end

--------------------------------------------------------- the pieces of the scroll

local FRAGMENT = 18933

-- The first: two samples of blood for Tomruk, and his experiment.
local EMPTY_VIAL, RUBY_VIAL, TAINTED_VIAL, ESSENCE = 19100, 19101, 19102, 19133
for index, sample in ipairs({
	{ on = 4644, vial = RUBY_VIAL, text = "The blood in the vial is of a deep, ruby red." },
	{ on = 4645, vial = TAINTED_VIAL, text = "The blood in the vial is of a strange colour, as if tainted." },
}) do
	rite({
		item = EMPTY_VIAL, on = sample.on, from = 36,
		run = function(use)
			local player = use.player
			if player:carries(sample.vial) > 0 then
				return false
			elseif player:exchange({ item = use.item, gives = { { sample.vial, 1 } } }) then
				player:message(sample.text)
				if select(2, drefia.each(player, "samples", index, 2)) then
					drefia.mark(player, 37)
				end
			end
		end,
	})
end
for index = 1, 4 do
	rite({
		item = ESSENCE, on = 4645 + index, from = 38,
		run = function(use)
			local new, all = drefia.each(use.player, "pagodas", index, 4)
			if not new then
				return false
			end
			use.player:message("<sizzle> <fizz>")
			world.effect(use.target:position(), "energy hit")
			if all then
				use.item:remove(1)
				drefia.mark(use.player, 39)
			end
		end,
	})
end
on.use({
	action_id = 4650,
	run = function(use)
		if not drefia.between(use.player, 39, 39) then
			return false
		end
		drefia.mark(use.player, 40)
		use.player:message("<sizzle> <fizz>")
		world.effect(use.player:position(), "energy hit")
	end,
})

-- The second: three graves know what Oblivion wants to hear.
-- ASSUMED(15.40): which grave tells which name.
for index, text in ipairs({
	"The words seem to breathe, stangely. One word stays in your mind: bronze",
	"The words seem to glow slightly. A name fixes in your mind: Takesha Antishu",
	"The words seem to flutter. One word stays in your mind: floating",
}) do
	on.use({
		action_id = 4650 + index,
		run = function(use)
			if not drefia.between(use.player, 45, 48) then
				return false
			end
			drefia.mark(use.player, drefia.GRAVES[index])
			use.player:message(text)
			world.effect(use.player:position(), "energy hit")
		end,
	})
end
tools.want("shovel", {
	action_id = 4654, -- beside the grave of Akab
	run = function(use)
		if not drefia.between(use.player, 49, 49) then
			return false
		end
		drefia.mark(use.player, 50)
		find(use.player, FRAGMENT, "You found a piece of the scroll. You pocket it quickly.")
	end,
})

-- The third: his old room, whose door knows only his key.
local DOOR, INSIDE, OUTSIDE = at(33009, 32392, 10), at(33011, 32392, 10), at(33008, 32392, 10)
rite({
	item = 19173, on = 4661, from = 52, till = 57,
	run = function(use)
		local player = use.player
		local leaves = player:position().x > DOOR.x
		go(player, leaves and OUTSIDE or INSIDE, "poff")
		player:message(leaves and "Get out of my room!" or "An invisible hand pulls you inside.")
	end,
})
on.use({
	action_id = 4662,
	run = function(use)
		if not drefia.between(use.player, 52, 53) then
			return false
		end
		drefia.mark(use.player, 55)
		use.player:message("Somebody left a card. It says: Looking for the scroll? Come find me. Take the stairs next to the students. Dorm.")
		world.effect(use.player:position(), "poff")
	end,
})
-- He has the piece with him.
on.step_in({
	action_id = 4536,
	run = function(step)
		local player = step.creature
		if player:is_player() and drefia.between(player, 55, 56) and #dormitory:monsters(SERVANT) == 0 then
			world.monster(SERVANT, at(33011, 32437, 11))
		end
	end,
})
on.death({
	monster = SERVANT,
	run = function()
		for _, player in ipairs(dormitory:players()) do
			if drefia.between(player, 55, 56) then
				drefia.mark(player, 57)
			end
		end
	end,
})

-- The fourth: the priestess speaks to necromancers, or who looks like one, and
-- wants music for five shrines.
local CAPE, FLUTE = 19148, 18932
-- ASSUMED(15.40): what one looks like, for how long, and how often a tune fails.
local NECROMANCER, LOOKS_FOR, FAILS = 9, 10 * 60, 3
on.use({
	type = CAPE,
	run = function(use)
		if not drefia.between(use.player, 59, 67) then
			return false
		end
		if drefia.between(use.player, 59, 59) then
			drefia.mark(use.player, 60)
		end
		use.player:disguise_as(NECROMANCER, LOOKS_FOR)
		use.player:message("You now look like a Necromancer.")
		world.effect(use.player:position(), "poff")
	end,
})
for index, shrine in ipairs(drefia.SHRINES) do
	rite({
		item = FLUTE, on = 4662 + index, from = 61, till = 66,
		run = function(use)
			local player = use.player
			if drefia.has(player, shrine) then
				player:message("You already played for this shrine.")
			elseif math.random(FAILS) == 1 then
				player:message("That didn't come out right. You should try again.")
			else
				drefia.mark(player, shrine)
				player:message("<screeeech> <squeak> <squeaaaaal>")
				world.effect(use.target:position(), "green sound")
			end
		end,
	})
end
on.use({
	unique_id = 4663,
	run = function(use)
		if not drefia.between(use.player, 67, 67) then
			return false
		end
		drefia.mark(use.player, 68)
		use.player:hand(FRAGMENT)
		use.player:message("You have found an incantation fragment.")
	end,
})

-- The fifth is torn: a copy in the old library tells what is missing.
local TORN, COPY = 19146, 19158
tools.want("shovel", {
	action_id = 4668, -- between three big stones
	run = function(use)
		if use.player:quest("U10_10.TheGravediggerOfDrefia.Mission71") ~= 1 or drefia.has(use.player, 72) then
			return false
		end
		drefia.mark(use.player, 71, 2)
		find(use.player, TORN, "A torn scroll piece emerges. Probably gnawed off by rats.")
	end,
})
on.use({
	action_id = 4669,
	run = function(use)
		local player = use.player
		if not drefia.between(player, 72, 72) or drefia.has(player, "Bookcase") then
			return false
		end
		drefia.mark(player, "Bookcase")
		player:hand(COPY)
		player:say("You have found a crumpled paper.")
	end,
})
for piece, other in pairs({ [TORN] = COPY, [COPY] = TORN }) do
	on.use({
		type = piece,
		run = function(use)
			local target = use.target
			if not target or not target:is_item() or target:type() ~= other then
				return false
			end
			use.player:exchange({ items = { use.item, target }, gives = { { FRAGMENT, 1 } } })
		end,
	})
end

------------------------------------------------------------------- the last rite

local SCROLL, SKULL, ALTAR = 18934, 19160, at(33015, 32418, 11)
on.use({
	type = SCROLL,
	run = function(use)
		local player, target = use.player, use.target
		local skull = world.tile(ALTAR):item(SKULL)
		if not drefia.between(player, 74, 74) or not skull or not target or target:position() ~= ALTAR then
			return false
		end
		skull:remove()
		use.item:remove(1)
		drefia.mark(player, 75)
		player:achieve("Gravedigger")
		player:message("The scroll burns to dust. The magic stutters. Omrabas' soul flees to his old hideaway.")
		world.effect(ALTAR, "fire area")
		world.monster("Chicken", ALTAR)
	end,
})
