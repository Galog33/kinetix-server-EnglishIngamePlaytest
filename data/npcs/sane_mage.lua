local npcHandler = npc("Sane Mage", {
	outfit = { look = 394 },
	says = {
		"Hm? What is the meaning of all this?",
		"What have I become? What is slime if it's not for everyone?",
		"Slime! Everywhere! SLIME TIME! Or... not?",
	},
	messages = {
		greet = "...er... hello? Yes...? Well, if... if you have any questions - I am not even here.",
		farewell = "Yes... then, goodbye.",
		walkaway = "Yes... then, goodbye.",
	},
	answers = {
		{ "name", text = "I AM THE... I mean... I am - what is a mage, if he is not {mad}? If he isn't... raging? I am... I am just sane. A sane mage." },
		{ "mad", text = "I am not mad... I- YES, that's the whole problem, isn't it? What's going on, what's happening to me? I don't even know anymore." },
		{ "vacation", text = "Yes, well... I'm taking a break. It will take some time. I don't know how long I just... I want to get away from all this for some time, that's it." },
		{ "mission", text = "Slime is my mission. Is there anything more important? There isn't. To me. Right now at least." },
		{ "quest", text = "Slime is my mission. Is there anything more important? There isn't. To me. Right now at least." },
		{ "help", text = "You want to help me? HELP me? You? Who... who are you anyway? Ah nevermind." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "job") then
		npcHandler:say({
			"Well I conduct experiments. Viscosity, consistency and overall elegance of {SLIME}. Fungus, I am currently working on a formula for the perfect {slime fungus}.",
			"Not... right now, though. I am currently... on {vacation}. {Vacation}, yes. All my experiments went wrong. WRONG. Everything. I tried everything but still.",
			"It's always the same, the {fungus} grows, I am EXCITED and... well... WHAAAAAM! It just EXPLODES! It spreads, covers everything.",
			"At least I have my trusty {servants} helping me to clean up. They do ALL the work. Removing ALL the slime. At least they're working as intended. I designed them, you know.",
			"However, sometimes people come and just... DESTROY them! Destroy my work!! Why? Do those people help me removing the slime instead? NO! Not at all.",
			"All they do is ruining my experiments, my perfect testing conditions. It makes me just FURIOUS! And boy do I get FURIOUS, I tell you.",
		}, npc, creature)
	elseif table.contains({ "slime", "fungus" }, message) then
		npcHandler:say({
			"My experiments, my work - not at the moment, however. I'm on vacation. Trying to get away from it... it's all not right. Why... why am I doing this anyway.",
			"NO! I should not talk like that, I just... I shouldn't. That's not even ME. I... I used to be MAD. A MAD SCIENTIST! THE BEST! THE... the... WORST! A SUPERLATIVE! Ah, nevermind.",
		}, npc, creature)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
