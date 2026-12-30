-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Deeplings, a world change of three stages. Everyone together takes it
-- further; how, is in `lib/quests/deeplings.lua`.
--
--   1. Hearts of the sea are cut and offered to Qjell.
--   2. Coral is mined for the ramp out of the caves.
--   3. Each day one of the three guardians waits for who mined enough.
local deeplings = include("quests/deeplings")
local passages, places, quests = include("quests/passages"), include("quests/places"), include("tools/quests")
local at = world.position
local MINUTE, DAY = 60, 24 * 60 * 60

local stage = deeplings.stage

----------------------------------------------------------------- the guardians

local QUEST = "U9_4.DeeplingsWorldChange."
local CRATES, CRATES_WANTED = QUEST .. "Crates", 10
local STAYS, COMES = 20 * MINUTE, { 3 * MINUTE, 10 * MINUTE }
local WON = 1 -- and may open the chest

local PLATINUM = 3035
local guardians = {
	{
		name = "Tanjis", at = at(33645, 31239, 11), portal = at(33648, 31261, 11), outside = at(33648, 31262, 11),
		arrives = at(33641, 31236, 11), way_out = at(33641, 31232, 11), chest = at(33632, 31259, 11),
		lair = world.region({ areas = { { 33634, 31232, 33653, 31255, 11 } } }),
		gives = { { 14223, 1 }, { PLATINUM, 20 }, { 13990, 1 }, { 14042, 1 } }, rare = { 14022, 3027 },
	},
	{
		name = "Obujos", at = at(33437, 31265, 11), portal = at(33438, 31248, 11), outside = at(33438, 31249, 11),
		arrives = at(33421, 31255, 11), way_out = at(33419, 31254, 11), chest = at(33414, 31235, 11),
		lair = world.region({ areas = { { 33416, 31254, 33440, 31274, 11 } } }),
		gives = { { 14222, 1 }, { 14043, 1 }, { PLATINUM, 30 }, { 13987, 1 } }, rare = { 14023, 281 },
	},
	{
		name = "Jaul", at = at(33545, 31274, 11), portal = at(33558, 31282, 11), outside = at(33558, 31283, 11),
		arrives = at(33543, 31263, 11), way_out = at(33545, 31262, 11), chest = at(33579, 31297, 11),
		lair = world.region({ areas = { { 33531, 31261, 33552, 31280, 11 } } }),
		gives = { { PLATINUM, 50 }, { 14224, 1 }, { 14042, 1 } }, rare = { 13990, 14021 },
	},
}
local RARE_IN = 10

local today -- the guardian of the day, in the third stage
local came = {} -- when each player entered, by its number

-- He comes some minutes after someone entered, and again as long as anyone is
-- there and he is not.
local function wait_for(guardian)
	if guardian.awaited then
		return
	end
	guardian.awaited = true
	after(math.random(COMES[1], COMES[2]) * 1000, function()
		guardian.awaited = false
		if #guardian.lair:players() > 0 and #guardian.lair:monsters(guardian.name) == 0 then
			world.monster(guardian.name, guardian.at)
		end
	end)
end

local function send_out(guardian, player)
	came[player:number()] = nil
	player:teleport(guardian.outside)
	world.effect(guardian.outside, "water splash")
end

for _, guardian in ipairs(guardians) do
	local beaten = QUEST .. guardian.name

	passages.open({
		position = guardian.portal, to = guardian.arrives, effect = "water splash",
		may = function(player)
			return stage() == 3 and today == guardian and player:quest(CRATES) >= CRATES_WANTED and player:quest(beaten) ~= WON,
				"The guardian of this place does not await you."
		end,
		passed = function(player)
			local number, now = player:number(), time()
			came[number] = now
			wait_for(guardian)
			after(STAYS * 1000, function()
				if player:exists() and came[number] == now and guardian.lair:contains(player:position()) then
					send_out(guardian, player)
				end
			end)
		end,
	})
	passages.open({
		position = guardian.way_out, to = guardian.outside, effect = "water splash",
		passed = function(player)
			came[player:number()] = nil
		end,
	})

	on.death({
		monster = guardian.name,
		run = function(event)
			for _, player in ipairs(event.creature:hurt_by()) do
				if player:is_player() then
					player:set_quest(beaten, WON)
				end
			end
			wait_for(guardian)
		end,
	})

	on.use({
		position = guardian.chest,
		run = function(use)
			local player = use.player
			if player:quest(beaten) ~= WON then
				player:message(guardian.name .. " defends his belongings and will not let you open his chest.")
				return
			end
			local gives = { unpack(guardian.gives) }
			if math.random(RARE_IN) == 1 then
				gives[#gives + 1] = { guardian.rare[math.random(#guardian.rare)], 1 }
			end
			local given, reason = player:give(gives)
			if not given then
				player:refuse(reason)
				return
			end
			-- One chest for each time the coral was mined.
			for _, other in ipairs(guardians) do
				player:set_quest(QUEST .. other.name, 0)
			end
			player:set_quest(CRATES, 0)
			player:message("You have found the treasure of " .. guardian.name .. ".")
		end,
	})
end

on.login(function(player)
	for _, guardian in ipairs(guardians) do
		if guardian.lair:contains(player:position()) then
			send_out(guardian, player)
		end
	end
end)

--------------------------------------------------------------------- the days

local function next_day()
	deeplings.next_day(date("%Y-%m-%d", time()))
	today = stage() == 3 and guardians[math.random(#guardians)] or nil
end

on.startup(next_day)
on.daily("globalServerSaveTime", function()
	after(1000, next_day)
end)

on.death({
	monster = "Deepling Guard",
	run = function()
		deeplings.add_points(deeplings.points() < deeplings.WANTED / 2 and 1 or 0.1)
	end,
})

-------------------------------------------------------- the hearts of the sea

local RED_CRYSTAL, GEM, VORTEX, HEART, HEARTS_WANTED = 28570, 14162, 14157, 14018, 5
local STATUE = world.between(at(33443, 31270, 14), at(33447, 31271, 14))
local MINING, REST = "deeplings.mining", 30
local NEXT_GEM = "deeplings.next_gem"
local MINE_HEARTS, MINE_CYCLE, HOARDS = "deeplings.hearts", "deeplings.cycle", "deeplings.hoards"

-- Of everyone, each with the cycle it belongs to.
local HEARTS_OF_ALL, ALL_WANTED = "deeplings.hearts", 100
local function hearts_of_all()
	local kept = world.data(HEARTS_OF_ALL)
	return kept and kept.cycle == deeplings.cycle() and kept.hearts or 0
end

-- What was offered counts until the hearts are wanted again.
local function hearts_of(player)
	local cycle = deeplings.cycle()
	if player:data(MINE_CYCLE) ~= cycle then
		player:set_data(MINE_CYCLE, cycle)
		player:set_data(MINE_HEARTS, 0)
		player:set_data(HOARDS, 0)
	end
	return player:data(MINE_HEARTS) or 0
end

local function disturb(player, monster, text)
	player:message(text)
	world.monster(monster, player:position())
end

quests.want("pick", {
	action_id = RED_CRYSTAL,
	run = function(use)
		local player = use.player
		if stage() ~= 1 or hearts_of_all() >= ALL_WANTED then
			player:message("Qjell does not ask for any more hearts of the sea now.")
			return
		elseif player:wait_left(MINING) > 0 then
			player:refuse("You are exhausted.")
			return
		elseif (player:data(NEXT_GEM) or 0) > time() then
			player:message("Offer the gem that you already have to Qjell first.")
			return
		end
		player:start_wait(MINING, REST)
		-- ASSUMED(15.40): the odds, from sixty tries that players counted.
		local luck = math.random(60)
		if luck <= 13 then
			local gem, reason = player:give(GEM)
			if not gem then
				player:refuse(reason)
				return
			end
			player:set_data(NEXT_GEM, time() + DAY)
			player:message("With considerable effort you manage to knock a largely unscathed rough gem out of the rocks.")
		elseif luck <= 37 then
			player:message("You gathered nothing more than some small chips of red gem.")
		else
			disturb(player, "Deepling Guard", "Suddenly a guard jumps at you from behind!")
		end
	end,
})

quests.use_on(GEM, {
	type = VORTEX,
	run = function(use, vortex)
		if use.item:become(HEART) then
			use.item:set_attribute("description", ("This formidable gem was hand-cut by %s."):format(use.player:name()))
			world.effect(vortex:position(), "blue magic")
			use.player:achieve("Gem Cutter")
		end
	end,
})

quests.use_on(HEART, {
	position = STATUE,
	run = function(use)
		local player = use.player
		if stage() ~= 1 or not use.item:remove(1) then
			return false
		end
		player:set_data(MINE_HEARTS, hearts_of(player) + 1)
		player:set_data(NEXT_GEM, nil)
		world.set_data(HEARTS_OF_ALL, { cycle = deeplings.cycle(), hearts = hearts_of_all() + 1 })
		player:message("You carefully insert the blood red gem but it would take a hundred hearts to replace the original.")
	end,
})

-- The hoard of Qjell, for who offered enough hearts.
local HOARD = world.region({ areas = { { 33600, 31361, 33618, 31381, 15 } } })
local LIBRARY, HOARD_CHEST = at(33443, 31192, 12), at(33604, 31369, 15)
local HOARD_FINDS = 3
-- ASSUMED(15.40): how often each is found, out of a hundred.
local TREASURES = { { 14241, 2 }, { 14248, 15 }, { 13987, 20 }, { 12683, 23 }, { 13990, 25 }, { 14250, 15 } }
local TOOK_THE_CHEST = 100 -- kept with the finds

passages.open({
	position = at(33443, 31191, 12), to = at(33605, 31380, 15),
	may = function(player)
		return stage() > 1 and hearts_of(player) >= HEARTS_WANTED, "Qjell does not know you as one who pleased him."
	end,
})
passages.open({ position = at(33605, 31381, 15), to = LIBRARY })

local function finds(player)
	return hearts_of(player) >= HEARTS_WANTED and (player:data(HOARDS) or 0) or nil
end

on.use({
	position = HOARD_CHEST,
	run = function(use)
		local player = use.player
		local found = finds(player)
		if not found or found >= TOOK_THE_CHEST then
			player:message("The treasure chest is empty.")
			return
		end
		local given, reason = player:give(PLATINUM, 10)
		if not given then
			player:refuse(reason)
			return
		end
		player:set_data(HOARDS, found + TOOK_THE_CHEST)
		player:message("You have found 10 platinum coins.")
	end,
})

local hoards = {}
for _, range in ipairs({ { 13499, 13512 }, { 13551, 13554 } }) do
	for kind = range[1], range[2] do
		hoards[#hoards + 1] = kind
	end
end

on.use({
	type = hoards,
	run = function(use)
		local player, place = use.player, use.item:position()
		local found = place and HOARD:contains(place) and finds(player)
		if not found then
			return false
		elseif found % TOOK_THE_CHEST >= HOARD_FINDS then
			player:message("You do not find anything else of worth.")
			return
		end
		local luck, treasure = math.random(100), nil
		for _, one in ipairs(TREASURES) do
			treasure, luck = one[1], luck - one[2]
			if luck <= 0 then
				break
			end
		end
		local given, reason = player:give(treasure)
		if not given then
			player:refuse(reason)
			return
		end
		player:set_data(HOARDS, found + 1)
		player:message("You have found something of worth in the hoard.")
	end,
})

------------------------------------------------------------------- the coral

local CORAL, CRATE, RAMP = 14163, 14165, at(33509, 31189, 14)
local CARRIES, OUT, OUT_SINCE = 3, "deeplings.crates_out", "deeplings.crates_since"

-- How many crates are mined and not built in yet. A lost one counts for a day.
local function crates_out(player)
	if time() - (player:data(OUT_SINCE) or 0) > DAY then
		return 0
	end
	return player:data(OUT) or 0
end

quests.want("pick", {
	type = CORAL,
	run = function(use)
		local player = use.player
		if stage() ~= 2 then
			player:message("There is no use for the coral now.")
			return
		elseif player:wait_left(MINING) > 0 then
			player:refuse("You are exhausted.")
			return
		elseif crates_out(player) >= CARRIES then
			player:message("Use the crates that you already have to build the ramp first.")
			return
		end
		player:start_wait(MINING, 2) -- ASSUMED(15.40)
		-- ASSUMED(15.40): the odds, from 1248 tries that players counted.
		local luck = math.random(100)
		if luck <= 10 then
			local crate, reason = player:give(CRATE)
			if not crate then
				player:refuse(reason)
				return
			end
			player:set_data(OUT, crates_out(player) + 1)
			player:set_data(OUT_SINCE, time())
			player:set_quest(CRATES, math.min(player:quest(CRATES) + 1, CRATES_WANTED))
			player:message("You manage to mine enough chunks of coral to fill one crate.")
		elseif luck <= 72 then
			disturb(player, "Deepling Worker", "It seems you disturbed a Deepling worker.")
		else
			player:message("The coral you mined was crumbly and of minor quality.")
		end
	end,
})

-- ASSUMED(15.40): the crate goes on the unfinished ramp itself, and the shovel
-- builds it in.
quests.use_on(CRATE, {
	position = RAMP,
	run = function(use)
		local player = use.player
		if stage() ~= 2 or not use.item:move_to(RAMP) then
			return false
		end
		player:set_data(OUT, math.max(crates_out(player) - 1, 0))
		player:message("Clonk.")
	end,
})
quests.want("shovel", {
	position = RAMP,
	run = function()
		if stage() ~= 2 or not places.take(CRATE, RAMP) then
			return false
		end
		deeplings.add_points(2)
		world.effect(RAMP, "groundshaker")
	end,
})

---------------------------------------------------------------- the soul nets

local SOUL_NET, CURSED, PURE, SMALL_ANCHOR = 14020, 14167, 13667, 14019
local COMES_BACK, STAYS_PURE = 2 * MINUTE, 5 * MINUTE
local GROUND = world.region({ areas = { { 33524, 31205, 33590, 31305, 14, 15 } } })

local spawns, lifted_until = {}, 0
on.startup(function()
	for _, place in ipairs(GROUND:tiles()) do
		if places.find(CURSED, place) then
			spawns[#spawns + 1] = place
		end
	end
end)

quests.use_on(SOUL_NET, {
	type = CURSED,
	position = at(33543, 31230, 15), -- a wall of the grotto covers this one
	run = function(use, _, tile)
		local place = tile.position
		local spawn = GROUND:contains(place) and places.find(CURSED, place)
		if not spawn or not spawn:become(PURE) then
			return false
		end
		world.effect(place, "holy")
		after(COMES_BACK * 1000, function()
			if time() >= lifted_until then
				places.change(PURE, CURSED, place)
			end
		end)
		for _, other in ipairs(spawns) do
			if places.find(CURSED, other) then
				return
			end
		end
		lifted_until = time() + STAYS_PURE
		after(STAYS_PURE * 1000 + 1000, function()
			for _, other in ipairs(spawns) do
				places.change(PURE, CURSED, other)
			end
		end)
		deeplings.add_points(5)
		-- ASSUMED(15.40): the odds, from nine times that players counted.
		if math.random(9) <= 4 then
			use.player:hand(SMALL_ANCHOR)
			use.player:message("The curse on the spawn has been lifted. One of the fleeing spirits left a small golden anchor.")
		else
			use.player:message("The curse on the spawn has been lifted. All remaining evil spirits have fled from this place.")
		end
	end,
})
