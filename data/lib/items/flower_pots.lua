-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The stages of plants in flower pots.
local pots = {}

pots.EMPTY, pots.PLANTED = 306, 316
local PLANTED_DRY, SPROUT, SPROUT_DRY = 330, 321, 329
local PLANTED_READY = 324 -- the first sprout shows, and the earth is dry

-- young, young and dry, grown, grown and dry, withered, everlasting
local plants = {
	{ 331, 332, 339, 340, 325, 14033 }, -- lizard tongue
	{ 333, 334, 341, 342, 326, 14034 }, -- dryad's heart
	{ 335, 336, 343, 344, 327, 14036 }, -- midnight bloom
	{ 337, 338, 345, 346, 328, 14035 }, -- ember queen
	{ 9069, 9070, 9077, 9078, 9071, 14038 }, -- finger snapper
	{ 9073, 9074, 9075, 9076, 9072, 14037 }, -- fairy dancer
}

pots.moist = { [pots.PLANTED] = true, [SPROUT] = true }
pots.is_grown = {}
-- What ice flower seeds turn a grown plant into.
pots.everlasting = {}

local after_water = {
	[PLANTED_READY] = { SPROUT, "grows" },
	[PLANTED_DRY] = { pots.PLANTED, "drinks" },
}
for _, plant in ipairs(plants) do
	local young, young_dry, grown, grown_dry, withered, everlasting = unpack(plant)
	after_water[young_dry] = { grown, "grows" }
	after_water[grown_dry] = { grown, "drinks" }
	after_water[withered] = { young, "recovers" }
	pots.moist[young], pots.moist[grown] = true, true
	pots.is_grown[grown] = true
	pots.everlasting[grown], pots.everlasting[grown_dry] = everlasting, everlasting
end

-- What water turns a pot into, and whether it "grows", "drinks" or "recovers".
function pots.watered(type)
	if type == SPROUT_DRY then
		return plants[math.random(#plants)][1], "grows"
	end
	local result = after_water[type]
	if result then
		return result[1], result[2]
	end
end

return pots
