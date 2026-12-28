-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Threatened Dreams: how far each of its stories is, what the monsters of the
-- nightmare are worth, and the three lights that hold the barrier of Feyrist.
-- Its places are in `scripts/quests/threatened_dreams.lua`.
local storyline = include("quests/storyline")
local at = world.position
local QUEST = "U11_40.ThreatenedDreams."

local dreams = {
	QUEST = QUEST,
	NIGHTMARES = 200, -- to be killed for Maelyrra
	FAIRIES = 5, FEATHERS = 5,
	TALISMAN = 25295, -- of the fae, to talk with animals
	animals = storyline.new(QUEST .. "Mission01.", "1"),
	intruders = storyline.new(QUEST .. "Mission02.", "1"),
	couple = storyline.new(QUEST .. "Mission03.", "1"),
}

function dreams.begin(player)
	if player:quest(QUEST .. "QuestLine") < 1 then
		player:set_quest(QUEST .. "QuestLine", 1)
	end
end

-- The three vessels: `empty`, `full` and, for whoever saved Feyrist, `worn`
-- for good. Each is filled in `area` by night or by day and emptied over five
-- `sources`. The rest is what the player reads.
dreams.lights = {
	{
		empty = 25729, full = 25730, worn = 25975, by_night = true, effect = "thunder",
		area = { 33518, 32209, 33527, 32215, 7 },
		sources = { at(33386, 32215, 7), at(33511, 32320, 6), at(33518, 32193, 7), at(33549, 32219, 7), at(33597, 32182, 7) },
		mark = "MoonMirrorPos0",
		nothing = "The moon is not shining. Wait for the night.",
		filled = "The mirror is shining with the moonlight now.",
		too_early = "The moon has to be shining. Wait for the night.",
		infused = "As soon as you're touching the moon sculpture with the mirror the sculpture is infused with moonlight. ",
		last = "This was the last sculpture.",
	},
	{
		empty = 25731, full = 25732, worn = 25976, by_night = true, effect = "hit area",
		area = { 33526, 32298, 33532, 32303, 4 },
		sources = { at(33442, 32201, 7), at(33458, 32299, 7), at(33562, 32256, 7), at(33541, 32244, 7), at(33529, 32187, 7) },
		mark = "StarlightPos0",
		nothing = "You are rubbing the opaque glass of the vial but nothing happens.",
		filled = "The vial is glittering with starlight now.",
		too_early = "The stars have to be glittering in order to strengthen the barrier. Wait for the night.",
		infused = "As soon as you're pouring out the vial over the dreambird tree the plant is infused with starlight. ",
		last = "This was the last tree.",
	},
	{
		empty = 25733, full = 25734, worn = 25977, by_night = false, effect = 182,
		area = { 33508, 32163, 33522, 32173, 7 },
		sources = { at(33419, 32242, 7), at(33484, 32192, 7), at(33546, 32155, 7), at(33547, 32206, 7), at(33568, 32243, 7) },
		mark = "SunCatcherPos0",
		nothing = "You are rubbing the gem in the sun catcher's centre but nothing happens.",
		filled = "The sun catcher is shining with sunlight now.",
		too_early = "The sun has to be shining in order to strengthen the barrier. Wait for the day.",
		infused = "As soon as you're placing the sun catcher on the stone the pattern of the mosaic is infused with sunlight. ",
		last = "This was the last mosaic.",
	},
}

-- How many of the sources of a light still wait for this player.
function dreams.sources_left(player, light)
	local left = 0
	for number in ipairs(light.sources) do
		if dreams.intruders.get(player, light.mark .. number) < 1 then
			left = left + 1
		end
	end
	return left
end

function dreams.barrier_holds(player)
	for _, light in ipairs(dreams.lights) do
		if dreams.sources_left(player, light) > 0 then
			return false
		end
	end
	return true
end

function dreams.has_all_lights(player)
	for _, light in ipairs(dreams.lights) do
		if player:carries(light.full) < 1 then
			return false
		end
	end
	return true
end

-- Whether the demon and enough of its nightmares fell.
function dreams.nightmares_are_over(player)
	local get = dreams.intruders.get
	return get(player, "KroazurKill") >= 1
		and get(player, "EnfeebledCount") + get(player, "FrazzlemawsCount") >= dreams.NIGHTMARES
end

function dreams.fairies_are_free(player)
	return dreams.intruders.get(player, "FairiesCounter") >= dreams.FAIRIES
		and dreams.intruders.get(player, "DarkMoonMirror") >= 1
end

return dreams
