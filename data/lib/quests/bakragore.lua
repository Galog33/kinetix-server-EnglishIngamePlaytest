-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Bakragore's Taints, of the Rotten Blood: who has how many, where they work
-- and what they are worth. Unlike those of Goshnar, a party feels only as many
-- as the one of it who has the least. The final one, of who defeated Bakragore,
-- is of each player and makes the others worse. What each of them does is in
-- `scripts/quests/rotten_blood_taints.lua`.
local taints = include("quests/taints")

local HARM, HARM_WITH_FINAL = 14, 21 -- percent more damage, from the fourth on
local AGAIN = 7.8 -- percent of a second loot, for each
-- ASSUMED(15.40): 4.5% is known of the final taint; that the others give the
-- same is not.
local EXPERIENCE = 4.5
local ANYWHERE = 65535

local bakragore
bakragore = taints.new({
	key = "rotten_blood",
	icon = "bakragore",
	bosses = { "Murcion", "Chagorz", "Ichgahal", "Vemiath" },
	wait = 68 * 3600,
	-- `element` is what the monsters of a place gain with the third taint;
	-- `heart` what they may leave to who has taints; `boss` whose access is
	-- won there. In the rooms, `fight` is what the team began it with.
	places = {
		{
			name = "roots", boss = "Murcion", areas = { { 33795, 31645, 33945, 31775, 13, 15 } },
			element = "death", effect = "death area", heart = 43854,
		},
		{
			name = "putrefactory", boss = "Ichgahal", areas = { { 33990, 31655, 34125, 31770, 13, 15 } },
			element = "earth", effect = "poison hit", heart = 43854,
		},
		{
			name = "pillars", boss = "Chagorz", areas = { { 33795, 31808, 33930, 31935, 13, 15 } },
			element = "energy", effect = "energy hit", heart = 43855,
		},
		{
			name = "core", boss = "Vemiath", areas = { { 33985, 31808, 34140, 31935, 13, 15 } },
			element = "fire", effect = "burning", heart = 43855,
		},
		{ room_of = "Murcion", areas = { { 32999, 32359, 33019, 32376, 15 } }, element = "death", effect = "death area" },
		{ room_of = "Ichgahal", areas = { { 32998, 32326, 33018, 32343, 15 } }, element = "earth", effect = "poison hit" },
		{ room_of = "Chagorz", areas = { { 33034, 32357, 33052, 32376, 15 } }, element = "energy", effect = "energy hit" },
		{ room_of = "Vemiath", areas = { { 33035, 32327, 33053, 32345, 15 } }, element = "fire", effect = "burning" },
		{ room_of = "Bakragore", areas = { { 33034, 32389, 33053, 32410, 15 } }, element = "death", effect = "death area" },
	},
	-- One to four, five for the final one alone, and up to nine for both.
	shows = function(level, final) return final and 5 + level or level end,
	felt = function(player, place)
		if place.fight then
			return place.fight.level, place.fight.final
		end
		local least, final = bakragore:level(player)
		for _, member in ipairs(player:party(ANYWHERE)) do
			if bakragore:place_of(member) then
				least = math.min(least, (bakragore:level(member)))
			end
		end
		return least, final
	end,
	blight = function(player, level, final)
		local place = bakragore:place_of(player)
		local burden = place.fight and place.fight.burden
		local count = level + (final and 1 or 0)
		if count == 0 and not burden then
			return
		end
		local harm = 100 + (level < 4 and 0 or final and HARM_WITH_FINAL or HARM)
		return {
			name = "Bakragore's tribute",
			harm = math.floor(harm * (1 + (burden and burden.harm or 0) / 100) - 100 + 0.5),
			-- Bosses are worth the same however many taints there are.
			experience = burden and burden.experience or place.room_of and 0 or ((1 + EXPERIENCE / 100) ^ count - 1) * 100,
			again = place.room_of and 0 or AGAIN * count,
		}
	end,
})

-- Who defeated Bakragore keeps only the final one.
function bakragore.won(player)
	local state = bakragore:state(player)
	state.final = true
	bakragore:keep(player, state)
	player:message("You have gained the final taint of Bakragore.")
	bakragore.reward(player)
end

-- Whether someone carries the taints of all four, and what to tell if not.
function bakragore.may_face_the_last(player)
	local lacks = {}
	for _, boss in ipairs(bakragore.bosses) do
		if not bakragore:has(player, boss) then
			lacks[#lacks + 1] = boss
		end
	end
	return #lacks == 0, "You still need to defeat:\n" .. table.concat(lacks, "\n")
end

-- What a team feels in a fight: as many as the one who has the least, and the
-- final one only if everybody has it.
function bakragore:of_team(team)
	local least, all = #self.bosses, true
	for _, player in ipairs(team) do
		local level, final = self:level(player)
		least, all = math.min(least, level), all and final
	end
	return least, all
end

function bakragore:room_of(boss)
	for _, place in ipairs(self.places) do
		if place.room_of == boss then
			return place
		end
	end
end

return bakragore
