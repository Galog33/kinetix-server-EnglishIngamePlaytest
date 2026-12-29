-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Tibia Anniversary, as players tell on TibiaWiki: cyclopes, wolves, trolls and
-- bears leave old rags. With thirty of them used on the sewing table of the
-- sorcerer guild of Thais, pinata dragons appear around the city for an hour
-- and everyone learns 15% more.
-- ASSUMED(15.40): how often they leave a rag, that a killed dragon comes back
-- after some minutes, and that rags used during a party count for the next.
local gathering = include("events/gathering")
local rules = system("events/parties").tibia_anniversary
local at = world.position
local MINUTE = 60

local RAG, SEWING_TABLE, TABLE_AT = 24415, 24414, at(32300, 32261, 7)
local RAGS, NAME = "tibia_anniversary.rags", "tibia anniversary"
local REFILL = 15 * MINUTE
local PLACES = {
	at(32276, 32280, 7), at(32240, 32277, 7), at(32264, 32306, 7), at(32263, 32325, 7),
	at(32238, 32332, 7), at(32236, 32345, 7), at(32267, 32353, 7), at(32248, 32366, 7),
	at(32271, 32377, 7), at(32286, 32411, 7), at(32319, 32402, 7), at(32333, 32383, 7),
	at(32361, 32385, 7), at(32321, 32411, 7), at(32349, 32411, 7), at(32373, 32422, 7),
	at(32386, 32406, 7), at(32393, 32391, 7), at(32383, 32373, 7), at(32417, 32371, 7),
	at(32429, 32394, 7), at(32302, 32378, 7), at(32292, 32358, 7), at(32328, 32353, 7),
	at(32368, 32346, 7), at(32393, 32344, 7), at(32445, 32334, 7), at(32417, 32336, 7),
	at(32390, 32324, 7), at(32360, 32316, 7), at(32353, 32332, 7), at(32328, 32341, 7),
	at(32333, 32315, 7), at(32300, 32326, 7), at(32445, 32290, 7), at(32468, 32272, 7),
	at(32487, 32251, 7), at(32505, 32237, 7), at(32479, 32217, 7), at(32465, 32200, 7),
	at(32454, 32188, 7), at(32453, 32158, 7), at(32481, 32174, 7), at(32503, 32194, 7),
	at(32515, 32181, 7), at(32498, 32142, 7), at(32517, 32141, 7), at(32518, 32106, 7),
	at(32529, 32088, 6), at(32529, 32088, 7), at(32481, 32110, 7), at(32467, 32107, 7),
	at(32430, 32136, 7), at(32439, 32114, 7), at(32424, 32100, 7), at(32400, 32106, 7),
	at(32373, 32107, 7), at(32384, 32119, 7), at(32340, 32117, 7), at(32293, 32115, 7),
	at(32261, 32117, 7), at(32243, 32113, 7), at(32232, 32124, 7), at(32224, 32114, 7),
	at(32277, 32139, 7), at(32269, 32156, 7), at(32296, 32170, 7), at(32313, 32133, 7),
	at(32322, 32157, 7), at(32345, 32154, 7), at(32418, 32355, 7), at(32292, 32277, 7),
	at(32389, 32302, 7), at(32413, 32272, 7),
}

local is_on, dragons = false, nil -- by the number of the place, while they are there

local function rags()
	return world.data(RAGS) or 0
end

local function fill()
	for index, place in ipairs(PLACES) do
		if not (dragons[index] and dragons[index]:exists()) then
			dragons[index] = world.monster("Pinata Dragon", place)
		end
	end
end

local begin

local function finish()
	local left = {}
	for _, dragon in pairs(dragons) do
		left[#left + 1] = dragon
	end
	dragons = nil
	gathering.disperse(left)
	world.end_experience(NAME)
	begin()
end

-- A party, if there are enough rags for it and none goes on.
function begin()
	if dragons or rags() < rules.rags then
		return
	end
	world.set_data(RAGS, rags() - rules.rags)
	dragons = {}
	gathering.announce("Strange cuddly dragons are seen all around Thais... Partytime!")
	world.give_experience(NAME, { percent = rules.experience })
	fill()
	local lasts = rules.party_minutes * MINUTE
	for passed = REFILL, lasts - 1, REFILL do
		after(passed * 1000, fill)
	end
	after(lasts * 1000, finish)
end

on.use({
	type = RAG,
	run = function(use)
		local target = use.target
		if not is_on or not target or not target:is_item() or target:type() ~= SEWING_TABLE then
			return false
		end
		use.item:remove(1)
		world.effect(use.at, "green magic")
		world.set_data(RAGS, rags() + 1)
		begin()
	end,
})

on.startup(function()
	is_on = world.has_event("Tibia Anniversary")
	if is_on then
		gathering.more_loot({ "Cyclops", "Wolf", "Troll", "Bear" }, { RAG }, rules.rag_chance)
		world.create(SEWING_TABLE, 1, TABLE_AT)
		begin()
	end
end)
