-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Monsters that share one life: a blow to one is a blow to all, and they fall
-- together. Those that begin with the same number are of the same group.
local groups, group_of = {}, {}

function Monster:beginSharedLife(number)
	local group = groups[number]
	local alive = false
	for id in pairs(group and group.members or {}) do
		alive = alive or Monster(id) ~= nil
	end
	if not alive then
		group = { health = self:getHealth(), members = {} }
		groups[number] = group
	end
	group.members[self:getId()] = true
	group_of[self:getId()] = { number = number, group = group }
end

local function change(creature, amount, falls)
	local belongs = group_of[creature:getId()]
	local group = belongs.group
	group.health = math.max(0, group.health + amount)
	for id in pairs(group.members) do
		local other = id ~= creature:getId() and Monster(id)
		if other and falls then
			other:addHealth(-other:getHealth())
		elseif other then
			other:setHealth(group.health)
		end
		if falls or other == nil then
			group.members[id], group_of[id] = nil, nil
		end
	end
	if falls then
		groups[belongs.number] = nil
	end
end

local sharedLife = CreatureEvent("SharedLife")

function sharedLife.onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
	if group_of[creature:getId()] then
		local change_of = (primaryType == COMBAT_HEALING and 1 or -1) * math.abs(primaryDamage)
			+ (secondaryType == COMBAT_HEALING and 1 or -1) * math.abs(secondaryDamage)
		change(creature, change_of, creature:getHealth() + change_of <= 0)
	end
	return primaryDamage, primaryType, secondaryDamage, secondaryType
end

sharedLife:register()
