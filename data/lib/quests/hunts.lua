-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Monsters whose death takes a quest further.
local hunts = {}

local PARTY_RANGE = 30

-- Everyone who hurt it and, with `party`, who was close by in the party of who
-- hurt it the most.
local function hunters(event, party)
	local found, seen = {}, {}
	local function add(player)
		if player:is_player() and not seen[player:number()] then
			seen[player:number()] = true
			found[#found + 1] = player
		end
	end
	for _, player in ipairs(event.creature:hurt_by()) do
		add(player)
	end
	if party and event.worst and event.worst:is_player() then
		for _, member in ipairs(event.worst:party(PARTY_RANGE)) do
			add(member)
		end
	end
	return found
end

-- Runs with each of them: run(player, event). With `within`, a region, only
-- what dies in there counts.
function hunts.each(given)
	on.death({
		monster = given.monster,
		run = function(event)
			if given.within and not given.within:contains(event.position) then
				return
			end
			for _, player in ipairs(hunters(event, given.party)) do
				given.run(player, event)
			end
		end,
	})
end

-- Whoever is at `from` in a quest gets to `to` as the monster dies.
function hunts.advance(given)
	hunts.each({
		monster = given.monster,
		party = given.party,
		within = given.within,
		run = function(player)
			if player:quest(given.quest) == given.from then
				player:set_quest(given.quest, given.to)
			end
		end,
	})
end

return hunts
