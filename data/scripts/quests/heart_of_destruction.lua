-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The ways through the Otherworld and what is found there. The fights are in
-- `scripts/fights`, in heart_of_destruction.lua and world_devourer.lua.
local passages = include("quests/passages")
local findings = include("quests/findings")
local places = include("quests/places")
local at = world.position
local QUEST = "U10_94.HeartOfDestruction."

------------------------------------------------------------------ the vortices

local OPEN_TO_ALL = {
	[48060] = at(32017, 31357, 11), [48061] = at(33183, 31643, 8), [48062] = at(32522, 32020, 8),
	[48063] = at(32448, 32389, 10), [48064] = at(33158, 32636, 8), [48065] = at(32130, 31359, 12),
	[48066] = at(32159, 31294, 7), [48067] = at(32113, 31386, 11), [48068] = at(33026, 31367, 8),
	[48069] = at(32117, 31355, 13),
	[14321] = at(32149, 31359, 14), -- into the room of the chargers
	-- Out of the rooms and to the hub.
	[14322] = at(32092, 31330, 12), [14324] = at(32104, 31329, 12), [14325] = at(32216, 31380, 14),
	[14340] = at(32159, 31329, 11), [14341] = at(32078, 31320, 13), [14343] = at(32088, 31321, 13),
	[14345] = at(32230, 31358, 11), [14347] = at(32225, 31347, 11), [14348] = at(32218, 31375, 14),
	[14350] = at(32208, 31372, 14), [14352] = at(32214, 31376, 14), [14353] = at(32214, 31376, 14),
}
for mark, to in pairs(OPEN_TO_ALL) do
	passages.open({ action_id = mark, to = to })
end

-- Before a boss: who did what it takes and does not have to wait.
local FIRST_THREE = { "Anomaly", "Rupture", "Realityquake" }
local GUARDED = {
	[14323] = { boss = "Anomaly", to = at(32246, 31252, 14), needs = { "Chargers" } },
	[14342] = { boss = "Rupture", to = at(32305, 31249, 14), needs = { "Cracklers" } },
	[14344] = { boss = "Realityquake", to = at(32181, 31240, 14), needs = { "Sparks" } },
	[14346] = { boss = "Eradicator", to = at(32336, 31293, 14), needs = FIRST_THREE },
	[14349] = { boss = "Outburst", to = at(32204, 31290, 14), needs = FIRST_THREE },
	[14351] = { boss = "World Devourer", to = at(32272, 31384, 14), needs = { "Eradicator", "Outburst" } },
}
for mark, way in pairs(GUARDED) do
	passages.open({
		action_id = mark, to = way.to,
		may = function(player)
			for _, name in ipairs(way.needs) do
				if player:quest(QUEST .. name) < 1 then
					return false, "You don't have access to this portal."
				end
			end
			return player:boss_wait_left(way.boss) <= 0,
				"It's too early for you to endure this challenge again."
		end,
	})
end

------------------------------------------------------------------- the rewards

local SPYING_EYE, GOLD_TOKENS, CRYSTAL_COINS = 23512, 22721, 3043
findings.add({
	unique_id = 1038,
	may = function(player)
		return player:quest(QUEST .. "WorldDevourer") >= 1 and player:quest(QUEST .. "Reward") < 1
	end,
	inside = 23525,
	gives = { { SPYING_EYE, 1 }, { 23538, 1 }, { 23536, 1 }, { 23509, 1 }, { CRYSTAL_COINS, 20 }, { GOLD_TOKENS, 5 } },
	found = "You have found an energetic backpack.",
	empty = "The chest is empty.",
	taken = function(player) player:set_quest(QUEST .. "Reward", 1) end,
})

-- A core spares whoever fought the World Devourer the wait.
local CORE, BURNT_OUT_CORE = 23686, 23687
on.use({
	type = CORE,
	run = function(use)
		if use.player:boss_wait_left("World Devourer") <= 0 then
			use.player:message("Your access to the World Devourer is already released!")
		elseif use.item:become(BURNT_OUT_CORE) then
			use.player:end_boss_wait("World Devourer")
			use.player:message("Your access to the World Devourer was released!")
		end
	end,
})

---------------------------------------------------------------- the ice cracks

local CRACKS = {
	{ 32164, 31293, 1066 }, { 32164, 31292, 6291 }, { 32163, 31292, 6284 }, { 32162, 31292, 6295 },
	{ 32162, 31293, 6298 }, { 32166, 31293, 6290 }, { 32166, 31293, 6293 }, { 32167, 31293, 6294 },
	{ 32164, 31294, 6296 }, { 32164, 31295, 6285 }, { 32164, 31296, 6297 }, { 32163, 31295, 6293 },
	{ 32163, 31294, 6291 }, { 32162, 31296, 6293 }, { 32162, 31296, 6296 }, { 32162, 31297, 6297 },
	{ 32161, 31294, 6297 }, { 32161, 31293, 6296 },
}
local CRACKED_FOR = 5 * 60 * 1000
local cracked = false

on.step_in({
	position = world.between(at(32161, 31292, 6), at(32167, 31297, 6)),
	run = function(step)
		if cracked or not step.creature:is_player() then
			return
		end
		cracked = true
		for _, crack in ipairs(CRACKS) do
			places.put(crack[3], at(crack[1], crack[2], 6))
		end
		after(CRACKED_FOR, function()
			for _, crack in ipairs(CRACKS) do
				places.take(crack[3], at(crack[1], crack[2], 6))
			end
			cracked = false
		end)
	end,
})
