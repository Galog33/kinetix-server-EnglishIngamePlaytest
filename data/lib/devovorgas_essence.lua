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

-- CipSoft, 6 August and 10 September 2024: both the Dread Guardian and
-- Malunga exchange 55 tentacle pieces for the Bursa Obscura.
-- https://www.tibia.com/news/?id=7987&subtopic=newsarchive
-- https://www.tibia.com/news/?id=8061&subtopic=newsarchive
-- Confirmation keeps this separate from selling tentacles or buying a boss entry.
function essence.bursa()
	return {
		"bursa obscura", also = { "bursa" },
		text = ("Would you like to exchange %d tentacle pieces for a bursa obscura?"):format(BURSA_PRICE),
		yes = {
			reset = true,
			text = function(player)
				local delivered = player:own():exchange({
					carried = { { PIECE, BURSA_PRICE } }, gives = { { BURSA, 1 } },
					overflow = "store inbox",
				})
				if delivered == "overflow" then
					return "Your bursa obscura has been delivered to your store inbox."
				elseif delivered then
					return "Here is your bursa obscura."
				end
				return ("You need %d tentacle pieces and space for the reward."):format(BURSA_PRICE)
			end,
		},
		no = "Very well. Let me know if you change your mind.",
	}
end

return essence
