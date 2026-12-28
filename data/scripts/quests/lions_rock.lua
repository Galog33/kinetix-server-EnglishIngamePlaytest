-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Lion's Rock: three sacrifices, in any order, open the inner sanctum. A scroll
-- in there makes its four inscriptions readable, and they tell which gem goes
-- on which socket. The four gems make a fountain out of the rocks between them,
-- and it gives a treasure once a day.
local quests, places, passages = include("tools/quests"), include("quests/places"), include("quests/passages")
local at = world.position

local ROCK = "U10_70.LionsRock."
local LINE, NEXT_TIME, DONE = ROCK .. "Questline", ROCK .. "Time", 11
local signs = { "SnakeSign", "LizardSign", "ScorpionSign", "HyenaSign" }

-- How far the quest log is: 1 as it begins, one more for each test, and so on.
local TESTS_DONE, HAS_SCROLL = 4, 5

local function begin(player)
	if player:quest(LINE) < 1 then
		player:set_quest(LINE, 1)
		player:set_quest("U8_1.TibiaTales.DefaultStart", 1)
	end
end

------------------------------------------------------------- up on the rock

local PLANT, PICKED, FLOWER = 21388, 21935, 21389
local GROWS_IN = 60
local WELL, HOLY_WATER, NEXT_WATER = at(33137, 32351, 6), 21466, "lions_rock.water"
local DAY = 24 * 60 * 60

on.use({
	type = PLANT,
	run = function(use)
		local given, reason = use.player:give(FLOWER)
		if not given then
			use.player:refuse(reason)
			return
		end
		begin(use.player)
		use.player:message("You picked a beautiful lion's mane flower.")
		given[1]:start_fading()
		places.turn_for(use.item, PICKED, GROWS_IN)
	end,
})

-- ASSUMED(15.40): once a day, as players believe.
on.use({
	position = WELL,
	run = function(use)
		local player = use.player
		if player:wait_left(NEXT_WATER) > 0 then
			player:message("The well is dry for you. Perhaps you might return later.")
			return
		end
		local given, reason = player:give(HOLY_WATER)
		if not given then
			player:refuse(reason)
			return
		end
		player:start_wait(NEXT_WATER, DAY)
		begin(player)
		player:message("You took some holy water from the sacred well.")
	end,
})

------------------------------------------------------------ the three tests

local PAGODA, SHINING, SHINES = 2074, 2075, 15
local LAST = " You have now passed the last test to enter the inner sanctum."

for _, test in ipairs({
	{
		"LionsStrength", with = 9634, on = at(33137, 32291, 8), pagoda = at(33134, 32289, 8), effect = "blocked hit",
		says = "You have sacrificed a cobra tongue at an ancient statue. The light in the small pyramid nearby begins to shine.",
	},
	{
		"LionsBeauty", with = FLOWER, on = at(33138, 32369, 8), pagoda = at(33136, 32369, 8), effect = "red smoke",
		says = "You burnt a lion's mane flower. The light in the small pyramid nearby begins to shine.",
	},
	{
		"LionsTears", with = HOLY_WATER, on = at(33154, 32279, 8), pagoda = at(33156, 32279, 8), effect = "energy loss",
		says = "You have purified a sacred pedestal with holy water.",
	},
}) do
	local quest = ROCK .. "OuterSanctum." .. test[1]
	quests.use_on(test.with, {
		position = test.on,
		run = function(use)
			local player = use.player
			if player:quest(quest) > 0 or not use.item:remove(1) then
				return false
			end
			begin(player)
			player:set_quest(quest, 1)
			player:set_quest(LINE, player:quest(LINE) + 1)
			player:message(test.says .. (player:quest(LINE) == TESTS_DONE and LAST or ""))
			world.effect(test.on, test.effect)
			local pagoda = places.find(PAGODA, test.pagoda)
			if pagoda then
				places.turn_for(pagoda, SHINING, SHINES)
			end
		end,
	})
end

passages.open({
	position = at(33128, 32308, 8), to = at(33122, 32308, 8),
	may = function(player)
		return player:quest(LINE) >= TESTS_DONE, "You have to pass the Lion's Tests to enter the inner sanctum!"
	end,
	passed = function(player)
		player:message("You have passed the Lion's Tests and are now worthy to enter the inner sanctum!")
	end,
})

----------------------------------------------------- the scroll and the signs

local AMPHORA, SHARDS, AMPHORA_AT, SCROLL = 21945, 21946, at(33119, 32247, 9), 21467

on.step_in({
	position = world.between(at(33118, 32246, 9), at(33120, 32248, 9)),
	run = function(step)
		local player = step.creature
		local amphora = places.find(AMPHORA, AMPHORA_AT)
		if not player:is_player() or not amphora or player:quest(LINE) ~= TESTS_DONE then
			return
		end
		player:hand(SCROLL)
		player:set_quest(LINE, HAS_SCROLL)
		places.turn_for(amphora, SHARDS, 15)
		world.effect(AMPHORA_AT, "groundshaker")
		player:message("As you pass incautiously, the ancient amphora crumbles to shards and dust. Amidst the debris you discover an old scroll.")
	end,
})

for _, sign in ipairs({
	{
		"SnakeSign", at(33095, 32244, 9), "on the floor: And the mighty lion defeated the jealous snake.",
		"its eye, yellow as envy and malevolence, and out of a foul creature created a precious treasure.",
	},
	{
		"LizardSign", at(33128, 32300, 9), "on the floor: And the mighty lion defeated the lazy lizard.",
		"its egg, blue as sloth and conceit, and out of a foul creature created a precious treasure.",
	},
	{
		"ScorpionSign", at(33109, 32329, 9), "on the golden altar: And the mighty lion defeated the treacherous scorpion.",
		"its poison, violet as deceit and betrayal, and created a precious treasure.",
	},
	{
		"HyenaSign", at(33127, 32340, 9), "on the golden statue: And the mighty lion defeated the greedy hyaena.",
		"its blood, red as voracity and lust, and created a precious treasure.",
	},
}) do
	local quest = ROCK .. "InnerSanctum." .. sign[1]
	on.step_in({
		position = sign[2],
		run = function(step)
			local player = step.creature
			if player:is_player() and player:quest(quest) < 1 and player:quest(LINE) >= HAS_SCROLL and player:carries(SCROLL) > 0 then
				player:set_quest(quest, 1)
				player:set_quest(LINE, player:quest(LINE) + 1)
				player:message("With the aid of the old scroll you translate the inscriptions " .. sign[3])
				player:message("As a sign of victory he took " .. sign[4])
			end
		end,
	})
end

on.step_in({
	position = at(33080, 32274, 10),
	run = function(step)
		local player, seen = step.creature, ROCK .. "InnerSanctum.Message"
		if player:is_player() and player:quest(seen) < 1 then
			player:set_quest(seen, 1)
			player:message("You enter a temple area which is gorgeously decorated and mysteriously unaffected by the course of time.")
		end
	end,
})

------------------------------------------------------------------- the gems

local ROCKS, FOUNTAIN = 1852, 6389
local CENTER = at(33073, 32300, 9)
local THUNDER, HOLY = 73, 50
-- ASSUMED(15.40): the time, which is that of Canary. Players only say that the
-- flames are brief.
local BURNS = 60
local AGAIN = 24 * 60 * 60

-- ASSUMED(15.40): the effects, which are those of Canary.
local sockets = {
	{ at = at(33069, 32298, 9), gem = 3030, stone = "ruby", flame = 21462, color = "red", effect = 14 },
	{ at = at(33069, 32302, 9), gem = 3029, stone = "sapphire", flame = 21463, color = "blue", effect = 13 },
	{ at = at(33077, 32302, 9), gem = 3033, stone = "amethyst", flame = 21464, color = "violet", effect = 170 },
	{ at = at(33077, 32298, 9), gem = 9057, stone = "topaz", flame = 21465, color = "yellow", effect = 4 },
}

-- Of 258 treasures that players counted.
local HEART = 21439
local treasures = {
	{ 3010, 81, "an emerald bangle" },
	{ HEART, 65, "a beautiful and certainly precious amulet" },
	{ 3037, 40, "a yellow gem" },
	{ 3039, 35, "a red gem" },
	{ 282, 24, "a giant shimmering pearl" },
	{ 9058, 13, "a gold ingot" },
}

-- Who has read the four inscriptions knows which gem goes where.
local function knows(player)
	for _, sign in ipairs(signs) do
		if player:quest(ROCK .. "InnerSanctum." .. sign) < 1 then
			return false
		end
	end
	return true
end

local function flame_of(socket)
	local tile = world.tile(socket.at)
	return tile and tile:item(socket.flame)
end

local function all_burn()
	for _, socket in ipairs(sockets) do
		if not flame_of(socket) then
			return false
		end
	end
	return true
end

-- The flames belong to the place: friends may bring one gem each.
local function light(socket, player, gem)
	local rocks = world.tile(CENTER):item(ROCKS)
	if gem:type() ~= socket.gem or not rocks or flame_of(socket) or not knows(player) then
		return false
	end
	local flame = world.create(socket.flame, 1, socket.at)
	if not flame then
		return false
	end
	gem:remove(1)
	after(BURNS * 1000, function()
		if flame:exists() then
			flame:remove()
		end
	end)
	world.effect(socket.at, socket.effect)
	player:message(("You place the %s on the small socket. A %s flame begins to burn."):format(socket.stone, socket.color))
	if all_burn() and rocks:become(FOUNTAIN) then
		world.effect(CENTER, THUNDER)
		player:message("Something happens at the center of the room ...")
	end
end

for _, socket in ipairs(sockets) do
	quests.want("gem", {
		position = socket.at,
		run = function(use)
			return light(socket, use.player, use.item)
		end,
	})
end

-- Who already rides the lion does not find what tames it.
local function draw(player)
	local rides, total = player:has_mount("Noble Lion"), 0
	for _, treasure in ipairs(treasures) do
		total = total + ((rides and treasure[1] == HEART) and 0 or treasure[2])
	end
	local drawn = math.random(total)
	for _, treasure in ipairs(treasures) do
		if not (rides and treasure[1] == HEART) then
			drawn = drawn - treasure[2]
			if drawn <= 0 then
				return treasure
			end
		end
	end
end

-- Whoever comes first draws from it, not only who lit the flames.
on.use({
	position = CENTER,
	run = function(use)
		local player, fountain = use.player, use.item
		if fountain:type() ~= FOUNTAIN then
			return false
		elseif not knows(player) or player:quest(NEXT_TIME) > time() then
			player:message("At the moment there is neither a treasure nor anything else in the fountain. Perhaps you might return later.")
			return
		end
		local treasure = draw(player)
		if not fountain:become(ROCKS) then
			return
		end
		player:set_quest(NEXT_TIME, time() + AGAIN)
		player:set_quest(LINE, DONE)
		player:hand(treasure[1])
		world.effect(player:position(), HOLY)
		player:message(("Something sparkles in the fountain's water. You draw out %s."):format(treasure[3]))
		player:count_toward("Lion's Den Explorer", 1)
	end,
})
