local errands = include("quests/errands")

local npcHandler = npc("Moe", {
	job = "trader",
	outfit = { look = 118 },
	says = {
		"The menu of the day sounds delicious!",
		"The last visit to the theatre was quite rewarding.",
		"Such a beautiful and wealthy city - with so many opportunities ...",
	},
	messages = {
		greet = "Greetings, traveller. It seems, you're a {guest} here, just like me.",
		walkaway = "Well, bye then.",
	},
})

local QUEST = "U12_20.KilmareshQuest."
local DEAL, READY, LYRE = QUEST .. "Fourth.Moe", QUEST .. "Fourth.MoeTimer", QUEST .. "Thirteen.Lyre"
local FEATHERS = { { 31437, 10 } } -- sphinx feathers
local RING = 31306
local STEALS_FOR = 60 * 60

local function at(quest, step)
	return function(player)
		return player:own():quest(quest) == step
	end
end

local CONDITION = "I guess I could do this, yes. But I have to impose a condition. If you bring me ten sphinx {feathers} I will steal this ring for you."

local function agree(player)
	player:own():set_quest(DEAL, 2)
end

npcHandler:answers({
	{ "help", also = { "ring" }, text = CONDITION, when = at(DEAL, 1), action = agree },
	{
		"feathers",
		text = "Thank you! They look so pretty, I'm very pleased. Agreed, now I will steal the ring from the Ambassador of Rathleton. Just be patient, I have to wait for a good moment.",
		when = function(player)
			return at(DEAL, 2)(player) and errands.carries(player, FEATHERS)
		end,
		action = function(player)
			errands.take(player, FEATHERS)
			player:own():set_quest(DEAL, 3)
			player:own():set_quest(READY, os.time() + STEALS_FOR)
		end,
	},
	{
		"feathers",
		also = { "ring", "help" },
		text = "If you bring me ten sphinx {feathers}, I will steal this ring for you.",
		when = at(DEAL, 2),
	},
	{
		"ring",
		text = "You're arriving at the right time. I have the ring you asked for. I just had to wait until the Ambassador left his residence and then I climbed in through the window. Here it is.",
		when = function(player)
			return at(DEAL, 3)(player) and player:own():quest(READY) <= os.time()
		end,
		action = function(player)
			player:own():set_quest(DEAL, 4)
			player:own():hand(RING)
		end,
	},
	{
		"ring",
		also = { "feathers" },
		text = "I will steal it, promised. I'm just waiting for a good moment.",
		when = at(DEAL, 3),
	},
	{
		"lyre",
		text = "I'm ashamed to admit it, but yes, I took the lyre. It is hidden in a tomb west of the city, below the lair of a demon. I will leave the door open for you.",
		when = at(LYRE, 1),
		action = function(player)
			player:own():set_quest(LYRE, 2)
		end,
	},
	{ "lyre", text = "You already know where the lyre is.", when = at(LYRE, 2) },
})
