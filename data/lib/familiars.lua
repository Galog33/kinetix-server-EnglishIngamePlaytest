-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Familiars: who has one, and how it is called. The spells that call them are
-- in scripts/spells/creatures.lua, and what each one does in
-- monsters/familiars.
local familiars = {}

familiars.LEVEL = 200

-- The monster of each vocation, and the look everyone of it has from the start.
local kinds = {
	{ vocations = { 1, 5 }, monster = "Sorcerer familiar", look = "Thundergiant" },
	{ vocations = { 2, 6 }, monster = "Druid familiar", look = "Grovebeast" },
	{ vocations = { 3, 7 }, monster = "Paladin familiar", look = "Emberwing" },
	{ vocations = { 4, 8 }, monster = "Knight familiar", look = "Skullfrost" },
	{ vocations = { 9, 10 }, monster = "Monk familiar", look = "Omniphant" },
}

familiars.monsters = {}
local by_vocation = {}
for _, it in ipairs(kinds) do
	familiars.monsters[#familiars.monsters + 1] = it.monster
	for _, vocation in ipairs(it.vocations) do
		by_vocation[vocation] = it
	end
end

-- Until when it stays. Looking at a familiar tells it too.
local UNTIL = "familiar-summon-time"
-- Seconds it still had when its player left the game.
local RESTS = "familiar-time-left"
local timers = {} -- by the number of the character

local function forget(player)
	local character = player:character()
	for _, timer in ipairs(timers[character] or {}) do
		cancel(timer)
	end
	timers[character] = nil
end

function familiars.of(player)
	return by_vocation[player:vocation()]
end

-- Seconds the last one would still be here.
function familiars.left(player)
	return math.max(0, (player:data(UNTIL) or 0) - time())
end

-- Its time does not run while the player is away.
-- ASSUMED(15.40): told by players; CipSoft does not say it.
function familiars.rest(player)
	local left = familiars.left(player)
	player:set_data(RESTS, left > 0 and left or nil)
	forget(player)
end

-- Seconds left for who comes back. Without a proper way out, as when the
-- server stops at once, the clock went on.
function familiars.resume(player)
	local left = player:data(RESTS) or familiars.left(player)
	player:set_data(RESTS, nil)
	return left
end

function familiars.gone(player)
	player:set_data(UNTIL, time())
	forget(player)
end

-- Gives the usual look to who may have a familiar, and takes it from others.
function familiars.check(player)
	local mine = familiars.of(player)
	if not mine then
		return false
	elseif player:level() >= familiars.LEVEL and player:is_premium() then
		if not player:has_familiar(mine.look) then
			player:give_familiar(mine.look)
		end
		return true
	end
	player:take_familiar(mine.look)
	return false
end

-- Calls it for some seconds. False if it cannot come.
function familiars.call(player, seconds)
	local mine = familiars.of(player)
	local familiar = mine and player:summon(mine.monster)
	if not familiar then
		return false
	end
	if player:familiar_look() ~= 0 then
		familiar:set_look(player:familiar_look())
	end
	familiar:keep_up_with(player)
	world.effect(player:position(), "blue magic")
	world.effect(familiar:position(), "teleport")

	player:set_data(UNTIL, time() + seconds)
	forget(player)
	local list = {
		after(seconds * 1000, function()
			if familiar:exists() then
				familiar:vanish()
			end
		end),
	}
	for left, text in pairs({ [60] = "one minute", [10] = "10 seconds" }) do
		if seconds > left then
			list[#list + 1] = after((seconds - left) * 1000, function()
				if player:exists() then
					player:message("Your summon will disappear in less than " .. text, "loot")
				end
			end)
		end
	end
	timers[player:character()] = list
	return true
end

return familiars
