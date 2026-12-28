-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The dream of the sleeping dragon, in Wrath of the Emperor. One walks through
-- it by words, in the order below. The dream goes on where it was if the player
-- goes away and comes back before they log out.
local emperor = include("quests/emperor")
local dream = {}

local PLACE = "dragon dream"

dream.HELP = "You find yourself inside the dragon's dream. You can {look} around or {go} into a specific direction. You can also {take} or {use} an object. Enter {help} to display this information at any time."

-- What the player says and what comes of it.
local steps = {
	{ "west", "Advancing to the west, you recognise an increase of onyx on the ground." },
	{ "take attachment", "You carefully lift the onyx attachment from its socket. It is lighter than you expected." },
	{ "east", "You return to the plateau in the east." },
	{ "south", "You wander to the south, passing large obelisks of emerald to your left and sprawling trees of topaz to your right." },
	{ "take stand", "As you rip the solid stand out of its socket and take it with you, the large gate opens with a deafening rumble." },
	{ "east", "You gasp at the size of the large open gate as you walk through to head further to the east." },
	{ "take model", "You reach for a small solitary arrangement of combined small houses and put it in your pocket." },
	{ "take emeralds", "You take an emerald from the pile." },
	{ "west", "You return through the semi-translucent gate to the west." },
	{ "north", "You head back north to the plateau." },
	{ "east", "You travel east across several large emerald bluffs and edges. All sorts of gems are scattered alongside your path." },
	{ "take rubies", "You take a rather large ruby out of a pile before you." },
	{ "north", "You head north passing countless stones in the crimson sea of stones beneath your feet." },
	{ "use attachment", {
		"Avoiding the bright light, you carefully put the attachment on top of the strange socket. ...",
		"As your eyes adjust to the sudden reduction of brightness, you see the giant wings of the gate before you move to the side. You can also make out something shiny on the ground.",
	} },
	{ "take mirror", "You pick the mirror from the ground." },
	{ "north", {
		"Your path to the north is open. You pass the gigantic gate wings to your left and right as you advance. After about an hour of travel you hear a slight rustling in the distance. You head further into that direction. ...",
		"The rustling gets louder until you come to a small dune. Behind it you find the source of the noise.",
	} },
	{ "use model", {
		"You lunge out and throw the model far into the water. As nothing happens, you turn your back to the ocean. ...",
		"The very moment you walk down the dune to head back south, rays of light burst over your head in a shock wave that makes you tumble down the rest of the hill. ...",
		"You can also hear a deep loud scraping for several minutes somewhere far in the west.",
	} },
	{ "south", "You travel all the way back down the dune and through the gate to the south." },
	{ "south", "You return to the crimson sea of rubies in the south." },
	{ "west", "You travel back to the plateau in the west." },
	{ "west", "Advancing to the west, you recognise an increase of onyx on the ground." },
	{ "north", "You continue travelling the barren sea of gemstones to the north." },
	{ "west", "You leave the massive open gate behind you and go to the west." },
	{ "bastesh", "This huge statue of Bastesh is made from onyx, and thrones on a large plateau which can be reached by a sprawling stairway. She holds a large sapphire in her hands." },
	{ "take sapphire", "You carefully remove the sapphire from Bastesh's grasp." },
	{ "east", "You head back to the east and to the plateau." },
	{ "south", "You head back south to the site with the onyx lookout." },
	{ "east", "You return to the plateau in the east." },
	{ "use stand", "You put the stand into a small recess you find near the middle of the plateau." },
	{ "use ruby", "As the ruby slips into the notch, the strong red of the stone intensifies a thousandfold. You fear to hurt your eyes and turn away immediately. The ray seems to be directed to the centre of the plateau with astounding precision." },
	{ "use sapphire", "As the sapphire slips into the notch, the deep blue of the stone intensifies a thousandfold. You fear to hurt your eyes and turn away immediately. The ray seems to be directed to the centre of the plateau with astounding precision." },
	{ "use emerald", "As the emerald slips into the notch, the vibrant green of the stone intensifies a thousandfold. You fear to hurt your eyes and turn away immediately. The ray seems to be directed to the centre of the plateau with astounding precision." },
	{ "use mirror", {
		"With your eyes covered and avoiding direct sight of the rays, you put the mirror into the stand. ...",
		"Instinctively you run to a larger emerald bluff near the raise to find cover. Mere seconds after you claimed the sturdy shelter, a deep dark humming starts to swirl through the air. ...",
		"Seconds pass as the hum gets louder. The noise is maddening, drowning all other sounds around you. As you cover your ears in pain, the humming explodes into a deafening growl. ...",
		"You raise your head above the edge of the emerald to catch a glimpse of what's happening. ...",
		"The hand seems to have grown into a fist. In the distance you can now see a blurry scheme of a creature too large for your eyes to get a sharper view of its head. ...",
		"Blending the rays, the mirror directs pure white light directly towards the part where you assume the face of the creature. ...",
		"The growl transforms into a scream, everything around you seems to compress. As you press yourself tightly against the bluff, everything falls silent and in a split second, the dark being dissolves into bursts of blackness. You wake.",
	} },
}

function dream.begins(player)
	player:set_data(PLACE, player:data(PLACE) or 1)
end

local function is_there(player, number)
	return emperor.at(player) == 27 and player:data(PLACE) == number
end

-- The answers of the dragon. `wakes` runs with who comes to the end.
function dream.answers(wakes)
	local answers = {
		{
			"help",
			text = dream.HELP,
			when = function(player)
				player = player:own()
				return emperor.at(player) == 27 and player:data(PLACE) ~= nil
			end,
		},
	}
	for number, step in ipairs(steps) do
		answers[#answers + 1] = {
			step[1],
			text = step[2],
			when = function(player) return is_there(player:own(), number) end,
			action = function(player)
				player = player:own()
				if number < #steps then
					player:set_data(PLACE, number + 1)
				else
					player:set_data(PLACE)
					wakes(player)
				end
			end,
		}
	end
	return answers
end

return dream
