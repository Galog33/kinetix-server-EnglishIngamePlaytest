local hunting, talk = include("quests/hunting_tasks"), include("quests/hunting_talk")

local function endConversationWithDelay(npcHandler, npc, creature)
	addEvent(function()
		npcHandler:unGreet(npc, creature)
	end, 1000)
end

local npcHandler = npc("Gabel", {
	job = "trader",
	outfit = { look = 80 },
	messages = {
		farewell = "Farewell, stranger. May Uman open your minds and your hearts to Daraman's wisdom!",
		walkaway = "Farewell, stranger. May Uman open your minds and your hearts to Daraman's wisdom!",
	},
})

local function greetCallback(npc, creature, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not MsgContains(message, "djanni'hah") and player:getStorageValue(Storage.Quest.U7_4.DjinnWar.Faction.Greeting) < 0 then
		npcHandler:say("Whoa! A human! This is no place for you, |PLAYERNAME|. Go and play somewhere else.", npc, creature)
		endConversationWithDelay(npcHandler, npc, creature)
		return false
	end

	if player:getStorageValue(Storage.Quest.U7_4.DjinnWar.EfreetFaction.Start) == 1 then
		npcHandler:say({
			"Hahahaha! ...",
			"|PLAYERNAME|, that almost sounded like the word of greeting. Humans - cute they are!",
		}, npc, creature)
		endConversationWithDelay(npcHandler, npc, creature)
		return false
	end

	npcHandler:say("Welcome, human |PLAYERNAME|, to our humble abode.", npc, creature)
	npcHandler:setInteraction(npc, creature)

	return true
end

local story = include("quests/storyline").new("U7_4.DjinnWar.MaridFaction.", "Mission03")

local MISSION = {
	"All right. Listen! Thanks to Rata'mari's report we now know what Malor is up to: he wants to do to me what I have done to him - he wants to imprison me in Fa'hradin's lamp! ...",
	"Of course, that won't happen. Now, we know his plans. ...",
	"But I am aiming at something different. We have learnt one important thing: At this point of time, Malor does not have the lamp yet, which means it is still where he left it. We need that lamp! If we get it back we can imprison him again! ...",
	"From all we know the lamp is still in the Orc King's possession! Therefore I want to ask you to enter the well guarded halls over at Ulderek's Rock and find the lamp. ...",
	"Once you have acquired the lamp you must enter Mal'ouquah again. Sneak into Malor's personal chambers and exchange his sleeping lamp with Fa'hradin's lamp! ...",
	"If you succeed, the war could be over one night later! I and all djinn will be in your debt forever! May Daraman watch over you!",
}

npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:answers({
	-- Greeting
	{ "djanni'hah", run = greetCallback },
	story.step({
		from = 0,
		when = function(player)
			return story.get(player, "Mission02") ~= 2
		end,
		says = {
			"So you would like to fight for us, would you. Hmm. ...",
			"That is a noble resolution you have made there, human, but I'm afraid I cannot accept your generous offer at this point of time. ...",
			"Do not get me wrong, but I am not the kind of guy to send an inexperienced soldier into certain death! So you might ask around here for a more suitable mission.",
		},
	}),
	story.step({
		from = 0,
		says = {
			"Sooo. Fa'hradin has told me about your extraordinary exploit, and I must say I am impressed. ...",
			"Your fragile human form belies your courage and your fighting spirit. ...",
			"I hardly dare to ask you because you have already done so much for us, but there is a task to be done, and I cannot think of anybody else who would be better suited to fulfill it than you. ...",
			"Think carefully, human, for this mission will bring you into real danger. Are you prepared to do us that final favour?",
		},
		yes = { reset = true, text = MISSION, action = story.moves({ to = 1 }) },
		no = "As you wish.",
	}),
	story.step({
		from = 1, says = "You haven't finished your final mission yet. Shall I explain it again to you?",
		yes = { reset = true, text = MISSION },
		no = "As you wish.",
	}),
	story.step({
		from = 2, says = "Have you found Fa'hradin's lamp and placed it in Malor's personal chambers?",
		yes = {
			reset = true,
			text = {
				"Daraman shall bless you and all humans! You have done us all a huge service! Soon, this awful war will be over! ...",
				"Know, that from now on you are considered one of us and are welcome to trade with Haroun and Nah'bob whenever you want to!",
				"Farewell, stranger. May Uman open your minds and your hearts to Daraman's wisdom!",
			},
			action = story.moves({
				to = 3, sets = { DoorToEfreetTerritory = 1 },
				run = function(player)
					player:achieve("Marid Ally")
				end,
			}),
		},
		no = "Don't give up! May Daraman watch over you!",
	}),
	story.step({ from = 3, says = "There's no mission left for you, friend of the Marid. However, I have a {task} for you." }),
})

npcHandler:answers(talk.about(hunting.others.green_djinns, {
	may = function(player)
		return story.at(player) == 3
	end,
	from = { talk.NEVER, 3 },
	asks = {
		"You've proven to be an experienced soldier, human. Though I still hope the war to be over soon, the Efreet are still threatening our tower. ...",
		"Thus we need your help in killing the green ones. If you kill 500 green djinns or Efreet for us, I'll reward you with bonus experience and some extra gold pieces. Do you agree?",
	},
	agrees = "All right. May Daraman bless your hunt, human.",
	busy = "Come back when you kill 500 green djinns or Efreet.",
	done = {
		"You've done it, human! Daraman be praised! Take this for your efforts. ...",
		"What's left to do now is seek out Merikh the Slaughterer, an especially cruel Efreet. He hides somewhere in Yalahar. I don't know if you can kill him, but you should at least try.",
	},
	to = 1, pays = "done",
	back = {
		"So you've been there and faced Merikh the Slaughterer! Whether you killed him or not, I hope your presence at least scared him. He is so mighty that we can only hope to truly defeat him one day. ...",
		"When you've recovered from your fight and would like to kill green djinns in our service again, just talk to me about that task.",
	},
}))
