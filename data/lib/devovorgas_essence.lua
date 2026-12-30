-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What is left of Devovorga: one of her incarnations at a time, for tentacle
-- pieces. The prices are those on TibiaWiki.
local PIECE = 11666
local PAID = "world.devovorgas_essence"

local essence = { PRICES = { Anmothra = 2, Irahsae = 5, Teneshpar = 8, Chikhaton = 12, Phrodomo = 16 } }

-- Who has paid already changes to another one by paying for it.
function essence.pay(player, name)
	if player:data(PAID) == name then
		return true
	elseif not player:take(PIECE, essence.PRICES[name]) then
		return false
	end
	player:set_data(PAID, name)
	return true
end

function essence.paid(player)
	return player:data(PAID)
end

function essence.spend(player)
	player:set_data(PAID, nil)
end

return essence
