local QUEST = "U8_2.TheInquisitionQuest."
local QUESTLINE, MISSION, DUST = QUEST .. "Questline", QUEST .. "Mission03", QUEST .. "StorkusVampiredust"
local RANK, DOOR = "U8_2.VampireHunterQuest.Rank", "U8_2.VampireHunterQuest.Door"
local VAMPIRE_DUST, WANTED_DUST, RING, TOKEN, BLOODY_REWARD = 5905, 20, 7924, 8192, 8191

local npcHandler = npc("Storkus", {
	job = "trader",
	outfit = { look = 160, head = 57, body = 59, legs = 118, feet = 114 },
	messages = {
		greet = "Greetings, |PLAYERNAME|! Good you're showing up.",
	},
})

local function at(first, last)
	return function(player)
		local step = player:own():quest(QUESTLINE)
		return step >= first and step <= (last or first)
	end
end

---------------------------------------------------------------- the vampire dust

local function has_accepted(player)
	return at(6)(player) and player:own():has_begun(DUST)
end

local function brings_no_dust(player)
	return player:getItemCount(VAMPIRE_DUST) == 0
end

local function dust_offered(player)
	return math.min(player:getItemCount(VAMPIRE_DUST), WANTED_DUST - player:own():quest(DUST))
end

local function take_dust(player)
	local own, count = player:own(), dust_offered(player)
	if count > 0 and own:take(VAMPIRE_DUST, count) then
		own:set_quest(DUST, own:quest(DUST) + count)
	end
end

------------------------------------------------------ the ranks of vampire hunters

-- What each rank asks for and what one learns from him.
local RANKS = {
	{ 1, 1000, "Ye' brought the token needed to advance to the first vampire hunter rank. I consider that a fluke, but still, congrats! Let me share some of my experience with ye'." },
	{ 4, 5000, "Ye' brought the four tokens needed to advance to the second vampire hunter rank. Pretty lucky ye' are! Let me share some of my experience with ye'." },
	{ 5, 10000, "Ye' brought the five tokens needed to advance to the third vampire hunter rank. Wow, you're pretty determined! Let me share some of my experience with ye'." },
	{ 10, 20000, "Ye' brought the ten tokens needed to advance to the fourth vampire hunter rank. You're absolutely painstaking! Let me share some of my experience with ye'." },
	{ 30, 50000, "Ye' brought the thirty tokens needed to advance to the fifth vampire hunter rank. You're completely obliterative, kid! Let me share some of my experience with ye'." },
	{ 50, 100000, "Ye' brought the fifty tokens needed to advance to the last vampire hunter rank. Now that's something. You're razing-amazing! Let me share some of my experience and a little something with ye'!" },
}

local function next_rank(player)
	return RANKS[player:own():quest(RANK) + 1]
end

local function has_tokens(player)
	return player:getItemCount(TOKEN) >= next_rank(player)[1]
end

local function promote(player)
	local own, rank = player:own(), next_rank(player)
	if not own:take(TOKEN, rank[1]) then
		return
	end
	own:set_quest(RANK, own:quest(RANK) + 1)
	player:addExperience(rank[2], true)
	if not next_rank(player) then
		own:hand(BLOODY_REWARD)
		own:set_quest(DOOR, 1)
	end
end

npcHandler:answers({
	{
		"mission",
		when = function(player)
			return at(6)(player) and not has_accepted(player)
		end,
		text = "So they've sent another one? I just hope ye' better than the last one. Are ye' ready for a mission?",
		yes = {
			text = "As they might have told ye', I'm a vampire hunter. If ye' want to be of any help, ye' can assist me with some of my tasks and bring me 20 ounces of vampire dust. This gives me some time to concentrate on a bigger project.",
			reset = true,
			action = function(player)
				player:own():set_quest(DUST, 0)
			end,
		},
		no = "Then don't waste my time.",
	},
	{
		"mission",
		when = function(player)
			return has_accepted(player) and player:own():quest(DUST) >= WANTED_DUST
		end,
		text = "Fine, you're done! Ye' should talk to me about your {mission} again now.",
		reset = true,
		action = function(player)
			player:own():set_quest(QUESTLINE, 7)
			player:own():set_quest(MISSION, 2)
		end,
	},
	{
		"mission",
		when = has_accepted,
		text = function(player)
			return ("So far ye've brought me %d of %d {vampire dusts}. Do ye' have any more with ye'?"):format(player:own():quest(DUST), WANTED_DUST)
		end,
		answers = {
			{ "yes", text = "Ye' have none with ye'!", when = brings_no_dust, reset = true },
			{
				"yes",
				text = function(player)
					local count = dust_offered(player)
					local left = WANTED_DUST - player:own():quest(DUST) - count
					return ("Ye've brought me %d vampire dusts. %s"):format(
						count, left == 0 and "Ask me for a {mission} to continue your quest." or ("Ye' need to bring %d more."):format(left)
					)
				end,
				reset = true,
				action = take_dust,
			},
			{ "no", text = "Then go and get some.", reset = true },
		},
	},
	{
		"mission",
		when = at(7),
		text = {
			"While ye' were keeping the lower ranks busy, I could get valuable information about some vampire lords. ...",
			"One of them is hiding somewhere beneath the Green Claw Swamp. I expect ye' to find him and kill him. ...",
			"But be warned: Without good preparation, ye' might get into trouble. I hope for ye' he will be sleeping in his coffin when ye' arrive. ...",
			"Before ye' open his coffin and drag that beast out to destroy it, I advise ye' to place some garlic necklaces on the stone slabs next to his coffin. That will weaken him considerably. ...",
			"Bring me his ring as proof for his death. And now hurry and good hunt to ye'.",
		},
		reset = true,
		action = function(player)
			player:own():set_quest(QUESTLINE, 8)
			player:own():set_quest(MISSION, 3)
		end,
	},
	{
		"mission",
		when = function(player)
			return at(9)(player) and player:getItemCount(RING) > 0
		end,
		text = {
			"Ding, dong, the vampire is dead, eh? So I guess ye' can return to Henricus and tell him that ye' finished your job here. I'm quite sure he has some more challenging task up his sleeve. ...",
			"One more thing before ye' leave: I already mentioned the master vampires. ...",
			"They are quite hard to find. If ye' stumble across one of them and manage to kill him, he will surely drop some token that proves his death. Bring me these tokens. ...",
			"If ye' kill enough of them, I might have a little surprise for ye'.",
		},
		reset = true,
		action = function(player)
			if player:own():take(RING) then
				player:own():set_quest(QUESTLINE, 10)
				player:own():set_quest(MISSION, 5)
			end
		end,
	},
	{ "mission", when = at(8, 9), text = "Have ye' killed the vampire lord? Because ye' have no his ring." },
	{
		"token",
		when = function(player)
			return at(11, 25)(player) and next_rank(player) ~= nil
		end,
		text = "Would ye' like to give me vampire tokens?",
		answers = {
			{
				"yes",
				when = has_tokens,
				text = function(player)
					return next_rank(player)[3]
				end,
				reset = true,
				action = promote,
			},
			{ "yes", text = "Ye' don't have enough tokens.", reset = true },
			{ "no", text = "As ye' wish.", reset = true },
		},
	},
})
