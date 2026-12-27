-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Charms that bless who uses them, and what tells the blessings one has.
local items = include("items")

local names = {
	"Twist of Fate", "The Wisdom of Solitude", "The Spark of the Phoenix", "The Fire of the Suns",
	"The Spiritual Shielding", "The Embrace of Tibia", "Heart of the Mountain", "Blood of the Mountain",
}
local charms = { [10345] = 2, [10341] = 3, [10344] = 4, [10343] = 5, [10342] = 6, [25360] = 7, [25361] = 8 }

on.use({
	type = items.types(charms),
	run = function(use)
		local player, blessing = use.player, charms[use.item:type()]
		if player:has_blessing(blessing) then
			return player:say("You already possess this blessing.")
		elseif not use.item:remove(1) then
			return
		end
		player:bless(blessing)
		player:message(names[blessing] .. " protects you.")
		world.effect(player:position(), "energy loss")
	end,
})

on.use({
	type = { 6561, 11468 },
	run = function(use)
		local received = {}
		for blessing, name in ipairs(names) do
			if use.player:has_blessing(blessing) then
				received[#received + 1] = name
			end
		end
		use.player:message(received[1] and "Received blessings:\n" .. table.concat(received, "\n") or "No blessings received.")
	end,
})
