-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Demon's Lullaby: what the Demon Mother and her babies have in common. The
-- babies are in scripts/events/demons_lullaby.lua.
local gathering, world_quest = include("events/gathering"), include("events/world_quest")
local rules = system("events/parties").demons_lullaby

local lullaby = {}

-- The baby, by how it feels.
lullaby.AWAKE, lullaby.WISHING, lullaby.ASLEEP, lullaby.PLEASED, lullaby.KISSING = 12178, 12179, 12180, 12181, 12182
lullaby.WISHES = 6 -- until it is pleased

local DOLLS = { 12575, 12576, 12577, 12578, 30362, 30363, 30364 }
local YEARS = 5 -- for the last achievement

lullaby.quest = world_quest.new("demons_lullaby", {
	event = "Demon's Lullaby", needed = rules.babies, days = rules.days, experience = { percent = rules.experience },
})
local quest = lullaby.quest

-- Each wish has `text` and either `names`, what the baby has to be used on, or
-- `place`, where the player has to be: { west, north, east, south, floors }.
-- What it `eats` is gone, and `times` is how often it may ask for the same.
-- ASSUMED(15.40): the order of the wishes and how often it wants more.
lullaby.wishes = {
	{ text = "The baby wants to eat dragon ham.", names = { "dragon ham" }, eats = true, times = 3 },
	{ text = "The baby wants to eat a firefly.", names = { "firefly" } },
	{ text = "The baby wants to eat worms.", names = { "worm" }, eats = true },
	{ text = "The baby wants to eat a black sheep.", names = { "black sheep" }, eats = true },
	{ text = "The baby wants to eat mouldy cheese.", names = { "mouldy cheese" }, eats = true, times = 3 },
	{
		text = "The baby has a stomach ache. Maybe you can fish out what it has eaten.", names = { "fishing rod" }, times = 3,
		found = { "a broken sword", "a torn book", "a worn leather boot", "a skull" },
	},
	{ text = "The baby wants to kiss another demon baby.", names = { "demon infant" }, kisses = true },
	{ text = "The baby wants to kiss a dragon.", names = { "dragon" }, kisses = true },
	{ text = "The baby wants to kiss a fire devil.", names = { "fire devil" }, kisses = true },
	{ text = "The baby wants to take a bath in lava.", names = { "lava" } },
	{ text = "The baby wants a pacifier. A hammer should do.", names = { "hammer" } },
	{ text = "The baby wants to see the big ship in Venore.", place = { 32940, 32012, 32968, 32032, { 5, 6 } }, sick = true },
	{ text = "The baby wants to see the isle of the old dragons.", place = { 32770, 31552, 32829, 31620, { 0, 15 } } },
	{ text = "The baby wants to see the emperor of the dwarves.", place = { 32617, 31916, 32633, 31931, { 3, 3 } } },
	{ text = "The baby wants to see the house of Santa Claus.", place = { 31940, 31706, 31966, 31730, { 7, 7 } } },
	{ text = "The baby wants to drink beer.", names = { "beer cask" } },
	{ text = "The baby wants to play a war drum.", names = { "war drum" } },
	{ text = "The baby wants to play in the sand and build castles.", names = { "sand" } },
	{ text = "The baby wants to play in a wheat field.", names = { "wheat" } },
	{ text = "The baby wants to lick some snow.", names = { "snow" } },
}

-- The wish of the baby of a player, or nothing if it took none this year.
function lullaby.wish_of(player)
	return lullaby.wishes[quest:mark(player, "wish")]
end

function lullaby.new_wish(player)
	local last, index = quest:mark(player, "wish"), nil
	repeat
		index = math.random(#lullaby.wishes)
	until index ~= last
	quest:set_mark(player, "wish", index)
	quest:set_mark(player, "times", math.random(lullaby.wishes[index].times or 1))
end

function lullaby.has_taken(player)
	return quest:mark(player, "wish") ~= nil
end

-- False if there is no room for it.
function lullaby.give_baby(player)
	if lullaby.has_taken(player) or not player:give(lullaby.AWAKE) then
		return false
	end
	lullaby.new_wish(player)
	return true
end

-- Takes the pleased baby and tells what its mother says.
function lullaby.take_back(player)
	if quest:mark(player, "returned") then
		return "You already took care of one of my babies this year. You have my gratitude, human!"
	elseif (quest:mark(player, "pleased") or 0) < lullaby.WISHES
		or not player:exchange({ carried = { { lullaby.PLEASED, 1 } }, gives = { { DOLLS[math.random(#DOLLS)], 1 } } }) then
		return "My baby is not pleased yet. Take care of it!"
	end
	quest:set_mark(player, "returned", true)
	player:achieve("Baby Sitter")
	player:achieve("I Did My Part")
	if quest:add_total(player, "years", 1) >= YEARS then
		player:achieve("Nanny from Hell")
	end
	if quest:add(1) then
		gathering.announce("The demon mother is pleased with your world!")
	end
	return "My baby is pleased! Take this doll, so you will not forget it."
end

return lullaby
