-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Tools that do one kind of work, and weapons. What quests want of them comes
-- first; then those that are weapons break things.
local quests, breaking = include("tools/quests"), include("tools/breaking")

local tools = {
	rope = { 3003, 646 },
	shovel = { 3457, 5710 },
	pick = { 3456 },
	machete = { 3308, 3330 },
	scythe = { 3453 },
	sickle = { 3293 },
	kitchen_knife = { 3469 },
	fire_bug = { 5467 },
	obsidian_knife = { 5908 },
	blessed_stake = { 5942 },
	juice_squeezer = { 5865 },
	fishing_rod = { 3483 },
	mechanical_fishing_rod = { 9306 },
	watering_can = { 650 },
}
local far = { fishing_rod = true, mechanical_fishing_rod = true }
-- These have no work of their own.
local only_quests = {
	crowbar = { 3304 },
	spoon = { 3468 },
	hammer = { 3460 },
	["holy water"] = { 133 },
	["botanist's container"] = { 4867 },
	rake = { 3452 },
	["metal file"] = { 27270 },
	["lock pick"] = { 7889 },
}

-- What strikes from beside: swords, clubs and axes.
local function is_blade(type)
	local arm = kind(type, "arm") or 0
	return arm >= 1 and arm <= 3
end

local taken = {}

local function answer(name, types, work)
	for _, type in ipairs(types) do
		local breaks = is_blade(type)
		taken[type] = true
		on.use({
			type = type,
			far = far[name],
			run = function(use)
				return quests.serve(name, use) or (breaks and breaking(use)) or (work and work(use)) or false
			end,
		})
	end
end

for name, types in pairs(tools) do
	answer(name, types, include("tools/" .. name))
end
for name, types in pairs(only_quests) do
	answer(name, types)
end

-- All other melee weapons that the client lets players use on something.
local weapons = {}
for type = 100, 65535 do
	if not taken[type] and is_blade(type) and kind(type, "aimed") then
		weapons[#weapons + 1] = type
	end
end
if #weapons > 0 then
	on.use({
		type = weapons,
		run = function(use)
			-- Some quests may still be in the older scripts.
			return quests.serve("weapon", use) or use.older() or breaking(use)
		end,
	})
end
