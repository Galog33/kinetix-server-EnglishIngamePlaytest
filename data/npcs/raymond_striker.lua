local hunting, talk = include("quests/hunting_tasks"), include("quests/hunting_talk")

local npcHandler = npc("Raymond Striker", {
	job = "sailor",
	outfit = { look = 151, head = 39, body = 77, legs = 98, feet = 95, addons = 1 },
	messages = {
		greet = "Be greeted. Is there anything I can {do for you}?",
		farewell = "Good bye.",
		walkaway = "Oh well.",
	},
})

local isles = include("quests/storyline").new("U7_8.TheShatteredIsles.", "ReputationInSabrehaven")
local OUTFIT = "U7_8.PirateOutfits.PirateBaseOutfit"
local PILLOW, MODEL_SHIP = 6105, 2994
local PIRATE_OUTFITS = { 151, 155 }

-- Under the spell of the mermaid: 0 he only thinks of her, 1 he told about her
-- and 3 he is himself again.
local function under_the_spell(state)
	return function(player)
		return isles.get(player, "APoemForTheMermaid") == state
	end
end

-- One of his missions: `at` is how far it is, and those that begin wait for the
-- one before.
local BEFORE = { RaysMission2 = "RaysMission1", RaysMission3 = "RaysMission2" }

local function step(given)
	local name, at = given.mission, given.at
	local before = not at and BEFORE[name]
	given.mission, given.at = nil, nil
	given.from = given.from or { 0, 100 }
	given.when = function(player)
		return isles.get(player, name) == (at or 0) and (not before or isles.get(player, before) == 3)
	end
	return isles.step(given)
end

local MERMAID = {
	"mermaid", reset = true,
	text = "The mermaid is the most beautiful creature I have ever met. She is so wonderful. It was some kind of magic as we first met. A look in her eyes and I suddenly knew there would be never again another woman in my life but her.",
	action = isles.moves({ sets = { APoemForTheMermaid = 1 } }),
}
npcHandler:answers({
	{
		"eleonore",
		when = function(player)
			return isles.get(player:own(), "APoemForTheMermaid") < 1
		end,
		text = "Eleonore ... Yes, I remember her... vaguely. She is a pretty girl ... but still only a girl and now I am in love with a beautiful and passionate woman. A true {mermaid} even.",
		answers = { MERMAID },
	},
	isles.step({
		from = { 0, 100 }, when = under_the_spell(0),
		says = "Don't ask about silly missions. All I can think about is this lovely {mermaid}.", answers = { MERMAID },
	}),
	isles.step({
		from = 0, when = under_the_spell(3), to = 1,
		says = "Ask around in the settlement where you can help out. If you have proven your worth I might have some missions for you.",
	}),
	step({
		mission = "RaysMission1", from = 13, sets = { RaysMission1 = 1 },
		says = {
			"Indeed, I could use some help. The evil pirates of Nargor have convinced an alchemist from Edron to supply them with a substance called Fafnar's Fire ...",
			"It can burn even on water and is a threat to us all. I need you to travel to Edron and pretend to the alchemist Sandra that you are the one whom the other pirates sent to get the fire ...",
			"When she asks for a payment, tell her 'Your continued existence is payment enough'. That should enrage any member of the Edron academy enough to refuse any further deals with the pirates.",
		},
	}),
	step({
		mission = "RaysMission1", at = 2, to = 15, sets = { RaysMission1 = 3 },
		says = "I think that means 'mission accomplished'. Hehe. I guess that will put an end to their efforts to buy any alchemical substance from Edron.",
	}),
	step({
		mission = "RaysMission2", sets = { AccessToNargor = 1, RaysMission2 = 1 },
		says = {
			"The mission on which I will send you is vital to our cause. It is a sabotage mission. Nargor is guarded by several heavy catapults. ...",
			"I need you to sabotage the most dangerous of those catapults which can be found right in their harbour, aiming at ships passing by the entrance. ...",
			"Get a fire bug - you can buy them in Liberty Bay - and set this catapult on fire. ...",
			"Make sure to use the bug on the left part of the catapult where its lever is. That is where it's most vulnerable. ...",
			"If you see a short explosion, you will know that it worked. I will tell Sebastian to bring you to Nargor, but beware. ...",
			"Of course, he can't drop you off directly in the pirate's base. However, we have discovered a secret way into the Howling Grotto. ...",
			"Try to make your way through the caves of Nargor to reach their harbour. This is where you will find the catapult in question.",
		},
	}),
	step({
		mission = "RaysMission2", at = 2, from = 16, to = 18, sets = { RaysMission2 = 3 }, says = "You did it! Excellent!",
	}),
	step({
		mission = "RaysMission3", sets = { RaysMission3 = 1 },
		says = {
			"If you manage to accomplish this vital mission you will prove yourself to be a worthy member of our community. I might even grant you your own ship and pirate clothing! ...",
			"So listen to the first step of my plan. I want you to infiltrate their base. Try to enter their tavern, which means that you have to get past the guard. ...",
			"You will probably have to deceive him somehow, so that he thinks you are one of them. ...",
			"In the tavern, the pirates feel safe and plan their next strikes. Study ALL of their maps and plans lying around ...",
			"Afterwards, return here and report to me about your mission.",
		},
	}),
	isles.step({
		from = { 0, 100 },
		when = function(player)
			for number = 1, 3 do
				if isles.get(player, "TavernMap" .. number) ~= 1 then
					return false
				end
			end
			return isles.get(player, "RaysMission3") == 1
		end,
		to = 20, sets = { RaysMission3 = 3, RaysMission4 = 1 },
		says = {
			"Well done, my friend. That will help us a lot. Of course there are other things to be done though. ...",
			"I learned that Klaus, the owner of the tavern, wants me dead. He is offering any of those pirates a mission to kill me....",
			"If we could convince him that you fulfilled that mission, the pirates will have the party of their lives. This would be our chance for a sneak attack to damage their boats and steal their plunder! ...",
			"Obtain this mission from him and learn what he needs as a proof. Then return to me and report to me about your mission so we can formulate an appropriate plan.",
		},
	}),
	step({
		mission = "RaysMission4", at = 2, sets = { RaysMission4 = 3 },
		says = "My pillow?? They know me all too well... <sigh> I've owned it since my childhood. However. Here, take it and convince him that I am dead.",
		run = function(player)
			player:hand(PILLOW)
		end,
	}),
	step({
		mission = "RaysMission4", at = 4, to = 21, sets = { RaysMission4 = 5 },
		says = {
			"Incredible! You did what no other did even dare to think about! You are indeed a true hero to our cause ...",
			"Sadly I have no ship that lacks a captain, else you would of course be our first choice. I am still true to my word as best as I am able. ...",
			"So take this as your very own ship. Oh, and remind me about the pirate outfit sometime.",
		},
		run = function(player)
			player:hand(MODEL_SHIP)
		end,
	}),
	isles.step({
		word = "mermaid", from = 0, when = under_the_spell(3),
		says = "I am deeply ashamed that I lacked the willpower to resist her spell. Thank you for your help in that matter. Now my head is once more free to think about our {mission}.",
	}),
	{
		"pirate outfit", reset = true,
		when = function(player)
			player = player:own()
			return isles.get(player, "AccessToLagunaIsland") == 1 and isles.get(player, "RaysMission4") == 5 and player:quest(OUTFIT) < 1
		end,
		text = "Ah, right! The pirate outfit! Here you go, now you are truly one of us.",
		action = function(player)
			for _, outfit in ipairs(PIRATE_OUTFITS) do
				player:addOutfit(outfit)
			end
			player:own():set_quest(OUTFIT, 1)
			player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
		end,
	},
})

----------------------------------------------------------------- hunting pirates

-- Three times it leads to the hideout, and after that only to the reward.
local LAIRS, TIMES = 3, "Times.Pirates"
local pirates = hunting.others.pirates

local function is_friend(player)
	return isles.get(player, "RaysMission4") == 5
end

npcHandler:answers(talk.about(pirates, {
	may = is_friend,
	from = { talk.NEVER },
	asks = {
		"The pirates on Nargor are becoming more and more of a threat to us each day. I wish someone could get rid of them once and for all, but unfortunately they just keep coming! ...",
		"Only a dead pirate is a good pirate. I think killing a large number of them would definitely help us to make Sabrehaven a safer place. ...",
		"It doesn't matter how long it takes, but... would you be willing to kill 3000 pirates for us?",
	},
	agrees = "Perfect. I know it sounds like a lot, but really, take your time. You won't do it for nothing, I promise.",
	busy = "Go kill more pirates.",
	done = function(player)
		local times = hunting.get(player:own(), TIMES) + 1
		if times < LAIRS then
			return {
				"Hey, great. You've done well! As a small reward I give you some coins from our treasure box. Also, let me tell you an interesting piece of information. ...",
				"One of our spies told us about a secret hideout somewhere on Nargor. Supposedly, one of the four pirate leaders can be found there sometimes. If you dare go there, you might be able to face him or her in one on one combat. ...",
				"Beware though - prepare yourself well and only flee if you must. This might be your only chance to get into there, so be careful and don't die!",
			}
		elseif times == LAIRS then
			return {
				"This was probably the last time you will be able to enter that hideout. Well done, my friend, our thanks are with you. ...",
				"You are most welcome to keep on killing pirates for us though for some bucks and experience. If you want to do so, just ask me about a {task} anytime.",
			}
		end
		return "Ahh, thank you, my friend! What would we do without you? Here, take this reward for your efforts. If you want to continue to help us killing pirates, just ask me about that {task}."
	end,
	to = function(player)
		return hunting.get(player, TIMES) < LAIRS and 1 or 3
	end,
	pays = "done",
	ran = function(player)
		hunting.set(player, TIMES, hunting.get(player, TIMES) + 1)
	end,
}))

local function again(state, says)
	return {
		"task",
		when = function(player)
			player = player:own()
			return is_friend(player) and hunting.get(player, pirates.quest) == state
		end,
		text = says,
		yes = talk.begins(pirates, "Perfect. I know it sounds like a lot, but really, take your time. You won't do it for nothing, I promise."),
		no = "Then not.",
	}
end

npcHandler:answers({
	again(2, {
		"So you went into the leaders' hideout? I hope you were successful and got what you were looking for! Thank you, my friend. Pirates still keep coming here, unfortunately. ...",
		"Do you, by chance, would like to kill pirates again for us?",
	}),
	again(3, "Do you, by chance, would like to kill pirates again for us?"),
})
