-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What musical instruments sound like.
local instruments = {}

local GREEN, BLUE, RED, YELLOW = "green sound", "blue sound", "red sound", "yellow sound"
instruments.LYRE = 2949
instruments.notes = {
	[2948] = GREEN, [2949] = GREEN, [2950] = GREEN, [2951] = BLUE, [2953] = BLUE, -- wooden flute, lyre, lute, bongo drum, panpipes
	[2954] = GREEN, [2955] = GREEN, [2956] = GREEN, -- fanfares
	[2958] = RED, [2959] = BLUE, [2960] = BLUE, [2961] = BLUE, [2962] = BLUE, -- war horn, pianos
	[2963] = BLUE, [2964] = BLUE, [2965] = GREEN, [2966] = RED, -- harp, didgeridoo, war drum
	[3219] = GREEN, [3252] = GREEN, [5786] = GREEN, -- post horns, wooden whistle
	[12602] = BLUE, -- small whistle
	[3103] = YELLOW, [3255] = GREEN, [3256] = GREEN, [3258] = GREEN, -- cornucopia, and those that cannot be taken along
	[3259] = BLUE, [3260] = GREEN, [3261] = BLUE,
}

-- A minstrel played five hundred times, and the song that opens the way to
-- Vashresamun.
local TIMES, PLAYED = 500, "minstrel.played"

function instruments.toward_minstrel(player, knows_the_song)
	if knows_the_song then
		player:collect_toward("Minstrel", "the song of Vashresamun", 2)
	end
	local played = player:data(PLAYED) or 0
	if played < TIMES then
		player:set_data(PLAYED, played + 1)
		if played + 1 == TIMES then
			player:collect_toward("Minstrel", "five hundred times", 2)
		end
	end
end

-- run(player, item) each time that someone plays, for who listens.
local listeners = {}
function instruments.heard(run)
	listeners[#listeners + 1] = run
end

function instruments.play(player, item)
	for _, run in ipairs(listeners) do
		run(player, item)
	end
	player:count_toward("Rockstar", 10000)
	instruments.toward_minstrel(player)
	world.effect(item:position(), instruments.notes[item:type()])
end

return instruments
