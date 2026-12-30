-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The misery of Dr Merlay: his letters to five people of Rathleton, what two of
-- them send back and what he makes of it. The way to him is in
-- `scripts/quests/dr_merlay.lua`.
local oramond = include("quests/oramond")
local merlay = {}

merlay.LETTERS, merlay.POTION, merlay.BLOOM, merlay.MIXTURE, merlay.PILL = 21141, 21154, 21213, 21216, 21142
merlay.DELIVERING, merlay.HELPED = 1, 2
local BLOOM_AGAIN = 3600

local people = { Maro = 1, Alaistar = 2, Azalea = 4, Fyodor = 8, Emily = 16 }
local EVERYONE = 31
local sends = { Alaistar = merlay.POTION, Azalea = merlay.BLOOM }

function merlay.get(player, name)
	return math.max(0, oramond.get(player, "DrMerlay." .. name))
end

function merlay.set(player, name, value)
	oramond.set(player, "DrMerlay." .. name, value)
end

local function has_letter(player, name)
	return math.floor(merlay.get(player, "Letters") / people[name]) % 2 == 1
end

function merlay.has_delivered_all(player)
	return merlay.get(player, "Letters") == EVERYONE
end

function merlay.begin(player)
	oramond.begin(player)
	merlay.set(player, "Mission", merlay.DELIVERING)
	player:hand(merlay.LETTERS)
end

function merlay.finish(player)
	merlay.set(player, "Mission", merlay.HELPED)
	if player:carries(merlay.PILL) > 0 then
		player:take(merlay.PILL, 1)
	end
	oramond.add(player, "VotingPoints", 1)
end

-- What one of the five answers who brings a letter, asked by `word`.
-- ASSUMED(15.40): the words of all of them.
function merlay.letter(name, word, text, thanks)
	return {
		word,
		when = function(player)
			player = player:own()
			return merlay.get(player, "Mission") == merlay.DELIVERING and not has_letter(player, name)
				and player:carries(merlay.LETTERS) > 0
		end,
		text = text,
		yes = {
			text = thanks, reset = true,
			action = function(player)
				player = player:own()
				if has_letter(player, name) then
					return
				end
				merlay.set(player, "Letters", merlay.get(player, "Letters") + people[name])
				if sends[name] then
					player:hand(sends[name])
				end
				if name == "Azalea" then
					player:start_wait("soothe_bloom", BLOOM_AGAIN)
				end
				if merlay.has_delivered_all(player) then
					player:take(merlay.LETTERS, 1)
				end
			end,
		},
		no = { text = "Then keep it.", reset = true },
	}
end

-- What they answer who lost what they were given.
function merlay.lost(name, text)
	return {
		"lost", reset = true,
		when = function(player)
			player = player:own()
			return merlay.get(player, "Mission") == merlay.DELIVERING and has_letter(player, name)
				and player:carries(sends[name]) == 0
				and (name ~= "Azalea" or player:wait_left("soothe_bloom") <= 0)
		end,
		text = text,
		action = function(player)
			player = player:own()
			player:hand(sends[name])
			if name == "Azalea" then
				player:start_wait("soothe_bloom", BLOOM_AGAIN)
			end
		end,
	}
end

return merlay
