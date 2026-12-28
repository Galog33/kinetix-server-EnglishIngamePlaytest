-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Goshnar's Taints, of the Soul War: who has how many, where they work and
-- what they are worth. What each of them does is in
-- `scripts/quests/soul_war_taints.lua`.
local taints = include("quests/taints")

local HARM = 15 -- percent more damage, from the third on
local BONUS = 4.5 -- percent, of experience and of a second loot, for each

local goshnar
goshnar = taints.new({
	key = "soul_war",
	icon = "goshnar",
	bosses = { "Goshnar's Malice", "Goshnar's Greed", "Goshnar's Spite", "Goshnar's Cruelty", "Goshnar's Hatred" },
	wait = 14 * 86400,
	-- `hunter` is who the first two taints call, and says the one as it leaps
	-- and the other as it comes.
	places = {
		{
			name = "inferno", areas = { { 33982, 30981, 34051, 31110, 9, 11 } }, without = { { 34002, 31008, 34019, 31019, 9 } },
			hunter = "Brachiodemon", leaps = "Burn in hell!", comes = "Don't hurt my friends!",
		},
		{
			name = "ebb", areas = { { 33873, 30994, 33968, 31150, 8, 9 } }, without = { { 33887, 31015, 33920, 31024, 8 } },
			hunter = "Bony Sea Devil", leaps = "Get out the way!", comes = "The flood will wash you away!",
		},
		{
			name = "crater", areas = { { 33814, 31819, 33907, 31920, 3, 7 } },
			without = { { 33854, 31828, 33869, 31834, 3 }, { 33847, 31858, 33864, 31874, 7 } },
			hunter = "Cloak of Terror", leaps = "I am your terror!", comes = "Down to the crater!",
		},
		{
			name = "wasteland", areas = { { 33901, 30986, 33980, 31105, 11, 13 } }, without = { { 33967, 31037, 33977, 31051, 11 } },
			hunter = "Branchy Crawler", leaps = "My growth is your death!", comes = "Rot in hell!",
		},
		{
			name = "nightmare", areas = { { 33877, 31164, 33991, 31241, 9, 13 } }, without = { { 33884, 31181, 33892, 31198, 10 } },
			hunter = "Many Faces", leaps = "Hands off my comrades!", comes = "Face off!",
		},
		{
			name = "rooms", is_room = true,
			areas = {
				{ 33699, 31590, 33718, 31607, 14 }, { 33734, 31624, 33751, 31640, 14 }, { 33737, 31658, 33755, 31673, 14 },
				{ 33735, 31592, 33751, 31606, 14 }, { 33847, 31858, 33864, 31874, 7 }, { 33701, 31626, 33719, 31642, 14 },
			},
			hunter = "Dreadful Harvester", leaps = "You have been chosen for a harvest!", comes = "Fear for your soul!",
		},
	},
	shows = function(level) return level end,
	blight = function(player, level)
		local tribute = goshnar:party_level(player)
		return level > 0 and {
			name = "Goshnar's tribute",
			harm = level >= 3 and HARM or 0,
			experience = ((1 + BONUS / 100) ^ tribute - 1) * 100,
			again = BONUS * tribute,
		} or nil
	end,
})

-- Whether someone carries the taints of all five, and what to tell if not.
function goshnar.may_face_the_last(player)
	local lacks = {}
	for _, boss in ipairs(goshnar.bosses) do
		if not goshnar:has(player, boss) then
			lacks[#lacks + 1] = boss
		end
	end
	return #lacks == 0, "You still need to defeat:\n" .. table.concat(lacks, "\n")
end

return goshnar
