-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Spells that help everyone of the party who is near. The more there are, the
-- more mana it takes. How to write one: scripts/spells/README.md.
local areas = include("areas")

local RANGE = 36 -- on any floor

local function party_spell(name, given)
	local base, help = given.mana, given.help
	given.help = nil
	given.group, given.premium, given.level = "support", true, 32
	given.cooldown = given.cooldown or 2
	given.aim, given.area, given.effect = "self", areas.circle5, "blue magic"
	given.cast = function(cast)
		local player = cast.player
		local members = {}
		for _, member in ipairs(player:party(RANGE)) do
			if player:may_help(member) then
				members[#members + 1] = member
			end
		end
		if #members < 2 then
			return cast:refuse("No party members in range.")
		end
		local cost = math.ceil(0.9 ^ (#members - 1) * base * #members)
		if player:mana() < cost then
			return cast:refuse("You do not have enough mana.")
		end
		-- The spell itself takes the rest.
		player:pay_mana(cost - base)
		for _, member in ipairs(members) do
			help(member)
		end
	end
	spell(name, given)
end

party_spell("Protect Party", {
	id = 127, words = "utamo mas sio", vocations = { "paladin" }, mana = 90,
	help = function(member)
		member:strengthen({ slot = 2, lasts = 120, plus = { shielding = 3 } })
	end,
})

party_spell("Train Party", {
	id = 126, words = "utito mas sio", vocations = { "knight" }, mana = 60,
	help = function(member)
		member:strengthen({ slot = 1, lasts = 120, plus = { fist = 3, melee = 3, distance = 3 } })
	end,
})

party_spell("Enchant Party", {
	id = 129, words = "utori mas sio", vocations = { "sorcerer" }, mana = 120,
	help = function(member)
		member:strengthen({ slot = 3, lasts = 120, plus = { magic = 1 } })
	end,
})

party_spell("Heal Party", {
	id = 128, words = "utura mas sio", vocations = { "druid" }, mana = 120,
	help = function(member)
		member:regenerate({ slot = 1, health = 20, every = 2, lasts = 120 })
	end,
})

party_spell("Enlighten Party", {
	id = 278, words = "utevo mas sio", vocations = { "monk" }, mana = 75, cooldown = 300,
	help = function(member)
		member:regenerate({ slot = 1, mana = 50, every = 3, lasts = 300 })
	end,
})
