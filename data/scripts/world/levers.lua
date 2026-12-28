-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Levers that open a way in the cities and caves. Those of a quest are with it.
local places, passages = include("quests/places"), include("quests/passages")
local at = world.position
local LEVER, PULLED = places.LEVER, places.PULLED

local function is_lever(item)
	return item:type() == LEVER or item:type() == PULLED
end

---------------------------------------------------- Kazordoon: the great stone

local ROOM = at(32604, 31906, 3)
local parts = {
	{ 1787, at(32604, 31904, 3) }, { 1788, at(32605, 31904, 3) },
	{ 1789, at(32604, 31905, 3) }, { 1790, at(32605, 31905, 3) },
}

on.use({
	position = at(32604, 31908, 3),
	run = function(use)
		if not is_lever(use.item) then
			return false
		end
		local opens = use.item:type() == LEVER
		for _, part in ipairs(parts) do
			if opens then
				places.take(part[1], part[2])
			else
				places.clear(part[2], ROOM)
				places.put(part[1], part[2])
			end
		end
		use.item:become(opens and PULLED or LEVER)
	end,
})

------------------------------------------------------ Kazordoon: the trap door

local TRAP, CLOSED, OPEN = at(32605, 31902, 4), 416, 369

on.use({
	position = at(32603, 31901, 4),
	run = function(use)
		if not is_lever(use.item) then
			return false
		end
		if places.change(CLOSED, OPEN, TRAP) then
			places.clear(TRAP, TRAP:offset(0, 0, 1)) -- everything on it falls
		else
			places.change(OPEN, CLOSED, TRAP)
		end
		use.item:become(use.item:type() == LEVER and PULLED or LEVER)
	end,
})

----------------------------------------------- Rookgaard: the bridge in the sewer

local BRIDGE, BANK, FAR_BANK = 5770, at(32102, 32205, 8), at(32103, 32205, 8)
local sewer_levers = { at(32098, 32204, 8), at(32104, 32204, 8) }
local water = {
	{ at = at(32099, 32205, 8), ground = 352, border = 4634 },
	{ at = at(32100, 32205, 8), ground = 4611 },
	{ at = at(32101, 32205, 8), ground = 352, border = 4636 },
}

on.use({
	position = sewer_levers,
	run = function(use)
		if not is_lever(use.item) then
			return false
		end
		local comes = use.item:type() == LEVER
		for _, lever in ipairs(sewer_levers) do
			places.change(comes and LEVER or PULLED, comes and PULLED or LEVER, lever)
		end
		for _, part in ipairs(water) do
			if comes then
				if part.border then
					places.take(part.border, part.at)
				end
				places.change(part.ground, BRIDGE, part.at)
			else
				-- Monsters do not land where the players do.
				for _, creature in ipairs(world.tile(part.at):creatures()) do
					creature:teleport(creature:is_player() and BANK or FAR_BANK)
				end
				places.clear(part.at, BANK)
				places.change(BRIDGE, part.ground, part.at)
				if part.border then
					places.put(part.border, part.at)
				end
			end
		end
	end,
})

------------------------------------------- Rookgaard: the bear room and the katana

places.gate({ lever = at(32148, 32105, 11), kind = 1791, at = at(32145, 32101, 11), aside = at(32145, 32102, 11) })

local KATANA_LEVER, KATANA_DOOR, SHUT, AJAR = at(32182, 32145, 11), at(32177, 32148, 11), 5107, 5108

local function shut_katana_door()
	places.clear(KATANA_DOOR, at(32178, 32148, 11))
	places.change(AJAR, SHUT, KATANA_DOOR)
	places.change(PULLED, LEVER, KATANA_LEVER)
end

on.use({
	position = KATANA_LEVER,
	run = function(use)
		if use.item:type() == PULLED then
			shut_katana_door()
		elseif use.item:type() == LEVER then
			places.change(SHUT, AJAR, KATANA_DOOR)
			use.item:become(PULLED)
		else
			return false
		end
	end,
})

on.use({
	position = KATANA_DOOR,
	run = function(use)
		if use.item:type() == AJAR then
			shut_katana_door()
		elseif use.item:type() == SHUT then
			use.player:message("It is locked.", "look")
		else
			return false
		end
	end,
})

------------------------------------------------------------- the Dark Cathedral

-- The portal works while all six are pulled; each goes back by itself.
-- ASSUMED(15.40): after how long; players only tell that there is a limit.
local STAYS = 10 * 60 -- seconds
local cathedral = {
	at(32645, 32465, 9), at(32647, 32483, 9), at(32619, 32523, 9),
	at(32610, 32523, 9), at(32583, 32482, 9), at(32584, 32465, 9),
}

on.use({
	position = cathedral,
	run = function(use)
		if use.item:type() == PULLED then
			use.player:say("It doesn't move.")
		elseif use.item:type() == LEVER then
			places.turn_for(use.item, PULLED, STAYS)
		else
			return false
		end
	end,
})

passages.open({
	position = at(32615, 32484, 9), to = at(32615, 32485, 10),
	may = function()
		for _, lever in ipairs(cathedral) do
			if not places.find(PULLED, lever) then
				return false
			end
		end
		return true
	end,
})
passages.open({ position = at(32615, 32484, 10), to = at(32615, 32482, 9) })
