-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Concoctions, the prizes of the Tibiadrome. By CipSoft (tibia.com, forum
-- thread 4875377) each works for an hour, or once, and makes its drinker wait
-- 24 hours for the same one; different ones work together.
-- ASSUMED(15.40): the hour counts only in the game, as players tell, and since
-- the update of the winter of 2025 the physical amplification is worth 16 and
-- no longer 8 (TibiaWiki).
local words = include("words")

local KOOLDOWN_AID, STAMINA_EXTENSION = 36723, 36725
local MOST_STAMINA = 42 * 60 -- minutes

-- What works for a while, in percent. An amplification makes monsters that
-- much more sensitive to an element, and a resilience takes that much off it.
local lasting = {
	[36724] = { critical = 5 }, -- strike enhancement
	[36726] = { charms = 5 }, -- charm upgrade
	[36727] = { doubles = "loot" }, -- wealth duplex
	[36728] = { doubles = "kills" }, -- bestiary betterment
	[36729] = { resists = { fire = 8 } },
	[36730] = { resists = { ice = 8 } },
	[36731] = { resists = { earth = 8 } },
	[36732] = { resists = { energy = 8 } },
	[36733] = { resists = { holy = 8 } },
	[36734] = { resists = { death = 8 } },
	[36735] = { resists = { physical = 8 } },
	[36736] = { pierces = { fire = 8 } },
	[36737] = { pierces = { ice = 8 } },
	[36738] = { pierces = { earth = 8 } },
	[36739] = { pierces = { energy = 8 } },
	[36740] = { pierces = { holy = 8 } },
	[36741] = { pierces = { death = 8 } },
	[36742] = { pierces = { physical = 16 } },
}

-- What works once.
local once = {
	[KOOLDOWN_AID] = function(player)
		player:end_spell_waits()
		player:message("Your spells are no longer on cooldown.")
	end,
	[STAMINA_EXTENSION] = function(player)
		player:set_stamina(math.min(MOST_STAMINA, player:stamina() + 60))
		player:message("You have been granted 60 minutes of stamina.")
	end,
}

local function drink(use)
	local player, item = use.player, use.item
	local kind, name = item:type(), item:name()
	local wait = "concoction." .. kind
	local left = player:wait_left(wait)
	if left > 0 then
		player:refuse(("You must wait %s before using %s again."):format(words.time(left), name))
	elseif item:remove(1) then
		player:start_wait(wait, setting("tibiadromeConcoctionCooldown"), { potion = kind })
		if once[kind] then
			return once[kind](player)
		end
		local effect = { item = kind, lasts = setting("tibiadromeConcoctionDuration") }
		for option, value in pairs(lasting[kind]) do
			effect[option] = value
		end
		player:concoct(effect)
		player:message(("You have activated %s. It will last for %s while you are online."):format(name, words.time(effect.lasts)))
	end
end

for _, list in ipairs({ lasting, once }) do
	for kind in pairs(list) do
		on.use({ type = kind, run = drink })
	end
end

on.login(function(player)
	for item in pairs(lasting) do
		local left = player:concoction_left(item)
		if left > 0 then
			player:message(("Your concoction %s is still active for another %s."):format(kind(item, "name"), words.time(left)))
		end
	end
end)
