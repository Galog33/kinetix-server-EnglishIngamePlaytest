-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

local lightbearer = include("events/lightbearer")
local quest = lightbearer.quest

local names = {}
for index, basin in ipairs(lightbearer.basins) do
	names[index] = basin.name
end

-- Another one of his stands in the hall of the prizes.
local function is_in_hall(player)
	return player:getPosition().z == lightbearer.HALL.z
end

local function shards_of(player)
	return player:own():carries(lightbearer.SHARD)
end

local function goes_to(place)
	return function(player)
		player:own():teleport(place)
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	end
end

-- ASSUMED(15.40): his words, and that he leads to the hall of the lightbearers
-- and back.
npc("Lucius", {
	outfit = { look = 325, head = 76, body = 79, legs = 117, feet = 114, addons = 3 },
	messages = {
		greet = "Greetings, |PLAYERNAME|. Have you come to bear the {light}, for your {reward}, or to trade {shards}?",
		farewell = "May the light guide you.",
		walkaway = "May the light guide you.",
	},
	answers = {
		{
			"experience",
			when = function(player) return lightbearer.offer(player:own()) > 0 end,
			text = function(player)
				return ("Shall I take %d of your shards for %d experience points?"):format(lightbearer.offer(player:own()))
			end,
			yes = {
				text = function(player)
					return lightbearer.trade_for_experience(player:own()) and "Here. May it light your way." or "You have no shards to trade."
				end,
				reset = true,
			},
			no = "As you wish.",
		},
		{
			"experience",
			text = ("I share my experience when all the basins were kept burning, for %d midnight shards of each lightbearer a year."):format(
				lightbearer.SHARDS_A_YEAR
			),
		},
		{
			"gold",
			when = function(player) return shards_of(player) > 0 end,
			text = function(player)
				local shards = shards_of(player)
				return ("Shall I take your %d shards for %d gold coins?"):format(shards, shards * lightbearer.GOLD)
			end,
			yes = {
				text = function(player)
					return lightbearer.trade_for_gold(player:own()) and "Here is your gold." or "You have no shards to trade."
				end,
				reset = true,
			},
			no = "As you wish.",
		},
		{ "gold", text = "You have no midnight shards with you." },
		{ "shard", text = "I can give you {gold} for your midnight shards or share some of my {experience} with you." },
		{ "back", also = { "yalahar" }, when = is_in_hall, text = "Come with me.", action = goes_to(lightbearer.LUCIUS_AT) },
		{
			"reward",
			when = function(player) return not is_in_hall(player) and lightbearer.may_claim(player:own()) end,
			text = "Fafnar awaits you. Ask me to bring you {back} when you are done.",
			action = goes_to(lightbearer.HALL),
		},
		{ "reward", text = "Rewards are for those who kept the {basins} burning, when everything is over." },
		{ "basin", text = ("The basins burn in %s."):format(table.concat(names, ", ")) },
		{
			"light",
			also = { "torch" },
			when = function() return not quest.is_on end,
			text = "The veil between the worlds is safe for now.",
		},
		{ "light", also = { "torch" }, when = lightbearer.has_failed, text = "One of the basins has gone out. We have failed." },
		{
			"light",
			also = { "torch" },
			text = "Ten basins have to burn day and night to hold back the darkness. Will you be a lightbearer and take a magical torch?",
			yes = {
				text = function(player)
					local own = player:own()
					if own:carries(lightbearer.TORCH) > 0 then
						return "You already have a torch. Use it on the {basins}!"
					end
					return own:give(lightbearer.TORCH)
						and "Take this torch and use it on the {basins}. Beware, the darkness will try to stop you!"
						or "You have no room for the torch."
				end,
				reset = true,
			},
			no = "May the light be with you anyway.",
		},
	},
})
