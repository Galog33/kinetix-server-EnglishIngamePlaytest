-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Items that give an outfit or an addon: 1 the first, 2 the second.
local items = include("items")

local PREMIUM = "You need a premium account."

local parts = {
	[16252] = { outfit = "Soil Guardian", effect = "green rings" },
	[16253] = { outfit = "Soil Guardian", addon = 1, effect = "green rings", achievement = "Funghitastic" },
	[16254] = { outfit = "Soil Guardian", addon = 2, effect = "green rings", achievement = "Funghitastic" },

	[16255] = { outfit = "Crystal Warlord", effect = "giant ice" },
	[16256] = { outfit = "Crystal Warlord", addon = 1, effect = "giant ice", achievement = "Crystal Clear" },
	[16257] = { outfit = "Crystal Warlord", addon = 2, effect = "giant ice", achievement = "Crystal Clear" },

	[27655] = { outfit = "Makeshift Warrior", text = "By using the plan you knock together a makeshift armour out of wooden planks, rusty nails and leather rags." },
	[27657] = { outfit = "Makeshift Warrior", addon = 1, achievement = "Cobbled and Patched", text = "You use the wooden planks to knock up a makeshift shield and weapon." },
	[27656] = { outfit = "Makeshift Warrior", addon = 2, achievement = "Cobbled and Patched", text = "You use the tinged pot as a makeshift helmet." },

	[31738] = { outfit = "Hand of the Inquisition", addon = 1, effect = "holy area", achievement = "Inquisition's Arm" },
	[31737] = { outfit = "Hand of the Inquisition", addon = 2, effect = "holy area", achievement = "Inquisition's Arm" },

	[32630] = { outfit = "Poltergeist", addon = 1, effect = "blue ghost", achievement = "Mainstreet Nightmare", says = "The spooky hood is yours!" },
	[32631] = { outfit = "Poltergeist", addon = 2, effect = "blue ghost", achievement = "Mainstreet Nightmare", says = "You can use the ghost claw now!" },

	[34075] = { outfit = "Revenant", addon = 1, effect = "holy area", achievement = "Unleash the Beast", says = "Now the beast is unleashed!" },
	[34076] = { outfit = "Revenant", addon = 2, effect = "holy area", achievement = "Unleash the Beast", says = "Wild power flows though your body!" },

	[35595] = { outfit = "Rascoohan", addon = 1, achievement = "Honorary Rascoohan", says = "You feel a bit more raccoonish." },
	[35695] = { outfit = "Rascoohan", addon = 2, achievement = "Honorary Rascoohan", says = "Hmmm, trash cans!!" },

	[39544] = { outfit = "Fire-Fighter", addon = 1, achievement = "Friendly Fire", says = "You feel like fighting a fire!" },
	[39545] = { outfit = "Fire-Fighter", addon = 2, achievement = "Friendly Fire", says = "The flame engulfs you!" },

	[50067] = { outfit = "Fiend Slayer", effect = "bite" },
	[50060] = { outfit = "Fiend Slayer", addon = 1, effect = "bite", achievement = "Fiend Slayer" },
	[50061] = { outfit = "Fiend Slayer", addon = 2, effect = "bite", achievement = "Fiend Slayer" },

	[12787] = { outfit = "Afflicted", addon = 1, effect = "poff", counts = { "Beak Doctor", 2 }, says = "You gained a plague bell for your outfit." },
	[12786] = { outfit = "Afflicted", addon = 2, effect = "poff", counts = { "Beak Doctor", 2 }, says = "You gained a plague mask for your outfit." },
}

on.use({
	type = items.types(parts),
	run = function(use)
		local player, part = use.player, parts[use.item:type()]
		if not player:is_premium() then
			return player:refuse(PREMIUM)
		elseif part.addon and not player:has_outfit(part.outfit) then
			return player:refuse("You need the outfit for this part.")
		elseif player:has_outfit(part.outfit, part.addon) then
			return player:refuse("You already own this outfit part.")
		elseif not use.item:remove(1) then
			return
		end
		player:give_outfit(part.outfit, part.addon)
		world.effect(player:position(), part.effect or "gift")
		if part.says then
			player:say(part.says)
		end
		if part.text then
			player:message(part.text)
		end
		if part.counts then
			player:count_toward(part.counts[1], part.counts[2])
		end
		if part.achievement and player:has_outfit(part.outfit, 3) then
			player:achieve(part.achievement)
		end
	end,
})

-- The pieces of the plague outfit, all at once.
local plague = { 12551, 12552, 12553, 12554, 12555, 12556 }

on.use({
	type = plague,
	run = function(use)
		local player = use.player
		if not player:is_premium() then
			return player:refuse(PREMIUM)
		elseif player:has_outfit("Afflicted") then
			return player:refuse("You already own this outfit part.")
		end
		local pieces = {}
		for index, type in ipairs(plague) do
			pieces[index] = { type, 1 }
		end
		if not player:exchange({ carried = pieces }) then
			return player:refuse("You need the other parts of the outfit too.")
		end
		player:give_outfit("Afflicted")
		player:say("You have restored an outfit.")
		world.effect(player:position(), "poff")
	end,
})
