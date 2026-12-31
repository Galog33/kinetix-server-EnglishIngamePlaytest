-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Traps of the floor. Nothing happens in a protection zone.
--
--   into      what it turns into as it closes
--   harm      { least, most }, before the armor
--   opens     seconds until it opens again by itself
--   element   of the harm; physical if left out
--   spares    "peaceful players", where they do not fight
-- ASSUMED(15.40): the 30 and the time of the jungle maw are of the wiki; what
-- the blades and the spikes do is not told anywhere.
local CLOSED_BEAR, OPEN_BEAR = 3481, 3482
local JUNGLE_MAW, CLOSED_MAW = 3944, 3945
local WOLF_TRAP, WOLF_IN_TRAP = 12368, 12369

local traps = {
	[2145] = { into = 2146, harm = { 50, 100 } },
	[2148] = { harm = { 50, 100 } },
	[OPEN_BEAR] = { into = CLOSED_BEAR, harm = { 30, 30 }, spares = "peaceful players" },
	[JUNGLE_MAW] = { into = CLOSED_MAW, harm = { 30, 30 }, element = "earth", opens = 150 },
}
-- These open again as who stands there leaves.
local reopens = { [2146] = 2145 }

local function close(item, trap)
	local open = item:type()
	item:become(trap.into)
	if trap.opens then
		after(trap.opens * 1000, function()
			if item:exists() and item:type() == trap.into then
				item:become(open)
			end
		end)
	end
end

-- Someone who sees an open one can close it by hand.
on.use({
	type = OPEN_BEAR,
	run = function(use)
		use.item:become(CLOSED_BEAR)
		world.effect(use.item:position(), "poff")
	end,
})

local function keys(list)
	local found = {}
	for kind in pairs(list) do
		found[#found + 1] = kind
	end
	return found
end

local function is_spared(creature, trap)
	return trap.spares == "peaceful players" and creature:is_player() and world.realm() == "optional-pvp"
end

on.step_in({
	type = keys(traps),
	run = function(step)
		local trap, tile = traps[step.item:type()], world.tile(step.position)
		if not trap or tile:is_protected() or is_spared(step.creature, trap) then
			return
		end
		-- Several bear traps on the same tile are in the way of each other.
		local bears = 0
		for _, kind in ipairs(tile:types()) do
			bears = bears + (kind == OPEN_BEAR and 1 or 0)
		end
		if bears > 1 then
			return
		end
		if trap.into then
			close(step.item, trap)
		end
		step.creature:wound({ element = trap.element, from = trap.harm[1], to = trap.harm[2] })
	end,
})

on.step_out({
	type = keys(reopens),
	run = function(step)
		if not world.tile(step.position):is_protected() then
			step.item:become(reopens[step.item:type()])
		end
	end,
})

-- Something thrown on a jungle maw closes it too.
on.laid({
	type = JUNGLE_MAW,
	run = function(event)
		close(event.item, traps[JUNGLE_MAW])
	end,
})

-- One taken from the ground closes.
on.lifted({
	type = OPEN_BEAR,
	run = function(event)
		local now = event.moved:position()
		if now and now ~= event.position then
			event.moved:become(CLOSED_BEAR)
			world.effect(now, "poff")
		end
	end,
})

-- Only starving wolves fall for it.
on.step_in({
	type = WOLF_TRAP,
	run = function(step)
		if step.creature:name() == "Starving Wolf" and not world.tile(step.position):is_protected() then
			world.effect(step.position, "stun")
			step.creature:vanish()
			world.create(WOLF_IN_TRAP, 1, step.position)
		end
	end,
})
