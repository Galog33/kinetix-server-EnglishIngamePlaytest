-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- A Piece of Cake: what the bakers count and the mission of Brutus. The golems,
-- the machines and the cake are in scripts/events/a_piece_of_cake.lua, and what
-- the bakers of the cities say in events/bakers.lua.
local world_quest = include("events/world_quest")
local rules = system("events/parties").a_piece_of_cake
local at = world.position

local cake = {}

cake.SUBSTANCE, cake.MASS, cake.GOLEMS = 12143, rules.mass, rules.golems
local LAYERS = 4

-- The grille of a machine, where golems vanish, is six tiles from `grille` on.
cake.cities = {
	{ name = "Carlin", baker = "Benny The Baker", grille = at(32343, 31822, 7), stands = at(32342, 31822, 7), book = at(32347, 31822, 7) },
	{ name = "Thais", baker = "Biff The Baker", grille = at(32347, 32275, 7), stands = at(32346, 32275, 7), book = at(32351, 32275, 7) },
	{ name = "Edron", baker = "Brian The Baker", grille = at(33248, 31802, 7), stands = at(33247, 31802, 7), book = at(33252, 31802, 7) },
	{ name = "Darashia", baker = "Balduin The Baker", grille = at(33192, 32397, 7), stands = at(33190, 32397, 7), book = at(33195, 32397, 7) },
	{ name = "Liberty Bay", baker = "Billy The Baker", grille = at(32374, 32800, 7), stands = at(32373, 32800, 7), book = at(32378, 32800, 7) },
}
cake.gifts = {
	reward = { cabinet = 14756, backpack = 20347, tapestry = 20350 },
	cupcake = { blueberry = 28484, strawberry = 28485, lemon = 28486 },
}

-- The world counts the eaten layers. The reward does not wait for the event.
cake.quest = world_quest.new("piece_of_cake", {
	event = "A Piece of Cake", needed = LAYERS, days = rules.days, early = true,
	experience = { percent = rules.experience, premium = true },
})
local quest = cake.quest

function cake.begin()
	for _, count in ipairs({ "mass", "golems", "bridge" }) do
		quest:set(count, 0)
	end
end

function cake.has_bridge()
	return quest:get("bridge") > 0
end

-- Takes all the sugar of a player. Returns how much it was.
function cake.deliver(player)
	local amount = player:carries(cake.SUBSTANCE)
	if amount == 0 or not player:take(cake.SUBSTANCE, amount) then
		return 0
	end
	quest:set("mass", quest:get("mass") + amount)
	player:achieve("I Did My Part")
	return amount
end

------------------------------------------------------- the mission of Brutus

-- On the base of the eaten cake some mass sticks to a player. True if it is new.
function cake.stick(player)
	if not quest:is_done() or quest:mark(player, "stuck") then
		return false
	end
	quest:set_mark(player, "stuck", true)
	return true
end

function cake.machines_fed(player)
	local fed = 0
	for _, city in ipairs(cake.cities) do
		fed = fed + (quest:mark(player, city.name) and 1 or 0)
	end
	return fed
end

-- The machine of a city takes the mass off. False if it had none, or if this
-- machine already had some of the same player.
function cake.feed(player, city)
	if not quest:mark(player, "stuck") or quest:mark(player, city.name) then
		return false
	end
	quest:set_mark(player, "stuck", nil)
	quest:set_mark(player, city.name, true)
	return true
end

function cake.has_fed_all(player)
	return cake.machines_fed(player) == #cake.cities
end

-- Gives one of the gifts, a "reward" or a "cupcake", one of each a year. Tells
-- what Brutus says.
function cake.claim(player, kind, choice)
	if not cake.has_fed_all(player) then
		return "I am sorry, but you did not earn your reward yet."
	elseif quest:mark(player, kind) then
		return ("Sorry, but you already got a %s this year."):format(kind)
	elseif not player:give(cake.gifts[kind][choice]) then
		return "You cannot carry it now."
	end
	quest:set_mark(player, kind, true)
	return kind == "cupcake" and "Here it is. Enjoy your meal!" or "Here it is. Handle it with care."
end

return cake
