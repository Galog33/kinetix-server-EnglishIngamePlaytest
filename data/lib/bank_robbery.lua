-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The bank robbery, a mini world change: banks that are closed until someone
-- brings the gold back. The places, the words and the reward are those on
-- TibiaWiki.
local mini_changes = include("mini_changes")

local BAG, REWARD, COINS = 13429, 3035, 10
local GOLDHUNTER = 5

local robbery = {}
local closed, back = {}, {} -- by city
local asked = {} -- the city whose banker asked, by the number of the player

function robbery.rob(city)
	closed[city], back[city] = true, nil
end

function robbery.give_back(city)
	closed[city], back[city] = nil, true
end

function robbery.is_closed(city)
	return closed[city] == true
end

-- The greeting, as a message of an NPC and as what it does when greeted: only
-- the files of the NPCs have the names of these.
local GREETING = 1

-- What a banker says instead of doing business: `robbed`, `seen` as the player
-- comes with the bag, `thanks`, and `open` for the rest of the day.
function robbery.guard(handler, city, words)
	local usual = handler.messages[GREETING]
	handler:setCallback(GREETING, function(npc, creature)
		local player = creature:own()
		local number = player:number()
		asked[number] = nil
		if closed[city] then
			if player:carries(BAG) == 0 then
				handler:say(words.robbed, npc, creature)
				return false
			end
			asked[number] = city
			handler:setMessage(GREETING, words.seen)
		else
			handler:setMessage(GREETING, back[city] and words.open or usual)
		end
		return true
	end)
	-- Two who were asked at the same time may both give a bag back.
	handler.keywordHandler:addKeyword({ "yes" }, function(npc, creature)
		local player = creature:own()
		asked[player:number()] = nil
		if not player:take(BAG, 1) then
			handler:say(words.robbed, npc, creature)
			return true
		end
		robbery.give_back(city)
		player:hand(REWARD, COINS)
		player:achieve("Honest Finder")
		player:count_toward("Goldhunter", GOLDHUNTER)
		handler:say(words.thanks, npc, creature)
		if not next(closed) then
			mini_changes.close("bank_robbery")
		end
		return true
	end, nil, function(creature)
		return asked[creature:own():number()] == city
	end)
end

return robbery
