-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Monsters of quests: their summons, who fought them and what follows a death.

function Creature:setSummon(monster)
	local summon = Monster(monster)
	if not summon then
		return false
	end
	summon:setMaster(self, true)
	return true
end

-- Those who fought it a short while ago, from the one who hurt it most.
function Creature:getKillers(only_players)
	local killers, now = {}, systemTime()
	local recent = configManager.getNumber(configKeys.PZ_LOCKED)
	for id, blow in pairs(self:getDamageMap()) do
		local creature = (only_players and Player or Creature)(id)
		if creature and creature ~= self and now - blow.ticks <= recent then
			killers[#killers + 1] = { creature = creature, damage = blow.total }
		end
	end
	table.sort(killers, function(one, other)
		return one.damage > other.damage
	end)
	for index, killer in ipairs(killers) do
		killers[index] = killer.creature
	end
	return killers
end

function onDeathForDamagingPlayers(creature, run)
	for id in pairs(creature:getDamageMap()) do
		local player = Player(id)
		if player then
			run(creature, player)
		end
	end
end

function onDeathForParty(creature, player, run)
	if not player or not player:isPlayer() then
		return
	end
	local party = player:getParty()
	if not party then
		run(creature, player)
		return
	end
	for _, member in ipairs(party:getMembers()) do
		run(creature, member)
	end
	run(creature, party:getLeader())
end

-- Takes whoever stands in a doorway to a free side of it. True if there is no
-- place for them.
function Creature.checkCreatureInsideDoor(player, position)
	local tile = Tile(position)
	local creature = tile and tile:getTopCreature()
	if tile and not creature then
		return false
	end
	for _, side in ipairs(tile and { { 1, 0 }, { 0, 1 }, { 0, -1 }, { -1, 0 } } or {}) do
		local beside = Position(position.x + side[1], position.y + side[2], position.z)
		local other = Tile(beside)
		if other and other:queryAdd(creature, bit.bor(FLAG_IGNOREBLOCKCREATURE, FLAG_PATHFINDING)) == RETURNVALUE_NOERROR then
			creature:teleportTo(beside, true)
			return false
		end
	end
	player:sendCancelMessage(RETURNVALUE_NOTPOSSIBLE)
	return true
end

-- What scripts keep about a monster. It is forgotten once the monster is gone.
local kept, count, MANY = {}, 0, 200

local function forget_gone()
	count = 0
	for id in pairs(kept) do
		if Monster(id) then
			count = count + 1
		else
			kept[id] = nil
		end
	end
	MANY = math.max(200, count * 2)
end

function Monster:getStorageValue(key)
	local values = kept[self:getId()]
	local value = values and values[key]
	return value == nil and -1 or value
end

function Monster:setStorageValue(key, value)
	local id = self:getId()
	if not kept[id] then
		if count >= MANY then
			forget_gone()
		end
		kept[id], count = {}, count + 1
	end
	kept[id][key] = value
	return true
end
