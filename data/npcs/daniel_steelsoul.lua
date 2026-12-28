local hunting, talk = include("quests/hunting_tasks"), include("quests/hunting_talk")

local condition = Condition(CONDITION_FIRE)
condition:setParameter(CONDITION_PARAM_DELAYED, 1)
condition:addDamage(14, 1000, -10)

local npcHandler = npc("Daniel Steelsoul", {
	job = "sailor",
	outfit = { look = 73 },
	messages = {
		greet = "Greetings and {Banor} be with you, |PLAYERNAME|!",
		farewell = "PRAISE TO BANOR!",
		walkaway = "PRAISE TO BANOR!",
	},
	answers = {
		{ "job", text = "I am the governor of this isle, Edron, and grandmaster of the Knights of Banor's Blood." },
		{ "king", text = "LONG LIVE THE KING!" },
	},
})

local INSULTS = { "fuck", "idiot", "asshole", "ass", "fag", "stupid", "tyrant", "shit", "lunatic" }

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, function(npc, player, _, message)
	if npcHandler:checkInteraction(npc, player) and table.contains(INSULTS, message:lower()) then
		npcHandler:say("Take this!", npc, player)
		player:getPosition():sendMagicEffect(CONST_ME_EXPLOSIONAREA)
		player:addCondition(condition)
		npcHandler:removeInteraction(npc, player)
		npcHandler:resetNpc(npc, player)
	end
	return true
end)

------------------------------------------------------------- the spider cult

local TALES = "U8_1.TibiaTales.DefaultStart"
local TERRA_AMULET = 814
local spiders = include("quests/storyline").new("U8_1.TibiaTales.", "AgainstTheSpiderCult")

npcHandler:answers({
	spiders.step({
		from = 0,
		says = "Very good, we need heroes like you to go on a suici.....er....to earn respect of the authorities here AND in addition get a great reward for it. Are you interested in the job?",
		yes = {
			reset = true,
			text = {
				"Very well, maybe you know that the orcs here in Edron learnt to raise giant spiders. It is going to become a serious threat. ...",
				"The mission is simple: go to the orcs and destroy all spider eggs that are hatched by the giant spider they have managed to catch. The orcs are located in the south of the western part of the island.",
			},
			action = spiders.moves({
				to = 1,
				run = function(player)
					player:set_quest(TALES, 1)
				end,
			}),
		},
		no = "Then not.",
	}),
	spiders.step({
		from = 5, to = 6,
		says = "What? YOU DID IT?!?! That's...that's...er....<drops a piece of paper. You see the headline 'death certificate'> like I expected!! Here is your reward.",
		run = function(player)
			player:hand(TERRA_AMULET)
		end,
	}),
})

----------------------------------------------------------------- hunting tasks

local others = hunting.others
local TROLLS, GOBLINS, ROTWORMS, CYCLOPES = others.trolls, others.goblins, others.rotworms, others.cyclopes

-- One of them goes on or was done.
local function hunt(task, name, done)
	npcHandler:answers(talk.about(task, {
		busy = function(player)
			return ("Your current task is to kill %d %s. You have already killed %d of them. Keep going!"):format(task.kills, name, hunting.kills(player:own(), task))
		end,
		done = done, to = 1, pays = "done",
	}))
end

hunt(TROLLS, "trolls", "Very nice, |PLAYERNAME|. That will push the trolls' forces back a little. Here is your reward!")
hunt(GOBLINS, "goblins", "Congratulations, you've fought well against the goblin plague. Thank you! Here is your reward!")
hunt(ROTWORMS, "rotworms", "Well done! Thanks to you the city is a bit safer. Here's your reward!")
hunt(CYCLOPES, "cyclops", "Very good job, |PLAYERNAME|. You've been a great help. Here's your reward!")

-- The two for beginners: who does not want one is asked about the other.
local troll_hunt = talk.begins(TROLLS, "I'm pleased with your eagerness. To help you find the trolls' den, I mark both the entrance to the passage and their lair on your map. To reach your goal, you have to kill the normal brown trolls, but troll champions count too. Good luck!")
local goblin_hunt = talk.begins(GOBLINS, "Fine then! I'll show you the Goblin den on your map, here. Use the same passage you did when hunting for trolls. You can kill normal goblins as well as scavengers and assassins on the lower levels, but beware, they are a bit harder.")

local function in_place_of(text, begins)
	return { text = text, yes = begins, no = "Then not." }
end
local goblins_instead = in_place_of("Another option if you want to do a task for Edron would be to killing 150 goblins. Would that suit your taste better?", goblin_hunt)
local trolls_instead = in_place_of("Another option if you want to do a task for Edron would be to repeat killing 100 trolls. Would that suit your taste better?", troll_hunt)

local function offers(first, rule)
	return function(player)
		player = player:own()
		return hunting.fits(player, first) and rule(player) and true or false
	end
end

local function was_done(player, task)
	return hunting.has_begun(player, task.quest)
end

npcHandler:answers({
	{
		"task",
		when = offers(TROLLS, function(player)
			return not was_done(player, TROLLS)
		end),
		text = {
			"The trolls living west of our city have become quite a nuisance lately. Not that they are really dangerous to us, but still, we must show them that there's a line they shouldn't cross. ...",
			"I want you to kill 100 of them. If you succeed, I'll provide you some pretty coins and experience. Are you willing to take on this task?",
		},
		yes = troll_hunt, no = goblins_instead,
	},
	{
		"task",
		when = offers(GOBLINS, function(player)
			return not was_done(player, GOBLINS)
		end),
		text = {
			"It's not only the trolls invading from the west coast. <sighs> Goblins also have a lair there where they constantly prepare for their next attack. ...",
			"If you could kill 150 goblins for us, that'd be a good start. Would you be willing to help us in this matter?",
		},
		yes = goblin_hunt, no = trolls_instead,
	},
	{
		"task",
		when = offers(TROLLS, function()
			return true
		end),
		text = "Currently there is no new task I could entrust you with. However, you can repeat killing {goblins} or {trolls}. Which would you prefer?",
		answers = {
			{
				"troll", reset = true, action = troll_hunt.action,
				text = "I'm pleased with your eagerness. To reach your goal, you have to kill the brown trolls and troll champions. Good luck!",
			},
			{
				"goblin", reset = true, action = goblin_hunt.action,
				text = "Fine then! You can kill normal goblins as well as scavengers and assassins on the lower levels, but beware, they are a bit harder. Have a good hunt!",
			},
		},
	},
})
npcHandler:answers(talk.about(ROTWORMS, {
	from = { talk.NEVER, 1 },
	asks = "Maybe you have noticed the numerous rotworms that burrowed under Edron. They're quite a pest. You look strong enough to be able to vanquish a few for us. Do you think you can kill 300 rotworms?",
	agrees = {
		"Great! You can find rotworms south of the city, for example. Take a rope and shovel and look for loose stone piles to dig open. ...",
		"You can kill normal rotworms as well as their larger brothers, the carrion worms, to fulfil your task. Be careful and good luck!",
	},
	busy = "Keep going!", done = "Well done!", to = 1, pays = "done",
}))
npcHandler:answers(talk.about(CYCLOPES, {
	from = { talk.NEVER, 1 },
	asks = {
		"We've successfully driven the minotaurs off this island, but the underground city of the cyclopes - Cyclopolis - is still standing. ...",
		"We're always looking for adventurers who'd help us decimate the number of cyclopes. Will you assist the city of Edron by killing 500 of them?",
	},
	agrees = {
		"I'm impressed with your dedication and courage. I can't show you the exact location of cyclopolis on the map though. It is somewhere north of Edron city. ...",
		"Exit the city and go through a mountain passage leading to the west, then keep on heading north. The entrance is marked by large, obelisk-like stones arranged in a circle. ...",
		"You can kill normal cyclopes as well as drones and smiths to reach your goal. Good hunting!",
	},
	busy = "Keep going!", done = "Well done!", to = 1, pays = "done",
}))
