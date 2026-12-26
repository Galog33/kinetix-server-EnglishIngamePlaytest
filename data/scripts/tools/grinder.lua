-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What quests want ground into dust, one at a time, on a wooden grinder.
local tools, quests = include("tools/common"), include("tools/quests")

local GRINDER = 21573
local POFF, GREEN_SMOKE, BLUE_SPARKS = 3, 169, 199

-- ASSUMED(15.40): the words and the effects; those of the first two come from
-- Canary, which does not know the others.
local dusts = {
	-- The Dream Courts
	[675] = { into = 30004, effect = BLUE_SPARKS, what = "a small enchanted sapphire", made = "fine sapphire dust" },
	-- The Cursed Crystal
	[16122] = { into = 21507, effect = GREEN_SMOKE, what = "a green crystal splinter", made = "a fine pinch of crystal dust" },
	-- Feaster of Souls
	[3114] = { into = 32602, effect = POFF, what = "a skull", made = "fine bone meal" },
	-- Grimvale
	[27444] = { into = 27446, effect = POFF, what = "gold nuggets", made = "fine gold dust" },
	[27445] = { into = 27447, effect = POFF, what = "silver nuggets", made = "fine silver dust" },
}

local function grind(use, grinder)
	local dust = dusts[use.item:type()]
	if not dust or not use.item:remove(1) then
		return false
	end
	use.player:hand(dust.into)
	use.player:message(("You grind %s into %s."):format(dust.what, dust.made))
	world.effect(grinder:position(), dust.effect)
end

-- The gem has other uses, which are in gems.lua.
quests.want("gem", { type = GRINDER, run = grind })

on.use({
	type = { 16122, 3114, 27444, 27445 },
	run = function(use)
		local grinder = tools.item_of(use)
		if not grinder or grinder:type() ~= GRINDER then
			return false
		end
		return grind(use, grinder)
	end,
})
