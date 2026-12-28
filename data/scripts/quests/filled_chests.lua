-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Chests whose reward lies inside them in the map: each character gets a copy
-- of it, once. To make one, put the items in it with the map editor and give
-- it the action id 2000 and a unique id of its own. A thing that is no chest,
-- such as a book, is given itself.
local FILLED = 2000

-- What the arenas of Svargrond and the thieves of Thais left behind is
-- remembered by its mission.
local by_mission = {
	[51400] = "U8_2.TheThievesGuildQuest.Reward",
	[51715] = "U8_0.BarbarianArena.RewardGreenhorn",
	[51716] = "U8_0.BarbarianArena.RewardScrapper",
	[51717] = "U8_0.BarbarianArena.RewardWarlord",
}

-- Missions that go on with what is found, by the unique id.
local TOMBS, PIT = { "U7_4.TheAncientTombs.DefaultStart", 1 }, "U8_0.BarbarianArena.PitDoor"
local goes_on = {
	[8213] = { "U8_4.TheHiddenCityOfBeregar.DefaultStart", 1 },
	[50080] = { "U8_2.TheBeginningQuest.SantiagoNpcGreetStorage", 3 },
	[50950] = TOMBS, [50951] = TOMBS, [50952] = TOMBS, [50953] = TOMBS, [50954] = TOMBS, [50955] = TOMBS,
}
-- The doors of the arena close behind who has got its reward.
local closes = { [14338] = PIT, [23644] = PIT, [24632] = PIT }

local function told(item)
	local type, count = item:type(), item:count()
	if count > 1 and kind(type, "stackable") then
		return ("%d %s"):format(count, kind(type, "plural"))
	end
	return (kind(type, "article") .. " " .. kind(type, "name")):gsub("^ ", "")
end

local function open(use, was_opened, remember)
	local player, item, number = use.player, use.item, use.item:unique_id()
	if closes[number] then
		player:forget_quest(closes[number])
	end
	if was_opened then
		return player:message(("The %s is empty."):format(item:name()))
	end
	local given, reason = player:give_copy(item)
	if not given then
		return player:refuse(reason)
	end
	remember()
	local mission = goes_on[number]
	if mission then
		player:set_quest(mission[1], mission[2])
	end
	player:message("You have found " .. told(given) .. ".")
end

on.use({
	action_id = FILLED,
	run = function(use)
		local player, number = use.player, use.item:unique_id()
		if not number or number == 0 then
			return false
		end
		local name = "chest." .. number
		open(use, player:data(name) == 1, function()
			player:set_data(name, 1)
		end)
	end,
})

for action_id, mission in pairs(by_mission) do
	on.use({
		action_id = action_id,
		run = function(use)
			open(use, use.player:quest(mission) >= 1, function()
				use.player:set_quest(mission, 1)
			end)
		end,
	})
end
