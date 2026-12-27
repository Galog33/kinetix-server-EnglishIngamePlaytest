local npcHandler = npc("Brutus The Baker", {
	-- ASSUMED(15.40): the sources do not show the clothes
	outfit = { look = 128, feet = 114, addons = 1 },
	says = { "I guess we made it this year!" },
	messages = {
		greet = "Hi there |PLAYERNAME|. I guess you are here to assist me in my {job}!",
		farewell = "Good bye.",
		walkaway = "Good bye.",
	},
	answers = {
		-- The topics are the ones of the transcript of the wiki, with shorter lines
		{ "name", text = "I am Brutus. Brutus the baker, that is." },
		{ "job", text = "I'm a member of the Magic Bakery Alliance. We further the knowledge of bakery for the benefit of mankind." },
		{ "goal", text = "Year after year we try to {reclaim} a part of {Kullu}'s wisdom from Cake {Keep} Isle." },
		{ "reclaim", text = "Now we are on his isle and can gather some of his secrets before it vanishes again. To experiment with them we need your {help}!" },
		{ "kullu", text = "A great mage and an even greater cook, with a very sweet tooth. He retreated from our world to study recipes and {spells}, and nobody knows what became of him." },
		{ "spell", text = "His spells are highly sought after. He sold a few minor ones, and there are {rumours} about others." },
		{ "rumour", text = "They say that one makes everything taste sweet, and another one refills a cup as long as there is something left in it." },
		{ "keep", text = "He put his keep on an isle that he could take out of our world. But he never could protect it against cakes, so we thought of the {bridge}." },
		{ "bridge", text = "Gingerbread boats did not work. What we take from the cake {golems} makes a bridge that holds." },
		{ "golem", text = "Our first expedition nearly vanished with the isle. The spells of their escape left tunnels to their home cities, and the golems come through them. But they are our {chance}, too." },
		{ "chance", text = "Slain golems give us sugary mortar. The raw cake material comes from golems that are lured alive into our extraction machines." },
		{ "help", text = "Step on the cake base of the isle, then go to one of our machines in Thais, Carlin, Darashia, Liberty Bay and Edron. It extracts the cake mass that sticks to you. Come back to the isle before you go to the next one. Feed all five and I give you a special {reward}." },
		{ "mission", text = "Step on the cake base of the isle, then go to one of our machines in Thais, Carlin, Darashia, Liberty Bay and Edron. It extracts the cake mass that sticks to you. Come back to the isle before you go to the next one. Feed all five and I give you a special {reward}." },
		{ "reward", text = "Even our failed experiments are good for something: furniture, storage and decoration. If you have fed all five machines I can hand you {one}." },
		{ "one", text = "You have a choice of three rewards: a cake {cabinet}, a cake {backpack} or a cake {tapestry}. I also have a sweet and tasty {cupcake} for you." },
	},
})

local function claim(npc, creature, player, kind, choice)
	local result = PieceOfCake.claim(player, kind, choice)
	local cupcake = kind == "cupcakes"
	if result == "ok" then
		npcHandler:say(cupcake and "Here it is. Enjoy your meal!" or "Here it is. Handle it with care.", npc, creature)
	elseif result == "mission" then
		npcHandler:say("I am sorry, but you did not earn your reward yet.", npc, creature)
	elseif result == "claimed" then
		npcHandler:say(cupcake and "Sorry, but you already got a cupcake this year." or "Sorry, but you already got a reward this year.", npc, creature)
	else
		npcHandler:say("You cannot carry it now.", npc, creature)
	end
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	for _, kind in ipairs({ "cupcakes", "rewards" }) do
		for choice in pairs(PieceOfCake.config[kind]) do
			if MsgContains(message, choice) then
				claim(npc, creature, player, kind, choice)
				return true
			end
		end
	end
	if MsgContains(message, "cupcake") then
		if PieceOfCake.countMachines(player) < #PieceOfCake.config.cities then
			npcHandler:say("I am sorry, but you did not earn your reward yet.", npc, creature)
		else
			npcHandler:say("You can have a {blueberry}, a {strawberry} or a {lemon} cupcake. Blueberries bring back your mana, strawberries heal your wounds and lemons steady your hand and sharpen your eyes. Which one do you want?", npc, creature)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
