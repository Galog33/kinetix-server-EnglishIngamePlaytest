-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Gems put power into a few things for a while. Weapons, arrows and gems
-- themselves have not been enchanted since the summer update of 2017.
local quests = include("tools/quests")

local RUBY, SMALL_RUBY = 676, 3030
local SAPPHIRE, EMERALD, AMETHYST = 675, 677, 678
local RED, GREEN = 14, 15

-- ASSUMED(15.40): the effects, which are those of Canary.
local HELMET = { into = 3230, effect = RED, achievement = "Hidden Powers" }
local function statue(charged)
	return { into = charged, effect = GREEN, achievement = "I Like it Fancy" }
end

local RAINBOW_SHIELD, HELMET_OF_THE_ANCIENTS = 8077, 3229
-- What each gem does to each thing.
local powers = {
	[RUBY] = {
		[RAINBOW_SHIELD] = { into = 8078, effect = RED },
		[9020] = { into = 9019, effect = RED }, -- worn firewalker boots
	},
	[SAPPHIRE] = { [RAINBOW_SHIELD] = { into = 8079, effect = RED } },
	[AMETHYST] = { [RAINBOW_SHIELD] = { into = 8080, effect = RED } },
	[EMERALD] = {
		[RAINBOW_SHIELD] = { into = 8081, effect = RED },
		[9035] = statue(9034),
		[9040] = statue(9039),
	},
	[SMALL_RUBY] = { [HELMET_OF_THE_ANCIENTS] = HELMET },
}

local function empower(player, gem, thing, power)
	if not thing:become(power.into) then
		return false
	end
	gem:remove(1)
	if power.achievement then
		player:count_toward(power.achievement, 1)
	end
	world.effect(thing:position() or player:position(), power.effect)
	return true
end

on.use({
	type = { RUBY, SAPPHIRE, EMERALD, AMETHYST, SMALL_RUBY, 3029, 3032, 3033 },
	run = function(use)
		if quests.serve("gem", use) then
			return true
		end
		local target = use.target
		local known = powers[use.item:type()]
		local power = known and target and target:is_item() and known[target:type()]
		if power then
			return empower(use.player, use.item, target, power)
		end
		-- Lion's Rock and Kilmaresh are still in the older scripts.
		return use.older()
	end,
})

-- The client also lets players use the helmet on the ruby.
on.use({
	type = HELMET_OF_THE_ANCIENTS,
	run = function(use)
		local gem = use.target
		if not gem or not gem:is_item() or gem:type() ~= SMALL_RUBY then
			return false
		end
		return empower(use.player, gem, use.item, HELMET)
	end,
})
