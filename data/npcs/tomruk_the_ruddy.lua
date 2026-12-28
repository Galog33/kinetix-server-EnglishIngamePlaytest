local npcHandler = npc("Tomruk The Ruddy", {
	outfit = { look = 553 },
	says = {
		"Interesting reaction. Bloodcurdling. Must inspect further.",
		"This is really sanguine!",
		"Hmm... the conductors are too dry to transmit energy.",
		"Ah, fresh blood. My favourite.",
	},
	messages = {
		greet = "Hello hello! Always good to see fresh blood! What brings you here?",
	},
})

local drefia = include("quests/drefia")

local function at(from, to)
	return function(player)
		return drefia.between(player:own(), from, to or from)
	end
end

local function goes_to(step)
	return function(player)
		drefia.mark(player:own(), step)
	end
end

local errands = include("quests/errands")
local EMPTY_VIAL, RUBY_VIAL, TAINTED_VIAL, ESSENCE, FRAGMENT = 19100, 19101, 19102, 19133, 18933

npcHandler:setCallback(CALLBACK_GREET, function(_, player)
	npcHandler:setMessage(MESSAGE_GREET, at(37)(player) and "Hello hello! Did you bring those {blood} samples?"
		or at(40)(player) and "Hello hello! Well now, painted all those blood pagodas properly?"
		or at(41)(player) and "Hello hell- oh, you've come for the {scroll}, haven't you?"
		or "Hello hello! Always good to see fresh blood! What brings you here?")
	return true
end)

local samples = errands.deal({
	takes = { { RUBY_VIAL, 1 }, { TAINTED_VIAL, 1 } }, gives = { { ESSENCE, 1 } }, missing = "You haven't got any blood.",
	thanks = {
		"Now, let me see... yes... yes... very good. Let me add THIS ..... swill it... there. Sanguine! ...",
		"We're not finished yet. Take this tainted blood vial ...",
		"Dab some drops from it on to the four blood pagodas in the inner circle here. Then pull the lightning lever over there.",
	},
	action = goes_to(38),
})
local painted = {
	text = {
		"Sanguine! Did you see those sparks! We definitely had some energy transfer! Well done! Now, for your reward. ...",
		"Err... I would awfully like to know more about the scroll ...",
		"Would you settle for a heartfelt handshake instead - oh, you wouldn't? Well, er, okay ...",
		"Give me a minute or two to retrieve it. Ask me for the {scroll} or the {mission}",
	},
	action = goes_to(41), reset = true,
}
local parts = {
	text = "My heart bleeds to part from it. Here. Extend your hand - I'll just retrieve some blood from in exchange - HOLD STILL.",
	reset = true,
	action = function(player)
		goes_to(42)(player)
		player:own():hand(FRAGMENT, 1)
	end,
}

npcHandler:answers({
	{
		"scroll", also = { "mission" }, when = at(35),
		text = {
			"So someone sent you after a scroll, eh? A stroll for a scroll! <chuckles> Sounds like an old-fashioned necromancer thing. ...",
			"Well, this piece here is a rather fascinating thing - see those strange blood stains? - ...",
			"My predecessors have had it for quite a while without finding out more - I was hoping to investigate, but there's always so much to do! ...",
			"Ah, so you want it, too? Well, do me a favour: fetch two samples and assist in my experiment, in exchange for the scroll piece. {Yes}?",
		},
		yes = {
			text = {
				"Sanguine! I need two different blood samples - The first one from the necromancer's pure blood chamber. ...",
				"I was barred from the premises. For my research! Shameful! I'm a martyr to the cause - oh, the second sample you said? ...",
				"The second sample you must retrieve from the sacrificial chamber in the ancient vampire crypts, first floor, far west. ...",
				"Take these two sterilised vials, one for each blood basin. Oh, I wish I could go myself! Come back when you have filled both vials.",
			},
			reset = true,
			action = function(player)
				goes_to(36)(player)
				player:own():hand(EMPTY_VIAL, 2)
			end,
		},
	},
	{
		"scroll", also = { "mission", "blood", "yes" }, when = at(37),
		text = "Hello hello! Did you bring those blood samples?", answers = samples,
	},
	{
		"scroll", also = { "mission", "yes" }, when = at(40),
		text = "Hello hello! Well now, painted all those blood pagodas properly?", yes = painted,
	},
	{
		"scroll", also = { "mission", "yes" }, when = at(41),
		text = "Hello hell- oh, you've come for the scroll, haven't you?", yes = parts,
	},
})
