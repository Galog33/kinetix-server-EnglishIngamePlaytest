-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The World Devourer, the end of the Heart of Destruction. Three teams fight
-- The Hunger, The Destruction and The Rage, and change places from time to
-- time. Once the three are dead together, everyone meets the World Devourer.
-- ASSUMED(15.40): the times and the marks, as players tell them or as Canary
-- has them.
local places = include("quests/places")
local passages = include("quests/passages")
local at = world.position
local QUEST = "U10_94.HeartOfDestruction."
local MINUTE, HOUR, DAY = 60, 3600, 24 * 3600

local SHIFTS_EVERY, SPARKS_EVERY = 30, 10
local CHARGES_NEEDED = 5
local HUB, REWARDS, HEART = at(32214, 31376, 14), at(32112, 31375, 14), at(32271, 31347, 14)
local WAY_OUT, CLOSED, OPEN = at(32281, 31348, 14), 23483, 23482

-- In the order the teams go through them.
local PARTS = {
	{ boss = "The Hunger", column = 32271, at = at(32244, 31372, 14), aside = at(32244, 31369, 14),
		arrives = at(32244, 31381, 14), area = { 32233, 31360, 32256, 31384, 14 }, to_heart = at(32271, 31357, 14) },
	{ boss = "The Rage", column = 32273, at = at(32299, 31372, 14), aside = at(32299, 31369, 14),
		arrives = at(32299, 31381, 14), area = { 32288, 31360, 32311, 31384, 14 }, to_heart = at(32273, 31357, 14) },
	{ boss = "The Destruction", column = 32272, at = at(32271, 31316, 14), aside = at(32271, 31313, 14),
		arrives = at(32271, 31325, 14), area = { 32260, 31304, 32283, 31328, 14 }, to_heart = at(32272, 31357, 14) },
}
local HEART_AREA = { 32260, 31336, 32283, 31360, 14 }
local SPARKS = { at(32268, 31341, 14), at(32275, 31342, 14), at(32269, 31352, 14), at(32277, 31351, 14) }

local part_of_column, areas = {}, { HEART_AREA }
for index, part in ipairs(PARTS) do
	part.region = world.region({ areas = { part.area } })
	part_of_column[part.column], areas[#areas + 1] = index, part.area
end
local heart = world.region({ areas = { HEART_AREA } })
local standing, arrivals = world.between(at(32271, 31374, 14), at(32273, 31378, 14)), {}
for index, place in ipairs(standing) do
	arrivals[index] = PARTS[part_of_column[place.x]].arrives
end

local function is_alive(monster)
	return monster ~= nil and monster:exists() and monster:health() > 0
end

local function bring_part(room, part)
	part.monster = room:bring(part.boss, part.at)
end

------------------------------------------------------------------ the heart

-- The dead ones come back, a few at a time.
local function keep_sparks(room, sparks)
	for index, place in ipairs(SPARKS) do
		if not is_alive(sparks[index]) then
			sparks[index] = room:bring("Spark of Destruction", place)
		end
	end
	room:later(SPARKS_EVERY, function() keep_sparks(room, sparks) end)
end

local function open_heart(room)
	for _, part in ipairs(PARTS) do
		for _, player in ipairs(part.region:players()) do
			player:teleport(part.to_heart)
			world.effect(part.to_heart, "teleport")
		end
		part.region:remove_monsters()
	end
	heart:message("With the Rage, Hunger and Destruction gone, you're sucked into the heart of destruction!!"
		.. " THE WORLD DEVOURER AWAITS YOU!")
	room:bring("World Devourer", HEART)
	keep_sparks(room, {})
	room:leaves_in(30 * MINUTE)
end

------------------------------------------------------------------ the shifts

local function shift(room)
	local fallen = 0
	for _, part in ipairs(PARTS) do
		fallen = fallen + (is_alive(part.monster) and 0 or 1)
	end
	if fallen == #PARTS then
		return open_heart(room)
	end
	local teams = {}
	for index, part in ipairs(PARTS) do
		teams[index] = part.region:players()
	end
	for index, part in ipairs(PARTS) do
		-- Out of the way of those who come.
		for _, monster in ipairs(part.region:monsters()) do
			monster:teleport(part.aside)
		end
		if not is_alive(part.monster) then
			bring_part(room, part)
		end
		for _, player in ipairs(teams[(index - 2) % #PARTS + 1]) do
			player:teleport(part.at)
			player:message("A polarity shift moves you into another part of the heart of destruction.")
			world.effect(part.at, "teleport")
		end
	end
	room:later(SHIFTS_EVERY, function() shift(room) end)
end

---------------------------------------------------------------- the disruptions

local GROWS = { ["Disruption"] = { "Charged Disruption", 12 }, ["Charged Disruption"] = { "Overcharged Disruption", 18 } }
local LOOKS_EVERY = 2

-- One left alive for too long gets stronger, twice.
local function charge_disruptions(room, ages)
	local now = {}
	for kind, grows in pairs(GROWS) do
		for _, monster in ipairs(room.region:monsters(kind)) do
			local key = kind .. monster:number()
			now[key] = (ages[key] or 0) + LOOKS_EVERY
			if now[key] > grows[2] then
				monster:become(grows[1])
				now[key] = nil
			end
		end
	end
	room:later(LOOKS_EVERY, function() charge_disruptions(room, now) end)
end

--------------------------------------------------------------------- the greeds

-- The vortex in the middle of a room changes as one of these steps on it.
-- Greeds, which nothing hurts, are gone if they come to it then.
local QUIET, GREEDY = 23469, 23470
local GREEDY_FOR = 20
local WAKES = { ["The Hunger"] = true, ["World Devourer"] = true }

on.step_in({
	type = { QUIET, GREEDY },
	run = function(step)
		local creature, place = step.creature, step.position
		if not creature:is_monster() then
			return
		elseif step.item:type() == GREEDY and creature:name() == "Greed" then
			world.effect(place, "poff")
			-- It is still on its way there.
			after(0, function()
				if creature:exists() then
					creature:vanish()
				end
			end)
		elseif step.item:type() == QUIET and WAKES[creature:name()] then
			step.item:become(GREEDY)
			after(GREEDY_FOR * 1000, function() places.change(GREEDY, QUIET, place) end)
		end
	end,
})

----------------------------------------------------------------------- the room

world.boss_room({
	boss = "World Devourer", ends_with = "World Devourer",
	action_id = 14332,
	places = standing, arrives = arrivals,
	areas = areas, exit = at(32208, 31372, 14),
	least = 3, wait = 13 * DAY + 20 * HOUR, time = 45 * MINUTE,
	team_may = function(team)
		local columns, count = {}, 0
		for _, player in ipairs(team) do
			local column = player:position().x
			count = count + (columns[column] and 0 or 1)
			columns[column] = true
		end
		return count == #PARTS, "You need at least 3 players, each in a column."
	end,
	may = function(player)
		return player:quest(QUEST .. "Charges") >= CHARGES_NEEDED,
			("You need %d charges of destruction to face the World Devourer."):format(CHARGES_NEEDED)
	end,
	began = function(room, _, team)
		for _, player in ipairs(team) do
			player:set_quest(QUEST .. "Charges", math.max(0, player:quest(QUEST .. "Charges") - CHARGES_NEEDED))
		end
		places.change(OPEN, CLOSED, WAY_OUT)
		for _, part in ipairs(PARTS) do
			bring_part(room, part)
		end
		charge_disruptions(room, {})
		room:later(SHIFTS_EVERY, function() shift(room) end)
	end,
	fell = function(room)
		for _, player in ipairs(heart:players()) do
			player:set_quest(QUEST .. "WorldDevourer", 1)
			player:achieve("Ender of the End")
		end
		heart:message("VICTORY! THE WORLD DEVOURER HAS FALLEN!")
		room:clear()
		places.change(CLOSED, OPEN, WAY_OUT)
	end,
})

passages.open({
	position = WAY_OUT,
	to = function() return places.find(OPEN, WAY_OUT) and REWARDS or HUB end,
})
