-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What is left of Devovorga: one of her incarnations at a time, for tentacle
-- pieces. The prices are those on TibiaWiki.
local PIECE = 11666
local PAID = "world.devovorgas_essence"
local BURSA, BURSA_PRICE = 49160, 55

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

-- The bursa obscura for tentacle pieces, from the Dread Guardian (tibia.com,
-- news 7987) and Malunga (news 8061).
-- ASSUMED(15.40): the words.
function essence.bursa()
	return {
		"bursa obscura", also = { "bursa" },
		text = ("Would you like to exchange %d tentacle pieces for a bursa obscura?"):format(BURSA_PRICE),
		yes = {
			reset = true,
			text = function(player)
				local traded = player:own():exchange({
					carried = { { PIECE, BURSA_PRICE } }, gives = { { BURSA, 1 } }, overflow = "store inbox",
				})
				return traded and "Here is your bursa obscura." or "You do not have enough tentacle pieces."
			end,
		},
		no = "Then not.",
	}
end

return essence
