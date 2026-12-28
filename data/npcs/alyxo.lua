local npcHandler = npc("Alyxo", {
	job = "trader",
	outfit = { look = 330 },
	messages = {
		greet = "Greetings. How can I help you?",
		walkaway = "Well, bye then.",
	},
})

local QUEST = "U12_20.KilmareshQuest."
local DEMONS = { "Twelve.Bragrumol", "Twelve.Mozradek", "Twelve.Xogixath" }
local STAGE, CULTISTS = QUEST .. "Twelve.Boss", QUEST .. "Thirteen.Fafnar"
local LYRE, PRESENT = QUEST .. "Thirteen.Lyre", QUEST .. "Thirteen.Presente"
-- One is where the count of the cultists begins.
local ALL_CULTISTS = 301
local IVORY_LYRE, TORTOISE, PETRIFIED, EMBLEM = 31447, 31445, 31446, 31574

local function at(quest, step)
	return function(player)
		return player:own():quest(quest) == step
	end
end

local function carries(kind)
	return function(player)
		return player:getItemCount(kind) > 0
	end
end

local function demons_gone(player)
	for _, name in ipairs(DEMONS) do
		if player:own():quest(QUEST .. name) < 2 then
			return false
		end
	end
	return player:own():quest(STAGE) == 2
end

local function all_told(player)
	local own = player:own()
	return own:quest(STAGE) == 4 and own:quest(CULTISTS) > ALL_CULTISTS and own:quest(LYRE) == 4 and own:quest(PRESENT) == 3
end

npcHandler:answers({
	{
		"mission",
		text = "Three demons were summoned near the city: Bragrumol, Mozradek and Xogixath. Would you rid Kilmaresh of them?",
		when = at(STAGE, 1),
		yes = {
			text = "How brave. They hide in caves beneath the steppe. Come back when all three are dead.",
			reset = true,
			action = function(player)
				player:own():set_quest(STAGE, 2)
				for _, name in ipairs(DEMONS) do
					player:own():set_quest(QUEST .. name, 1)
				end
			end,
		},
		no = "I understand. They are terrible foes.",
	},
	{
		"mission",
		text = "All three demons are dead! But there is more to be done. Would you help me once again?",
		when = demons_gone,
		yes = {
			text = {
				"Thank you. First, slay 300 {fafnar cultists}: Priestesses of the Wild Sun and Burning Gladiators. ...",
				"Then find a present for my beloved Narsai: a {small tortoise}. And my ivory {lyre} was stolen. Moe may know something about it.",
			},
			reset = true,
			action = function(player)
				player:own():set_quest(STAGE, 4)
				player:own():set_quest(CULTISTS, 1)
				player:own():set_quest(LYRE, 1)
				player:own():set_quest(PRESENT, 1)
			end,
		},
		no = "A pity.",
	},
	{ "mission", text = "The demons still threaten Kilmaresh. Please slay all three.", when = at(STAGE, 2) },
	{
		"mission",
		text = "You have done everything I asked for. Take this sunray emblem with my thanks. Saideh could need someone like you: look behind the waterfall at the western cliffs.",
		when = all_told,
		reset = true,
		action = function(player)
			player:own():set_quest(STAGE, 5)
			player:own():hand(EMBLEM)
			player:own():achieve("Sculptor Apprentice")
			if player:own():quest(QUEST .. "Fourteen.Remains") < 1 then
				player:own():set_quest(QUEST .. "Fourteen.Remains", 1)
			end
		end,
	},
	{
		"mission",
		text = "Tell me about the {fafnar cultists}, the {small tortoise} and the {lyre} when you are done.",
		when = at(STAGE, 4),
	},
	{
		"fafnar cultists",
		text = "The cult will remember this. Thank you!",
		when = at(CULTISTS, ALL_CULTISTS),
		reset = true,
		action = function(player)
			player:own():set_quest(CULTISTS, ALL_CULTISTS + 1)
		end,
	},
	{ "fafnar cultists", text = "Slay 300 of them, and the city can breathe again.", when = at(STAGE, 4) },
	{
		"lyre",
		text = "My lyre! I never thought I would hold it again. I thank you with all my heart.",
		when = function(player)
			return at(LYRE, 3)(player) and carries(IVORY_LYRE)(player)
		end,
		reset = true,
		action = function(player)
			if player:own():take(IVORY_LYRE) then
				player:own():set_quest(LYRE, 4)
			end
		end,
	},
	{ "lyre", text = "It is made of ivory and was stolen from me. Ask Moe about it.", when = at(STAGE, 4) },
	{
		"small tortoise",
		text = "How cute! Narsai will love it. Thank you!",
		when = function(player)
			return at(PRESENT, 1)(player) and carries(TORTOISE)(player)
		end,
		reset = true,
		action = function(player)
			if player:own():take(TORTOISE) then
				player:own():set_quest(PRESENT, 3)
			end
		end,
	},
	{ "small tortoise", text = "Young goannas sometimes carry one, and some were caught at sea with a net.", when = at(PRESENT, 1) },
	{
		"small tortoise",
		text = "Another tortoise? If you wish, I can turn it to stone with one gaze. Shall I?",
		when = carries(TORTOISE),
		yes = {
			text = "There you are: a petrified tortoise.",
			reset = true,
			action = function(player)
				if player:own():take(TORTOISE) then
					player:own():hand(PETRIFIED)
				end
			end,
		},
		no = "Better so for the poor thing.",
	},
})
