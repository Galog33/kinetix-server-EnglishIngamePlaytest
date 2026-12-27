local npcHandler = npc("Elathriel", {
	job = "banker",
	outfit = { look = 64 },
	messages = {
		greet = "Be greeted |PLAYERNAME|. What is your {business} near the {hellgate}?",
		walkaway = "Asha Thrazi, stranger!",
		farewell = "Asha Thrazi, stranger!",
	},
	answers = {
		{ "business", text = "I am the leader of the Kuridai and the Az'irel of Ab'Dendriel. Humans would call it {sheriff}, executioner, or avenger." },
		{ "sheriff", text = "Sometimes people get imprisoned for some time. True criminals will be cast out and for committing the worst crimes offenders are thrown into the hellgate." },
		{ "executioner", text = "Sometimes people get imprisoned for some time. True criminals will be cast out and for committing the worst crimes offenders are thrown into the hellgate." },
		{ "avenger", text = "Sometimes people get imprisoned for some time. True criminals will be cast out and for committing the worst crimes offenders are thrown into the hellgate." },
		{ "hellgate", text = "It was here among other structures, like the depot tower, before our people came here. It's secured by a sealed door." },
		{ "sealed", text = "For safety we keep the door to the hellgate locked all times. I have the {keys} to open it when needed." },
		{ "door", text = "For safety we keep the door to the hellgate locked all times. I have the {keys} to open it when needed." },
		{ "name", text = "Not that I like to talk to you, but I am Elathriel Shadowslayer." },
		{ "army", text = "It's one of the more useful concepts we can learn from the other races." },
		{ "king", text = "It's hard for some of my people to grasp the true concept of a strong leader." },
		{ "magic", text = "I mastered some battle spells." },
		{ "time", text = "I couldn't care less." },
		{ "eloise", text = "A human weakling, not much more." },
		{ "tibianus", text = "A human weakling, not much more." },
		{ "druid", text = "Druidic magic is too peaceful for my taste." },
		{ "sorcerer", text = "I have seen human sorcerers doing some impressive things ... before they died." },
		{ "dwarfs", text = "We might use the shelter earth and hills provide us, but their obsession for metal is a waste of time." },
		{ "trolls", text = "Like all inferior races, they can be at least of use for something good. The other castes are just jealous of us making use of them." },
		{ "excalibug", text = "I still doubt it exists." },
		{ "ferumbras", text = "Even if he'd walk through the town above, the other castes would not see the necessity to follow OUR way." },
		{ "elves", text = "My people are divided in castes in these times, until they comprehend that only the way of the Kuridai can save us all." },
		{ "cenath", text = "Arrogant bastards, but they wield quite powerful magic." },
		{ "teshial", text = "Dreamers are of no practical use. I don't mourn their demise." },
		{ "deraisim", text = "Confused cowards. For all their skill, they still tend to hide and run. What a waste." },
		{ "kuridai", text = "We are the heart of the elven society. We forge, we build, and we don't allow our people to be pushed around." },
		{ "carlin", text = "We watch this city and the actions of its inhabitants closely." },
		{ "venore", text = "The merchants of venore provide us with some useful goods. Still I an convinced that they get more out of our bargain then we do." },
		{ "thais", text = "The Thaian kingdom and we share some enemies, so it's only logical to cooperate in a few areas." },
		{ "offer", text = "I offer hardly anything except for knowledge of {spells}." },
		{ "buy", text = "I offer hardly anything except for knowledge of {spells}." },
		{ "sell", text = "I offer hardly anything except for knowledge of {spells}." },
		-- Greeting message
		{ "ashari", text = "Be greeted |PLAYERNAME|. What is your {business} near the {hellgate}?", greets = true },
		--Farewell message
		{ "asgha thrazi", text = "Asha Thrazi, |PLAYERNAME|.", parts = true },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "key") then
		npcHandler:say(
			"If you are that curious, do you want to buy a key for 5000 gold? \z
						Don't blame me if you get sucked in.",
			npc,
			creature
		)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			local player = Player(creature)
			if player:removeMoneyBank(5000) then
				npcHandler:say("Here it is.", npc, creature)
				local key = player:addItem(2970, 1)
				if key then
					key:setActionId(3012)
				end
			else
				npcHandler:say("Come back when you have enough money.", npc, creature)
			end
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "no") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("Believe me, it's better for you that way.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
