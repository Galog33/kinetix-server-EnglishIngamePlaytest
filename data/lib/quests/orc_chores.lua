-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What Curos asks for once his missions are done: one of four, drawn, every
-- twenty hours. Told by players (TibiaWiki, An Uneasy Alliance Quest).
local orc_chores = include("quests/chores").new("curos", 20 * 3600)

local BUCKET, MILK, STEAK = 2873, 9, 10219

orc_chores.kinds = {
	milk = {
		tells = {
			"Sometimes even a Mooh'Tah master gets sentimental. We rarely have the opportunity to drink some milk here in this strange land. ...",
			"As you travel a lot, you might have the opportunity to get some. So bring me a bucket full of milk!",
		},
		asks = "Do you have a bucket of milk for me?",
		thanks = "Hmm, milk. The source of all life! Here is your reward.",
		wants = { BUCKET, 1, MILK }, experience = 800, gold = 650, achievement = "The Milkman",
	},
	steak = {
		tells = {
			"We are breeding more and more wolves for our elite cavalry. Unfortunately the orcs have killed nearly all giant caimans that lived here with the lizards. ...",
			"Those vile predators delivered the finest meat to raise the most fierce war wolves. These days such food has become rare. At least the leader of the wolf pack needs some caiman steaks now and then. ...",
			"In the lizard territory you'll find some remaining caimans. Take an obsidian knife and slice a caiman steak from one of their corpses.",
		},
		asks = "Did you bring me a caiman steak?",
		thanks = "Excellent. This will serve well to satisfy the hunger of the pack leader at least for now. Here is your reward.",
		wants = { STEAK, 1 }, experience = 1800, gold = 2250,
	},
	grave = {
		tells = {
			"Some time ago, we pursued the lizards through the mountains. Sadly, one of our youngest members led his troop into an ambush and was slain. ...",
			"The survivors buried him, but only rarely someone of us manages to visit his grave to honour him. ...",
			"You'll find his grave in the mountains north of here. His grave is in the western part of the mountains at the shore. Meditate on his grave about his failure to honour him.",
		},
		thanks = "Though I don't feel the contemplation of true meditation in you, I guess it's the best I can expect of a human. Here is a small reward for your efforts.",
		experience = 1100, gold = 1000,
	},
	spirit = {
		tells = {
			"While we have driven the lizards back behind the mountains, there are still things that simply can't be fought. When the lizards fled, they left some evil spirits behind. ...",
			"These spirits haunt our orcs and drive them mad. It will be your task to appease one of these spirits. ...",
			"You will need a flute. Travel to the haunted trees in the east, close to the shore as well as close to the mountain. ...",
			"Play the flute until you appeased the spirit. You'll have to fight its minions whenever you fail. You can't appease the spirit while it has its visible form, so you might have to wait a bit between your tries.",
		},
		thanks = "So the spirits have found some peace for a while. And you have earned yourself a reward.",
		experience = 1400, gold = 750,
	},
}

local names = { "milk", "steak", "grave", "spirit" }

function orc_chores.draw(player)
	local name = names[math.random(#names)]
	orc_chores.start(player, name)
	return orc_chores.kinds[name].tells
end

function orc_chores.chore(player)
	return orc_chores.kinds[orc_chores.current(player)]
end

-- Hands over what was asked for and pays. False if it is not there.
function orc_chores.settle(player)
	local chore = orc_chores.chore(player)
	if not chore or not chore.wants and not orc_chores.is_done(player) then
		return false
	elseif chore.wants and not player:take(chore.wants[1], chore.wants[2], chore.wants[3]) then
		return false
	end
	orc_chores.finish(player)
	player:gain_experience(chore.experience)
	player:hand(3031, chore.gold)
	if chore.achievement then
		player:achieve(chore.achievement)
	end
	return true
end

return orc_chores
