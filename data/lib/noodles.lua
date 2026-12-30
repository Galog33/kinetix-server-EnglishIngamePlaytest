-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Noodles, the dog of King Tibianus, when it has run away: who looks for it and
-- who brought it home. The words, the reward and its odds are on TibiaWiki.
local mini_changes = include("mini_changes")

local COLLAR, COINS, DOLL = 14156, 3035, 12570
local TWO_WEEKS = 14 * 24 * 60 * 60
local DOLLS_IN, OF = 10, 735 -- rewards that players counted
local EXPERIENCE = 1000
local FOUND, WAIT = "world.noodles.found", "noodles"

local noodles = { COLLAR = COLLAR }

function noodles.was_found(player)
	return player:own():data(FOUND) == 1
end

function noodles.is_sought(player)
	local own = player:own()
	return mini_changes.now("noodles_is_gone") ~= nil and own:data(FOUND) ~= 1
		and (own:wait_left(WAIT) == 0 or own:carries(COLLAR) > 0)
end

function noodles.give_collar(player)
	local own = player:own()
	if own:carries(COLLAR) == 0 then
		own:start_wait(WAIT, TWO_WEEKS)
		own:hand(COLLAR)
	end
end

-- The collar was put on the dog.
function noodles.bring_home(player, collar)
	if player:data(FOUND) == 1 or not collar:remove(1) then
		return false
	end
	player:start_wait(WAIT, TWO_WEEKS)
	player:set_data(FOUND, 1)
	return true
end

function noodles.reward(player)
	local own = player:own()
	own:set_data(FOUND, nil)
	own:achieve("Dog Sitter")
	own:gain_experience(EXPERIENCE)
	if math.random(OF) <= DOLLS_IN then
		own:hand(DOLL)
		return "Indeed, I shall reward you. Uhm... take this little toy. Noodles seems to have found it somewhere."
	end
	own:hand(COINS, 5)
	return "Take some gold from my treasury. Here you are."
end

return noodles
