-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Dawnport: what is known about who is there, and how one of its vocations is
-- tried out, chosen and left behind.
local dawnport = {}

-- By vocation: its trial and its room. The numbers are what is kept about a
-- player: whether the gifts of the first time were given.
dawnport.TOWN = 2
dawnport.CHOSEN = 52273 -- the vocation chosen for good, or -1
dawnport.WALKED = 52276 -- 1 and 2 are of Menesto, 0 once told about the stairs
dawnport.TOLD_TO_ATTACK = 52277

-- By vocation: the most its magic level grows to there. Monks came later, and
-- nothing is known of a limit for them.
local MOST_MAGIC = { 20, 20, 9, 4 }

-- To be told as it comes in or changes its vocation. True once it is there.
function dawnport.limit_magic(player)
	local most = player:town() == dawnport.TOWN and MOST_MAGIC[player:vocation()] or nil
	player:limit_magic(most)
	return most ~= nil and player:magic_level() >= most
end

-- What comes with a vocation there, and is of no use anywhere else.
local QUIVER = 35562
local TRAINING_GEAR = {
	21348, -- the scorcher
	21350, -- the chiller
	21400, -- spellbook of the novice
	3350, -- bow
	3267, -- dagger
	3412, -- wooden shield
	QUIVER,
	50166, -- light jo staff
}

local ALL_GEAR = {
	3355, -- leather helmet
	3562, -- coat
	3559, -- leather legs
	3552, -- leather boots
	21470, -- simple arrow
	266, -- health potion
	268, -- mana potion
	7876, -- small health potion
	21352, -- lightest missile rune
	21351, -- light stone shower rune
}

local function take_all(player, kinds)
	for _, kind in ipairs(kinds) do
		local count = player:carries(kind)
		if count > 0 then
			player:take(kind, count)
		end
	end
end

-- Hands back what a vocation came with, to try out another one.
function dawnport.put_down(player)
	-- With arrows in it, a quiver does not count as one to be taken.
	local quiver = player:find(QUIVER)
	if quiver then
		quiver:remove()
	end
	take_all(player, TRAINING_GEAR)
end

-- Nothing of Dawnport goes to the mainland.
function dawnport.leave_behind(player)
	dawnport.put_down(player)
	take_all(player, ALL_GEAR)
	player:limit_magic()
end

-- Whether it already chose what to be for good.
function dawnport.has_chosen(player)
	return player:storage(dawnport.CHOSEN) == player:vocation()
end

return dawnport
