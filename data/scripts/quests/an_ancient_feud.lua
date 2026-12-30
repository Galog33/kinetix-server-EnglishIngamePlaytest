-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- An ancient feud: the lairs of the werehyaenas, the dinner of Rhargu, the bone
-- shrine and the sanctum of the lions. How far one is, is in
-- `lib/quests/grimvale.lua`; the four beasts are in `scripts/fights/grimvale.lua`.
local quests, places, hunts = include("tools/quests"), include("quests/places"), include("quests/hunts")
local grimvale, passages = include("quests/grimvale"), include("quests/passages")
local at, feud, stage = world.position, grimvale.the_feud, grimvale.feud

------------------------------------------------------------- the three sites

local PAGODA, PAGODA_AT = 34227, at(33205, 32432, 10)

on.startup(function() places.put(PAGODA, PAGODA_AT) end)

local function around(x0, y0, x1, y1, z)
	local all = {}
	for x = x0, x1 do
		for y = y0, y1 do
			all[#all + 1] = at(x, y, z)
		end
	end
	return all
end

-- ASSUMED(15.40): the words of all three.
local SITES = {
	{ around(33142, 32422, 33157, 32440, 11), "A pool full of blood. The hyaenas must have brought many victims here." },
	{ around(33189, 32446, 33194, 32451, 11), "Skulls are heaped up on a pile of stones. This looks like a shrine of the undead." },
	{ around(33203, 32430, 33207, 32434, 10), "This pagoda is stained with blood. Somebody must have been sacrificed here." },
}

for number, site in ipairs(SITES) do
	on.step_in({
		position = site[1],
		run = function(step)
			local player = step.creature
			if not player:is_player() or feud.at(player) ~= stage.SITES or grimvale.has(player, "Sites", number) then
				return
			end
			if grimvale.add(player, "Sites", number, #SITES) then
				grimvale.set(player, "Feud", stage.ASK_SKULL)
			end
			player:message(site[2])
		end,
	})
end

-- Those killed before Domizian asked for it count too.
hunts.each({
	monster = { "Werehyaena", "Werehyaena Shaman" },
	run = function(player)
		local at_stage, count = feud.at(player), grimvale.get(player, "Hyaenas")
		if at_stage >= stage.ASK_DOMIZIAN and at_stage <= stage.HUNT and count < grimvale.HYAENAS then
			grimvale.set(player, "Hyaenas", count + 1)
		end
	end,
})

-------------------------------------------------------- the dinner of Rhargu

local HYDRA_EGG, HARD_BOILED = 4839, 33947
local NET, SALT, CAVE_RAT, SALTED = 31489, 33930, 33946, 33916
local CATCHES = 20 -- in a hundred
local DAY = 24 * 60 * 60

quests.use_on(HYDRA_EGG, {
	position = at(33160, 32394, 11), -- a campfire
	run = function(use)
		if use.player:exchange({ item = use.item, gives = { { HARD_BOILED, 1 } } }) then
			world.effect(use.at, "fire attack")
			use.player:message("You boil the hydra egg until it is hard.") -- ASSUMED(15.40): the words
		end
	end,
})

local STUMP, STUMP_AT, MANES = 7957, at(33136, 32353, 5), "grimvale.manes"

on.startup(function() places.put(STUMP, STUMP_AT) end)

-- ASSUMED(15.40): once a day, and the words.
on.use({
	position = STUMP_AT,
	run = function(use)
		local player = use.player
		if player:wait_left(MANES) > 0 then
			return player:message("There is nothing left in the stump.")
		end
		local given, reason = player:give(9691, 5)
		if not given then
			return player:refuse(reason)
		end
		player:start_wait(MANES, DAY)
		player:message("You have found five lion's manes.")
	end,
})

-- ASSUMED(15.40): the words of the net, the salt and the cask.
on.use({
	type = NET,
	run = function(use)
		local rat, player = use.target, use.player
		if not rat or rat:is_item() or rat:is_player() or rat:name() ~= "Cave Rat" then
			return false
		elseif math.random(100) > CATCHES then
			world.effect(rat:position(), "poff")
			return player:message("The rat slips through your net.")
		end
		local given, reason = player:give(CAVE_RAT)
		if not given then
			return player:refuse(reason)
		end
		world.effect(rat:position(), "poff")
		rat:vanish()
		player:message("You caught a cave rat.")
	end,
})

quests.use_on(SALT, {
	type = CAVE_RAT, carried = true,
	run = function(use, rat)
		use.item:remove(1)
		rat:become(SALTED)
		use.player:message("You salt the cave rat.")
	end,
})

quests.use_on(SALTED, {
	type = { grimvale.EMPTY_CASK, unpack(grimvale.CASKS, 1, 4) }, carried = true,
	run = function(use, cask)
		local rats = 1
		for full, kind in ipairs(grimvale.CASKS) do
			if cask:type() == kind then
				rats = full + 1
			end
		end
		use.item:remove(1)
		cask:become(grimvale.CASKS[rats])
		use.player:message(rats == 5 and "The cask is full to the brim." or "You put the salted cave rat into the cask.")
	end,
})

-- What is in the cask of the goblin zombie looks out for a moment.
local ZOMBIE, LOOKS_OUT, FOR = 33948, 34078, 5000

on.use({
	type = ZOMBIE,
	run = function(use)
		local cask = use.item
		cask:become(LOOKS_OUT)
		after(FOR, function()
			if cask:exists() then
				cask:become(ZOMBIE)
			end
		end)
	end,
})

------------------------------------------------------------- the bone shrine

local SHRINE = { at(33191, 32448, 11), at(33192, 32448, 11), at(33191, 32449, 11), at(33192, 32449, 11) }

quests.use_on(grimvale.TORCH, {
	position = SHRINE,
	run = function(use)
		if feud.at(use.player) == stage.BURN then
			grimvale.set(use.player, "Feud", stage.ASK_FOR_HELP)
		end
		use.player:message("You try to burn down the bone shrine but it doesn't catch fire. Maybe holy fire is needed here.")
	end,
})

quests.use_on(grimvale.BLESSED_TORCH, {
	position = SHRINE,
	run = function(use)
		local player = use.player
		if feud.at(player) ~= stage.BLESS or not use.item:remove(1) then
			return false
		end
		grimvale.set(player, "Feud", stage.TELL_BURNT)
		world.effect(use.at, "fire attack")
		player:message("The bone shrine catches fire and you burn it down.")
	end,
})

local FLOWER, PETALS, RIGHT_PLACE = 21389, 34077, at(33097, 32267, 11)

quests.want({ "kitchen_knife", "obsidian_knife", "weapon" }, {
	type = FLOWER, carried = true,
	run = function(use, flower)
		if use.player:exchange({ item = flower, gives = { { PETALS, 1 } } }) then
			use.player:message("You chop the petals of the flower.") -- ASSUMED(15.40): the words
		end
	end,
})

quests.use_on(PETALS, {
	type = grimvale.TORCH, carried = true,
	run = function(use, torch)
		local player = use.player
		if feud.at(player) ~= stage.BLESS or not use.item:remove(1) then
			return false
		elseif player:position() ~= RIGHT_PLACE then
			return player:message("You sprinkle the chopped petals into the flame, but nothing happens. This is not the right place.") -- ASSUMED(15.40): the words
		end
		torch:become(grimvale.BLESSED_TORCH)
		world.effect(player:position(), "holy")
		player:message("You sprinkle the chopped petals into the flame. The torch begins to sparkle.")
	end,
})

------------------------------------------------------ the sanctum of the lions

local RING_FINGER = 9

local function is_worthy(player)
	return grimvale.get(player, grimvale.SHORTCUT) > 0
end

local function wears_the_ring(player)
	local ring = player:worn(RING_FINGER)
	return is_worthy(player) or ring ~= nil and ring:type() == grimvale.LION_RING
end

local STATUE_ABOVE, STATUE_BELOW = at(33137, 32352, 5), at(33116, 32252, 10)
local COLUMN_ABOVE, COLUMN_BELOW = at(33092, 32314, 11), at(33090, 32279, 12)

for _, way in ipairs({
	{ STATUE_ABOVE, at(33117, 32252, 10), may = is_worthy },
	{ STATUE_BELOW, at(33138, 32353, 5), may = is_worthy },
	{ COLUMN_ABOVE, at(33090, 32280, 12), may = wears_the_ring },
	{ COLUMN_BELOW, at(33092, 32315, 11) }, -- nobody stays locked in
}) do
	on.use({
		position = way[1],
		run = function(use)
			if way.may and not way.may(use.player) then
				use.player:message("You are not worthy to travel by the lion's roar.")
				return
			end
			use.player:teleport(way[2])
			world.effect(way[2], "teleport")
		end,
	})
end

local BEASTS = {
	["Katex Blood Tongue"] = 34100, ["Srezz Yellow Eyes"] = 34103, ["Utua Stone Sting"] = 34101, ["Yirkas Blue Scales"] = 34102,
}
local PROOFS = {}

-- ASSUMED(15.40): that who needs them always gets them; others only find them
-- among the loot at times.
for beast, proof in pairs(BEASTS) do
	PROOFS[#PROOFS + 1] = { proof, 1 }
	hunts.each({
		monster = beast,
		run = function(player)
			if feud.at(player) == stage.BOSSES and player:carries(proof) == 0 then
				player:hand(proof)
			end
		end,
	})
end

-- ASSUMED(15.40): the words.
on.use({
	position = at(33116, 32307, 12),
	run = function(use)
		local player, now = use.player, feud.at(use.player)
		if now == stage.STATUE then
			grimvale.set(player, "Feud", stage.BOSSES)
			grimvale.set(player, grimvale.DOORS, 1)
			player:message("The eyes of the lion light up. Four beasts wait in the north. Bring something of each of them and you may see the king.")
		elseif now == stage.BOSSES and player:exchange({ carried = PROOFS }) then
			grimvale.set(player, "Feud", stage.HELIODOR)
			world.effect(player:position(), "holy")
			player:message("You proved yourself worthy. King Heliodor will receive you now.")
		elseif now == stage.BOSSES then
			player:message("The stone lion waits for something of Katex, Srezz, Utua and Yirkas.")
		else
			player:message("The stone lion looks at you.")
		end
	end,
})

-- The mosaic beside the statue leads to that of the king, and back.
passages.open({
	position = around(33120, 32310, 33121, 32311, 12), to = at(33130, 32324, 12),
	may = function(player)
		return feud.at(player) >= stage.HELIODOR, "You are not worthy to see the king."
	end,
})
passages.open({ position = around(33129, 32320, 33130, 32321, 12), to = at(33120, 32314, 12) })
