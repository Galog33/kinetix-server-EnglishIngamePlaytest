-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Spells that bring creatures to the side of the player, or turn it into
-- something else. How to write one: scripts/spells/README.md.

local MOST_SUMMONS = 2
local STAFF = 5 -- rank from which no rule about monsters counts

spell("Summon Creature", {
	id = 9, words = "utevo res", group = "support",
	vocations = { "druid", "sorcerer" }, level = 25, mana = 0, -- it takes what the monster asks for
	cooldown = 2,
	aim = "self", text = true, hostile = true,
	effect = "blue magic",
	cast = function(cast)
		local player, name = cast.player, cast.text or ""
		local cost = world.monster_fact(name, "mana")
		if not cost then
			return cast:refuse("Sorry, not possible.")
		elseif player:rank() < STAFF then
			if not world.monster_fact(name, "summonable") then
				return cast:refuse("Sorry, not possible.")
			elseif #player:summons() >= MOST_SUMMONS then
				return cast:refuse("You cannot summon more creatures.")
			elseif player:mana() < cost then
				return cast:refuse("You do not have enough mana.")
			end
		end
		local summon = player:summon(name)
		if not summon then
			return cast:refuse("There is not enough room.")
		end
		player:pay_mana(math.min(cost, player:mana()))
		world.effect(summon:position(), "teleport")
	end,
})

spell("Creature Illusion", {
	id = 38, words = "utevo res ina", group = "support",
	vocations = { "druid", "sorcerer" }, level = 23, mana = 100,
	cooldown = 2,
	aim = "self", text = true,
	effect = "red magic",
	cast = function(cast)
		local player, name = cast.player, cast.text or ""
		if player:swims() then
			return cast:refuse("Sorry, not possible.")
		elseif not world.monster_fact(name, "name") then
			return cast:refuse("Creature does not exist.")
		elseif player:rank() < STAFF and not world.monster_fact(name, "illusionable") then
			return cast:refuse("Sorry, not possible.")
		end
		player:disguise(name, 180)
	end,
})

-- Familiars: each stays for half of the time in settings.toml, and the next one
-- comes only after all of it.
local familiars = include("familiars")

local function call_familiar(cast, id)
	local player = cast.player
	if #player:summons() > 0 and player:rank() < STAFF then
		return cast:refuse("You can't have other summons.")
	elseif not familiars.of(player) then
		return cast:refuse("Sorry, not possible.")
	end
	local minutes = setting("familiarTime") / 2
	if not familiars.call(player, minutes * 60) then
		return cast:refuse("There is not enough room.")
	end
	local sooner = player:is_premium() and math.min(setting("premiumFamiliarCooldownReduction"), minutes) or 0
	player:wait_for_spell(id, (minutes * 2 - sooner) * 60 / setting("rateSpellCooldown"))
	return true
end

local function familiar(name, id, words, vocation, mana)
	spell(name, {
		id = id, words = words, group = "support",
		vocations = { vocation }, level = 200, mana = mana, premium = true,
		cooldown = 0,
		aim = "self",
		cast = function(cast)
			return call_familiar(cast, id)
		end,
	})
end

familiar("Summon Knight Familiar", 194, "utevo gran res eq", "knight", 1000)
familiar("Summon Paladin Familiar", 195, "utevo gran res sac", "paladin", 2000)
familiar("Summon Sorcerer Familiar", 196, "utevo gran res ven", "sorcerer", 3000)
familiar("Summon Druid Familiar", 197, "utevo gran res dru", "druid", 3000)
familiar("Summon Monk Familiar", 282, "utevo gran res tio", "monk", 1500)

-- Avatars, the last lesson of the Wheel of Destiny. What they give is there.
local function avatar(name, id, words, vocation, mana, look)
	spell(name, {
		id = id, words = words, group = "support",
		vocations = { vocation }, level = 0, mana = mana, premium = true, learned = true,
		cooldown = 7200,
		aim = "self", text = true,
		effect = "avatar",
		cast = function(cast)
			cast.player:become_avatar(look, 15)
		end,
	})
end

avatar("Avatar of Steel", 264, "uteta res eq", "knight", 800, 1593)
avatar("Avatar of Light", 265, "uteta res sac", "paladin", 1500, 1594)
avatar("Avatar of Storm", 266, "uteta res ven", "sorcerer", 2200, 1595)
avatar("Avatar of Nature", 267, "uteta res dru", "druid", 2200, 1596)
avatar("Avatar of Balance", 283, "uteta res tio", "monk", 1200, 1823)
