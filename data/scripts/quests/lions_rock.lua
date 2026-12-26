-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Lion's Rock: four gems, each on the socket that asks for it, make a fountain
-- out of the rocks between them, and it gives a treasure once a day. The tests
-- and the inscriptions before that are still in the older scripts.
local quests = include("tools/quests")

local ROCK = "U10_70.LionsRock."
local LINE, NEXT_TIME, DONE = ROCK .. "Questline", ROCK .. "Time", 11
local signs = { "SnakeSign", "LizardSign", "ScorpionSign", "HyenaSign" }

local ROCKS, FOUNTAIN = 1852, 6389
local CENTER = world.position(33073, 32300, 9)
local THUNDER, HOLY = 73, 50
-- ASSUMED(15.40): the time, which is that of Canary. Players only say that the
-- flames are brief.
local BURNS = 60
local AGAIN = 24 * 60 * 60

-- ASSUMED(15.40): the effects, which are those of Canary.
local sockets = {
	{ at = world.position(33069, 32298, 9), gem = 3030, stone = "ruby", flame = 21462, color = "red", effect = 14 },
	{ at = world.position(33069, 32302, 9), gem = 3029, stone = "sapphire", flame = 21463, color = "blue", effect = 13 },
	{ at = world.position(33077, 32302, 9), gem = 3033, stone = "amethyst", flame = 21464, color = "violet", effect = 170 },
	{ at = world.position(33077, 32298, 9), gem = 9057, stone = "topaz", flame = 21465, color = "yellow", effect = 4 },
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
