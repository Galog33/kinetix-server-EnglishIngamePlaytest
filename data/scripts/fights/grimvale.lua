-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The leaders of the were-beasts of Edron and the guardians of the Lion
-- Sanctum, each for one player at a time, behind a portal of their own.
-- ASSUMED(15.40): the ten minutes, from Canary; the twenty hours until the next
-- fight, as with other bosses, were told by players (TibiaWiki).
local at = world.position
local MINUTE = 60

local function lair(given)
	given.time = 10 * MINUTE
	world.boss_room(given)
end

------------------------------------------------------------ the curse spreads

lair({
	boss = "Bloodback", at = at(33184, 32016, 8), area = { 33174, 32007, 33191, 32020, 8 },
	alone = at(33167, 31977, 8), arrives = at(33182, 32012, 8), portal = at(33180, 32011, 8), exit = at(33167, 31978, 8),
})
lair({
	boss = "Darkfang", at = at(33062, 31890, 9), area = { 33050, 31883, 33066, 31896, 9 },
	alone = at(33055, 31910, 9), arrives = at(33055, 31889, 9), portal = at(33056, 31890, 9), exit = at(33055, 31911, 9),
})
lair({
	boss = "Sharpclaw", at = at(33120, 32002, 9), area = { 33113, 31994, 33126, 32007, 9 },
	alone = at(33128, 31971, 9), arrives = at(33121, 31998, 9), portal = at(33120, 31996, 9), exit = at(33128, 31972, 9),
})
lair({
	boss = "Shadowpelt", at = at(33384, 32114, 9), area = { 33376, 32107, 33396, 32119, 9 },
	alone = at(33402, 32097, 9), arrives = at(33395, 32112, 9), portal = at(33395, 32111, 9), exit = at(33403, 32097, 9),
})
lair({
	boss = "Black Vixen", at = at(33450, 32034, 9), area = { 33442, 32027, 33456, 32041, 9 },
	alone = at(33442, 32051, 9), arrives = at(33448, 32038, 9), portal = at(33446, 32040, 9), exit = at(33442, 32052, 9),
})

-------------------------------------------------------------- an ancient feud

local FEUD_LEVEL = 250

lair({
	boss = "Yirkas Blue Scales", at = at(33154, 32252, 12), area = { 33150, 32242, 33164, 32260, 12 }, level = FEUD_LEVEL,
	alone = at(33123, 32239, 12), arrives = at(33154, 32246, 12), portal = at(33154, 32245, 12), exit = at(33123, 32240, 12),
})
lair({
	boss = "Srezz Yellow Eyes", at = at(33122, 32285, 12), area = { 33115, 32275, 33127, 32290, 12 }, level = FEUD_LEVEL,
	alone = at(33131, 32252, 12), arrives = at(33120, 32278, 12), portal = at(33119, 32278, 12), exit = at(33130, 32252, 12),
})
lair({
	boss = "Utua Stone Sting", at = at(33087, 32245, 12), area = { 33082, 32237, 33091, 32252, 12 }, level = FEUD_LEVEL,
	alone = at(33123, 32265, 12), arrives = at(33087, 32240, 12), portal = at(33087, 32239, 12), exit = at(33123, 32264, 12),
})
lair({
	boss = "Katex Blood Tongue", at = at(33152, 32289, 12), area = { 33145, 32279, 33159, 32293, 12 }, level = FEUD_LEVEL,
	alone = at(33114, 32252, 12), arrives = at(33149, 32283, 12), portal = at(33148, 32283, 12), exit = at(33115, 32252, 12),
})
