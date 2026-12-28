-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Cults of Tibia: the way to each of the seven bosses. The fights are in
-- `scripts/fights/cults_of_tibia.lua`.
-- ASSUMED(15.40): the times and the numbers, as players tell them.
local passages = include("quests/passages")
local places = include("quests/places")
local hunts = include("quests/hunts")
local at = world.position
local QUEST = "U11_40.CultsOfTibia."
local MINUTE = 60 * 1000

-- Something a player steps on and may only pass if `may` says so. Monsters
-- never do.
local function guard(tiles, may)
	on.step_in({
		position = tiles,
		run = function(step)
			local player = step.creature
			local passes, text = false, nil
			if player:is_player() then
				passes, text = may(player)
				if text then
					player:message(text)
				end
			end
			if not passes then
				player:teleport(step.from)
			end
		end,
	})
end

---------------------------------------------------------- before every boss

for name, way in pairs({
	["The False God"] = { at(33176, 31894, 15), at(33166, 31894, 15) },
	["Ravenous Hunger"] = { at(33125, 31950, 15), at(33136, 31948, 15) },
	["Essence of Malice"] = { at(33096, 31963, 15), at(33095, 31953, 15) },
	["The Souldespoiler"] = { at(33114, 31887, 15), at(33131, 31899, 15) },
	["The Source Of Corruption"] = { at(33072, 31871, 15), at(33078, 31889, 15) },
	["The Armored Voidborn"] = { at(33178, 31845, 15), at(33164, 31866, 15) },
}) do
	passages.open({
		position = way[1], to = way[2],
		may = function(player)
			local left = player:boss_wait_left(name)
			return left <= 0, ("You need to wait %s before facing %s again."):format(world.in_words(left), name)
		end,
	})
end

passages.open({ position = at(33085, 31963, 15), to = at(32349, 31668, 10) })
passages.open({ position = at(32351, 31679, 8), to = at(32403, 31813, 8) })
passages.open({ position = at(33167, 31930, 12), to = at(33182, 31837, 15) })
passages.open({ position = at(33183, 31837, 15), to = at(33168, 31930, 12) })

------------------------------------------------- the minotaurs: fifty of them

local MINOTAURS = 50

hunts.each({
	monster = { "Minotaur Cult Follower", "Minotaur Cult Prophet", "Minotaur Cult Zealot" },
	party = true,
	run = function(player)
		local quest = QUEST .. "Minotaurs.JamesfrancisTask"
		if player:has_begun(quest) and player:quest(quest) < MINOTAURS then
			player:set_quest(quest, player:quest(quest) + 1)
		end
	end,
})

------------------------------------------------- the orcs: three rifts

local function rift(stage, look, tiles, passes, stays)
	guard(tiles, function(player)
		local quest = QUEST .. "Orcs.LookType"
		if player:quest(quest) >= stage then
			return true
		elseif player:outfit().lookType ~= look then
			return false, stays
		end
		player:set_quest(quest, stage)
		return true, passes
	end)
end

rift(1, 5, world.between(at(33135, 31859, 10), at(33136, 31859, 10)),
	"Due to the strength of an orc you are able to pass this rift.",
	"You need the strength of an orc to pass this rift.")
rift(2, 2, world.between(at(33128, 31885, 11), at(33129, 31885, 11)),
	"With the help of the might of an orc warlord you are able to pass this rift.",
	"You need the might of an orc warlord to pass this rift.")
rift(3, 6, world.between(at(33175, 31923, 12), at(33177, 31923, 12)),
	"With the help of the wisdom of an orc shaman you are able to pass this rift.",
	"You need the wisdom of an orc shaman to pass this rift.")

------------------------------------------------- life: the oasis

local LIFE = QUEST .. "Life.Mission"
local OASIS = 5560
local WATER = { at(33485, 32276, 10), at(33485, 32277, 10), at(33485, 32278, 10) }
local ANALYSER, COUNTERAGENT = 25305, 25304

on.step_in({
	action_id = OASIS,
	run = function(step)
		if step.creature:is_player() and step.creature:quest(LIFE) == 2 then
			step.creature:set_quest(LIFE, 3)
			step.creature:message("You have found a lovely oasis with green fauna and juicy fruit. "
				.. "You didn't expect that.")
		end
	end,
})

local function on_water(use)
	local target = use.target
	if target and target:is_item() then
		for _, place in ipairs(WATER) do
			if target:position() == place then
				return true
			end
		end
	end
	return false
end

on.use({
	type = ANALYSER,
	run = function(use)
		if not on_water(use) or use.player:quest(LIFE) ~= 4 then
			return false
		end
		use.player:set_quest(LIFE, 5)
		use.player:message("Well done! The water is analyzed.")
	end,
})

local STORM = {
	at(33488, 32234, 10), at(33488, 32235, 10), at(33482, 32229, 10), at(33483, 32228, 10), at(33481, 32235, 10),
	at(33482, 32234, 10), at(33492, 32234, 10), at(33491, 32227, 10), at(33492, 32226, 10),
}

on.use({
	type = COUNTERAGENT,
	run = function(use)
		if not on_water(use) or use.player:quest(LIFE) ~= 6 then
			return false
		end
		use.player:set_quest(LIFE, 7)
		use.player:teleport(at(33487, 32230, 10))
		for _, place in ipairs(STORM) do
			world.effect(place, "poff")
		end
		use.player:message("A sandstorm has destroyed almost all pillars. "
			.. "The effect of the counteragent worked different than expected.")
		use.player:message("The sandstorm has not only destroyed the oasis, "
			.. "but also revealed some paving tiles and a lever.")
	end,
})

-- The oasis, or what is left of it once the storm came.
passages.open({
	action_id = 5517,
	to = function(player)
		return player:quest(LIFE) < 7 and at(33474, 32281, 10) or at(33479, 32235, 10)
	end,
	may = function(player)
		local left = player:boss_wait_left("The Sandking")
		return left <= 0, ("You need to wait %s to face this boss again."):format(world.in_words(left))
	end,
})

guard(at(33296, 32291, 11), function(player)
	return player:quest(LIFE) >= 1 or player:quest(QUEST .. "MotA.Mission") >= 1, "You can't go there yet."
end)

------------------------------------------------- prosperity: the museum

local MUSEUM = QUEST .. "MotA.Mission"
local LOUPE = 25306

on.use({
	action_id = 5522,
	run = function(use)
		local player = use.player
		if player:quest(MUSEUM) ~= 2 then
			return false
		end
		player:set_quest(MUSEUM, 3)
		for _, line in ipairs({
			"Dear curator, this recently opened museum is a really nice place to be.",
			"But wait! What about the empty space in front of you? What a pity!",
			"It seems that somebody has removed one of the beautiful pictures. "
				.. "But come on! You have the money and we need it.",
			"So for a small expense allowance you'll get it back. "
				.. "Just talk to Iwar in Kazordoon for further information.",
			"Ask him: Has the cat got your tongue?",
		}) do
			player:message(line)
		end
	end,
})

on.use({
	action_id = 5523,
	run = function(use)
		local player = use.player
		if player:quest(MUSEUM) < 7 then
			player:message("This crate belongs to Angelo. You should talk to him before taking something out.")
		elseif player:quest(MUSEUM) > 7 then
			player:message("You already took the magnifier.")
		else
			local given, reason = player:give({ { LOUPE, 1 } })
			if not given then
				return player:refuse(reason)
			end
			player:set_quest(MUSEUM, 8)
			player:message("Perfect! You took a wonderful loupe from this crate.")
		end
	end,
})

local GENUINE = { [2622] = true, [2601] = true, [2596] = true, [2612] = true, [2618] = true }
local FAKE, FAKE_AT = 2613, at(33296, 32140, 8)

on.use({
	type = LOUPE,
	run = function(use)
		local target = use.target
		if not target or not target:is_item() then
			return false
		elseif GENUINE[target:type()] then
			use.player:message("Nothing special. This picture looks genuine.")
		elseif target:type() == FAKE and target:position() == FAKE_AT and use.player:quest(MUSEUM) == 8 then
			use.player:set_quest(MUSEUM, 9)
			use.player:message("This is it. It looks like it was painted by a child!")
		else
			return false
		end
		world.effect(target:position(), "poff")
	end,
})

-- The lever sets the stones that tell the number, from 0 to 5 each.
local STONE, FIRST_COLUMN = 15487, 33300
local STONE_ROWS = { 32144, 32146, 32148 }
local LEVER_TURNS = { [9110] = 9111, [9111] = 9110 }

on.use({
	action_id = 5520,
	run = function(use)
		local player = use.player
		if player:quest(MUSEUM) ~= 12 and player:quest(MUSEUM) ~= 13 then
			world.effect(player:position(), "poff")
			return false
		end
		for index, row in ipairs(STONE_ROWS) do
			local digit = math.random(0, 5)
			for column = 0, 5 do
				places.take(STONE, at(FIRST_COLUMN + column, row, 10))
			end
			places.put(STONE, at(FIRST_COLUMN + digit, row, 10))
			world.effect(at(FIRST_COLUMN + digit, row, 10), "poff")
			player:set_quest(QUEST .. "MotA.Stone" .. index, digit)
		end
		player:forget_quest(QUEST .. "MotA.AccessDoorGareth")
		player:set_quest(MUSEUM, 13)
		use.item:become(LEVER_TURNS[use.item:type()] or use.item:type())
	end,
})

------------------------------------------------- the humans: withered souls

-- The wall of the graveyard, which moves for a while.
local WALL, WALL_AT, BEHIND_WALL = 1295, at(32396, 31806, 8), at(32396, 31807, 8)

on.use({
	action_id = 5524,
	run = function(use)
		if not places.take(WALL, WALL_AT) then
			world.effect(use.player:position(), "poff")
			return
		end
		world.effect(WALL_AT, "poff")
		use.player:message("You hear a loud grinding sound not very far from you. "
			.. "Something very heavy seems to have moved.")
		after(5 * MINUTE, function()
			places.clear(WALL_AT, BEHIND_WALL)
			places.put(WALL, WALL_AT)
		end)
	end,
})

local SOULS_NEEDED, REMAINS_LAST = 10, 20 * 1000
local REMAINS = {
	[25777] = { quest = "Humans.Decaying", effect = "green spark", soul = "decaying" },
	[25778] = { quest = "Humans.Vaporized", effect = "blue spark", soul = "withering" },
}

on.death({
	monster = { "Cult Believer", "Cult Enforcer", "Cult Scholar" },
	run = function(event)
		local remains = world.create(math.random(25777, 25778), 1, event.position)
		after(REMAINS_LAST, function()
			if remains and remains:exists() then
				remains:remove()
			end
		end)
	end,
})

for type, remains in pairs(REMAINS) do
	on.step_in({
		type = type,
		run = function(step)
			local player, quest = step.creature, QUEST .. remains.quest
			if not player:is_player() then
				return
			end
			for _, begun in ipairs({ QUEST .. "Questline", QUEST .. "Humans.Mission" }) do
				if player:quest(begun) < 1 then
					player:set_quest(begun, 1)
				end
			end
			if player:quest(quest) >= SOULS_NEEDED then
				player:message("The power of these souls is now within you. You cannot absorb any more souls.")
			elseif step.item:remove() then
				player:set_quest(quest, player:quest(quest) + 1)
				world.effect(step.position, remains.effect)
				player:say(("You absorb the energetic remains of this %s soul. Its power is very fragile and fleeting.")
					:format(remains.soul))
			end
		end,
	})
end

local function barrier(tiles, quest)
	guard(tiles, function(player)
		if player:quest(QUEST .. quest) < SOULS_NEEDED then
			return false, "The combined powers of decaying souls roaming these halls may help breach this barrier, "
				.. "it needs but a vessel to bind them."
		end
		world.effect(player:position(), "energy hit")
		return true, "With you being the vessel binding the power of withered souls, you step through the magic barrier."
	end)
end

barrier(world.between(at(32350, 31657, 8), at(32352, 31657, 8)), "Humans.Decaying")
barrier(world.between(at(32327, 31692, 9), at(32328, 31692, 9)), "Humans.Vaporized")

------------------------------------------------- the misguided: the amulet

local MISGUIDED = QUEST .. "Misguided."
local AMULET, GLOWING, NECK = 25296, 25297, 2
local TO_CHARGE, CHARGE_WITHIN = 10, 5 * MINUTE
local EXORCISMS = 5
local PARALYSED = { ["Misguided Bully"] = 25298, ["Misguided Thief"] = 25299 }

local charging = {} -- by the number of the player: what tells one charge from the next

local function begin_charge(player)
	local number, charge = player:number(), {}
	charging[number] = charge
	after(CHARGE_WITHIN, function()
		if charging[number] ~= charge then
			return
		end
		charging[number] = nil
		local amulet = player:exists() and player:worn(NECK)
		if amulet and amulet:type() == AMULET then
			player:set_quest(MISGUIDED .. "Monsters", 0)
			amulet:move_to(player:position())
			player:message("The amulet fell off. You took too long to recharge it. "
				.. "Whatever power it accumulated is now lost.")
		end
	end)
end

on.worn({
	type = AMULET,
	run = function(event)
		local player, mission = event.player, event.player:quest(MISGUIDED .. "Mission")
		if event.slot ~= NECK or mission < 2 or mission > 3 then
			return
		end
		charging[player:number()] = nil
		player:set_quest(MISGUIDED .. "Monsters", 0)
		if mission == 2 then
			player:set_quest(MISGUIDED .. "Mission", 3)
		end
		player:message("The amulet burns your skin. It hungers for energy right now, "
			.. "gather a large amount of energy as fast as possible to charge it.")
	end,
})

hunts.each({
	monster = { "Misguided Bully", "Misguided Thief" },
	party = true,
	run = function(player)
		local amulet, quest = player:worn(NECK), MISGUIDED .. "Monsters"
		if player:quest(MISGUIDED .. "Mission") ~= 3 or not amulet or amulet:type() ~= AMULET then
			return
		end
		local killed = player:quest(quest) + 1
		player:set_quest(quest, killed)
		if killed >= TO_CHARGE then
			charging[player:number()] = nil
			player:set_quest(quest, 0)
			amulet:become(GLOWING)
			player:message("The amulet you are wearing suddenly feels quite cool and emits a strange light.")
		elseif not charging[player:number()] then
			begin_charge(player)
		end
	end,
})

-- The hideout looks rich, until an amulet shows what it is.
local HIDEOUT = world.region({
	areas = { { 32523, 32323, 32573, 32477, 10 }, { 32512, 32364, 32526, 32474, 10 } },
})
local MAPS = "world/quest/cults_of_tibia/misguided/"
local REALITY_LASTS = 15 * 1000
local seen_through

local function see_through()
	if seen_through then
		cancel(seen_through)
	else
		world.lay_map(MAPS .. "reality.otbm")
	end
	seen_through = after(REALITY_LASTS, function()
		seen_through = nil
		world.lay_map(MAPS .. "illusion.otbm")
	end)
end

on.use({
	type = GLOWING,
	run = function(use)
		local target = use.target
		local statue = target and not target:is_item() and target:is_monster() and PARALYSED[target:name()]
		if not statue or not use.item:become(AMULET) then
			return false
		end
		local place = target:position()
		target:vanish()
		local paralysed = world.create(statue, 1, place)
		after(MINUTE, function()
			if paralysed and paralysed:exists() then
				paralysed:remove()
			end
		end)
		if world.monster("Misguided Shadow", place) then
			world.effect(place, "teleport")
		end
		use.player:message(("You paralyse the %s and the amulet reveals the true face of the creature behind "
			.. "the possession of this misguided creature."):format(statue == 25298 and "bully" or "thief"))
		if HIDEOUT:contains(place) then
			see_through()
		end
	end,
})

hunts.each({
	monster = "Misguided Shadow",
	party = true,
	run = function(player)
		local quest = MISGUIDED .. "Exorcisms"
		if player:quest(MISGUIDED .. "Mission") == 3 and player:quest(quest) < EXORCISMS then
			player:set_quest(quest, player:quest(quest) + 1)
		end
	end,
})

guard(world.between(at(32527, 32468, 10), at(32538, 32468, 10)), function(player)
	if player:quest(MISGUIDED .. "Exorcisms") < EXORCISMS then
		return false
	end
	world.effect(player:position(), "energy hit")
	return true, "As you cross the threshold in to the inner sanctuary of the cult of the Misguided, "
		.. "you feel an eerie presence all around you."
end)

------------------------------------------------- the barkless: three trials

-- Each trial has steps: 1 once the player stood it long enough, 2 with the
-- mark of it, which lasts a minute, and 3 once it is passed for good.
local BARKLESS = QUEST .. "Barkless."
local MARK_LASTS, FEELS_EVERY = MINUTE, 2

-- `tells` says something after so many seconds, and as the last of them passes
-- the player is ready.
local function trial(given)
	local region, quest = world.region({ areas = given.areas }), BARKLESS .. given.quest
	local inside = {}

	local function feel(player, visit, seconds)
		after(FEELS_EVERY * 1000, function()
			if inside[player:number()] ~= visit or not player:exists() or not region:contains(player:position()) then
				return
			end
			seconds = seconds + FEELS_EVERY
			world.effect(player:position(), given.effect)
			if seconds == given.stands then
				if player:quest(quest) == 0 and (not given.may or given.may(player)) then
					player:set_quest(quest, 1)
					player:message(given.ready)
					if given.opens then
						player:set_quest(BARKLESS .. given.opens, 1)
					end
				end
			elseif seconds < given.stands and seconds % 30 == 0 then
				player:message(given.feels)
			end
			feel(player, visit, seconds)
		end)
	end

	region:on_enter(function(player)
		if player:is_player() then
			local visit = {}
			inside[player:number()] = visit
			player:message(given.enters)
			feel(player, visit, 0)
		end
	end)
	region:on_leave(function(player)
		if player:is_player() then
			inside[player:number()] = nil
			if given.leaves and given.is_out(player:position()) then
				player:message(given.leaves)
			end
		end
	end)

	on.step_in({
		position = given.mark_at,
		run = function(step)
			local player = step.creature
			if not player:is_player() or player:quest(quest) ~= 1 then
				return
			end
			player:set_quest(quest, 2)
			player:message(given.marked)
			after(MARK_LASTS, function()
				if player:exists() and player:quest(quest) == 2 then
					player:set_quest(quest, 0)
					player:message(given.fades)
				end
			end)
		end,
	})
	-- Who left with the mark, or before getting it, begins again.
	on.login(function(player)
		if player:quest(quest) == 2 then
			player:set_quest(quest, 0)
		end
	end)
end

local function passed(player, quest)
	return player:quest(BARKLESS .. quest) == 3
end

local function threshold(place, quest, of)
	on.step_in({
		position = place,
		run = function(step)
			local player = step.creature
			if not player:is_player() or player:quest(BARKLESS .. quest) ~= 2 then
				return
			end
			player:set_quest(BARKLESS .. quest, 3)
			player:message(("You are now ready to prove your worth. Take heart and cross the threshold of %s."):format(of))
			if passed(player, "Tar") and passed(player, "Sulphur") and player:quest(BARKLESS .. "Mission") < 2 then
				player:set_quest(BARKLESS .. "Mission", 2)
			end
		end,
	})
end

trial({
	quest = "Tar", opens = "TarAccessDoor", stands = 90,
	areas = { { 32737, 31489, 32761, 31512, 8 } },
	effect = "burning", mark_at = at(32750, 31508, 8),
	enters = "As you enter the tar pits, you feel the heat around you rising dramatically. "
		.. "Survive the heat long enough to prove worthy.",
	feels = "Your body is heating up, the air around you is flickering.",
	ready = "The heat is now unbearable, the blood in your body feels like lava. "
		.. "There's almost no strength left in you - act quickly!",
	marked = "Embrace the stigma of bad fortune. The tar does not feel so hot anymore. You passed the tar trial.",
	fades = "The tar covering you has cooled down and fell off for the most part. Your body is not heated up anymore.",
})
threshold(at(32746, 31469, 8), "Tar", "tar")

trial({
	quest = "Sulphur", opens = "SulphurAccessDoor", stands = 90,
	areas = { { 32647, 31479, 32710, 31519, 8 } },
	effect = "yellow rings", mark_at = at(32680, 31485, 8),
	may = function(player) return passed(player, "Tar") end,
	enters = "As you enter the sulphur pits, you feel the dry, burning vapours of the sulphur all around you. "
		.. "Prove worthy, survive the acid.",
	feels = "The sulphur is burning your skin. You almost feel your body melting away in acid.",
	ready = "The acid burning is now unbearable, your skin feels like a sieve. "
		.. "There's almost no strength left in you - act quickly!",
	marked = "Embrace the stigma of vanity. The sulphur does not burn your skin anymore. You passed the trial.",
	fades = "The acid covering you has cooled down and fell off for the most part. Your body is not heated up anymore.",
})
threshold(at(32664, 31504, 8), "Sulphur", "sulphur")

local CAVERN_ENDS = 31440
trial({
	quest = "Ice", stands = 120,
	areas = { { 32677, 31393, 32722, CAVERN_ENDS, 8 }, { 32696, 31429, 32728, 31435, 8 } },
	effect = "giant ice", mark_at = at(32698, 31405, 8),
	may = function(player) return passed(player, "Tar") and passed(player, "Sulphur") end,
	enters = "As you enter the icy cavern, you feel an unnatural frostiness. "
		.. "The ice cold air stings in your face. Survive and prove worthy.",
	feels = "Your body temperature sinks. You can see your breath freezing in the cold.",
	ready = "The icy cold is grasping to you. You can barely move anymore.",
	marked = "You are now washed and ready to purify yourself in the chambers of purification.",
	fades = "You took so long. You are no longer purified.",
	leaves = "A bit of warmth returns to your body as you leave the icy cavern.",
	is_out = function(position) return position.y > CAVERN_ENDS end,
})

-- Beyond the pits, only who passed the trial goes on.
for quest, way in pairs({
	Tar = { world.between(at(32736, 31450, 8), at(32736, 31452, 8)), "You traverse the tar unharmed." },
	Sulphur = { world.between(at(32717, 31443, 8), at(32717, 31445, 8)), "You traverse the sulphur unharmed." },
}) do
	guard(way[1], function(player)
		world.effect(player:position(), "poff")
		if not passed(player, quest) then
			return false, "You are not ready yet."
		end
		return true, way[2]
	end)
end

-- Whoever is washed freezes to death, or so it seems.
local DEAD_MAN, DEAD_WOMAN = 4240, 4247
local LAST_WORDS = {
	"You were killed by something evil and others.",
	"You are still blessed with Wisdom of Solitude, Spark of the Phoenix, Fire of the Suns, Spiritual Shielding, "
		.. "Embrace of Tibia, Heart of the Mountain, Blood of the Mountain, and Twist of Fate.",
	"You lost 0 experience and 0.00% of all of your skills.",
	"You did not lose any items.",
	"The cold has all but disappeared from your body and you're getting warmer. "
		.. "You need to renew all preparations for purification.",
}

on.step_in({
	action_id = 5533,
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		elseif player:quest(BARKLESS .. "Ice") ~= 2 then
			player:teleport(step.from)
			return
		end
		player:set_quest(BARKLESS .. "Ice", 3)
		player:set_quest(BARKLESS .. "Death", 1)
		player:set_quest(BARKLESS .. "AccessDoor", 1)
		if player:quest(BARKLESS .. "Mission") < 3 then
			player:set_quest(BARKLESS .. "Mission", 3)
		end
		player:cure()
		local dead = player:is_male() and DEAD_MAN or DEAD_WOMAN
		player:disguise_as_item(dead)
		world.create(dead, 1, step.position)
		player:set_health(1)
		for _, line in ipairs(LAST_WORDS) do
			player:message(line)
		end
		player:show_death()
	end,
})

local function wake_up(player)
	if player:quest(BARKLESS .. "Death") == 1 then
		player:set_quest(BARKLESS .. "Death", 0)
		player:heal(player:max_health())
		player:fill_mana(player:max_mana())
		player:end_disguise()
		player:teleport(world.town(player:town()).temple)
	end
end
on.come_back(wake_up)
on.login(wake_up)

------------------------------------------------- the barkless: their symbols

local SYMBOLS_NEEDED = 10
local OBJECT = { at(32740, 31494, 9), at(32741, 31494, 9) }
local SYMBOLS = {
	at(32731, 31531, 9), at(32739, 31489, 9), at(32739, 31507, 9), at(32761, 31518, 9), at(32720, 31545, 8),
	at(32745, 31423, 8), at(32742, 31410, 8), at(32685, 31430, 8), at(32746, 31462, 8), at(32683, 31537, 9),
	at(32745, 31523, 9),
}

for index, place in ipairs(SYMBOLS) do
	local mark = 2 ^ (index - 1)
	on.use({
		position = place,
		run = function(use)
			local player = use.player
			local touched, count = player:quest(BARKLESS .. "Temp"), player:quest(BARKLESS .. "Objects")
			if count >= SYMBOLS_NEEDED or math.floor(touched / mark) % 2 == 1 then
				return false
			end
			count = count + 1
			player:set_quest(BARKLESS .. "Temp", touched + mark)
			player:set_quest(BARKLESS .. "Objects", count)
			if count < SYMBOLS_NEEDED then
				player:message("Your body reacts to this strange green substance as you reach out to touch it. "
					.. "You feel an urge for more of this energy.")
				return
			end
			if player:quest(BARKLESS .. "Mission") < 4 then
				player:set_quest(BARKLESS .. "Mission", 4)
			end
			player:message("You gathered an impressive amount of power from simply touching the strange green symbols "
				.. "of the Barkless. But how...?")
		end,
	})
end

on.use({
	position = OBJECT,
	run = function(use)
		local player = use.player
		if player:quest(BARKLESS .. "Mission") ~= 4 then
			return false
		end
		player:set_quest(BARKLESS .. "Mission", 5)
		player:set_quest(BARKLESS .. "BossAccessDoor", 1)
		for _, list in ipairs({ SYMBOLS, OBJECT }) do
			for _, place in ipairs(list) do
				world.effect(place, "yellow energy")
			end
		end
		player:message("The strange symbol in the wall in the back glows violently.")
		player:message("The cult object just lies there quietly. The dangerous area around it has been all but dissolved.")
		player:message("As you reach out to touch the cult object, a surge of energy bursts from the skull. "
			.. "You banished its power.")
	end,
})
