-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What charms cost at each of their three tiers, and how strong they are: for
-- most, the chance of working, in percent. What each one does is in the engine.
local charms = {
	-- Major ones, bought with charm points.
	{ "Wound", costs = { 240, 360, 1200 }, strength = { 5, 10, 11 } },
	{ "Enflame", costs = { 400, 600, 2000 }, strength = { 5, 10, 11 } },
	{ "Poison", costs = { 240, 360, 1200 }, strength = { 5, 10, 11 } },
	{ "Freeze", costs = { 320, 480, 1600 }, strength = { 5, 10, 11 } },
	{ "Zap", costs = { 320, 480, 1600 }, strength = { 5, 10, 11 } },
	{ "Curse", costs = { 360, 540, 1800 }, strength = { 5, 10, 11 } },
	{ "Parry", costs = { 400, 600, 2000 }, strength = { 5, 10, 11 } },
	{ "Dodge", costs = { 240, 360, 1200 }, strength = { 5, 10, 11 } },
	{ "Low Blow", costs = { 800, 1200, 4000 }, strength = { 4, 8, 9 } },
	{ "Divine Wrath", costs = { 600, 900, 3000 }, strength = { 5, 10, 11 } },
	{ "Savage Blow", costs = { 800, 1200, 4000 }, strength = { 20, 40, 44 } },
	{ "Carnage", costs = { 600, 900, 3000 }, strength = { 10, 20, 22 } },
	{ "Overpower", costs = { 600, 900, 3000 }, strength = { 5, 10, 11 } },
	{ "Overflux", costs = { 600, 900, 3000 }, strength = { 5, 10, 11 } },
	-- Minor ones, bought with echoes.
	{ "Cripple", costs = { 100, 150, 225 }, strength = { 6, 9, 12 } },
	{ "Adrenaline Burst", costs = { 100, 150, 225 }, strength = { 6, 9, 12 } },
	{ "Numb", costs = { 100, 150, 225 }, strength = { 6, 9, 12 } },
	{ "Cleanse", costs = { 100, 150, 225 }, strength = { 6, 9, 12 } },
	{ "Bless", costs = { 100, 150, 225 }, strength = { 6, 9, 12 } },
	{ "Scavenge", costs = { 100, 150, 225 }, strength = { 60, 90, 120 } },
	{ "Gut", costs = { 100, 150, 225 }, strength = { 6, 9, 12 } },
	{ "Vampiric Embrace", costs = { 100, 150, 225 }, strength = { 1.6, 2.4, 3.2 } },
	{ "Void's Call", costs = { 100, 150, 225 }, strength = { 0.8, 1.2, 1.6 } },
	{ "Fatal Hold", costs = { 100, 150, 225 }, strength = { 30, 45, 60 } },
	{ "Void Inversion", costs = { 100, 150, 225 }, strength = { 20, 30, 40 } },
}

on.startup(function()
	local rate = setting("bestiaryRateCharmShopPrice")
	for _, charm in ipairs(charms) do
		local costs = {}
		for tier, cost in ipairs(charm.costs) do
			costs[tier] = math.floor(cost * rate + 0.5)
		end
		world.set_charm(charm[1], costs, charm.strength)
	end
end)
