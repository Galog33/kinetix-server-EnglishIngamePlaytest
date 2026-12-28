local goshnar = include("quests/goshnar")

local function won(player)
	return player:own():data("soul_war.won") == true
end

local function is_pure(player)
	return goshnar:level(player:own()) == 0
end

local function still_waits(player)
	return goshnar:wait_left(player:own()) > 0
end

local npcHandler = npc("Flickering Soul", {
	job = "banker",
	outfit = { look = 1219, head = 6, body = 26, legs = 26, feet = 6 },
	still = true,
	messages = {
		greet = "Be greeted, living soul!",
	},
})

local function tell_shards(npc, player)
	local left = {}
	for _, boss in ipairs(goshnar.bosses) do
		if not goshnar:has(player:own(), boss) then
			left[#left + 1] = ("You haven't killed %s yet."):format(boss:match("%a+$"))
		end
	end
	local all = "You have defeated all the Goshnar's Bosses. Your soul shines brighter with each victory."
	npcHandler:say(#left > 0 and table.concat(left, " ") or all, npc, player)
	return true
end

npcHandler:answers({
	{ "living", text = "It has been a while since I roamed the world of the living in a mortal shell." },
	{ "mortal", text = "I had many names in my live. The one that would be the most recognizable is probably the name Goshnar. Even that was an assumed name that I took when I left my mundane past behind." },
	{
		"Goshnar",
		text = {
			"I was once known as the necromant king. ...",
			"For some it was meant as a curse, others used the name with reverence. To me it was just another stepping stone, in a life that burned with ambition.",
		},
	},
	{
		"ambition",
		text = {
			"My ambitions were high and knew no limits. Mastery over life and death was but a milestone that I wanted to accomplish. In the end I aspired probably somewhat like godhood. ...",
			"Though in hindsight even that wouldn't have been enough. There was a hunger in me that nothing could put to rest.",
		},
	},
	{ "milestone", text = "Everything in my life was just a tool to further my goals. The brotherhood of bones was just a tool for me. As was everyone or everything. In the path I had chosen nothing mattered but me and my ambitions." },
	{ "everything", text = "Necromancy was a passion at first, another tool while I amassed power and a crutch when my ambitions surpassed that what it could accomplish." },
	{
		"accomplish",
		text = {
			"I was so convinced about my brilliance, my greatness, my destiny. And this hunger for more, it let me not have peace at any point in my life. I was always driven. There was no time to rest. ...",
			"And there was no looking back. I never cared to remember my humble beginnings, what I had sacrificed to get where I was. All that I had left behind and that I had lost forever. ...",
			"Now I see the bitter irony. I could bring back the dead, but I couldn't create second chances. I couldn't restore the truly important things that I had lost.",
		},
	},
	{ "dead", text = "My demise did not meet me unprepared. As a powerful necromancer I had fettered my soul in the living world and the realms beyond. I had prepared for my return and was confident in my power." },
	{ "confident", text = "My soul wandered the plains of Zarganash, waiting for my wards to power up. Waiting for my soul to be slowly pulled back and manifest in the world of the living once again. What I had not taken into consideration was peace." },
	{
		"peace",
		text = {
			"Zarganash was not a place without its dangers, but for a soul as powerful as mine, there was little threat at all. For the first time in my existence I had to stop running forward. I had to wait for things to fit into their places. ...",
			"And me, who had seen things that horrible, they would have obliterated a lesser man's mind, finally took the time to look back. And what I saw was frightening in its own right. ...",
			"A great tiredness overcame me. With the flames of my ambitions calming down for the first time since I could remember, all my aspirations and plans seemed to petty and futile. ...",
			"Everything I had worked for and my plans for the things to come seemed pointless, and the things I had lost and never allowed myself to experience weighed heavily on my soul.",
		},
	},
	{
		"soul",
		text = {
			"I talked to other souls, lost in Zarganash, and most of them seemed like mirrors to myself. Their faults, their shortcomings, the things that were important to them and the things they had lost. ...",
			"It was all like miniature copies of my own grand plans and losses. It made me think. And the great tiredness weighed even more heavy on me. A weariness of the world, of the hunger that drove me.",
		},
	},
	{
		"weariness",
		text = {
			"Then I met a wise soul. A teacher that did not lecture. I never was impressed by anything but my own accomplishments. But the inner balance and peace of this soul, it did impress me. A lot. ...",
			"I, who fancied myself to have been the epitome of knowledge, learned things that were entirely new to me. But this knowledge wasn't about power. It was about me.",
		},
	},
	{ "knowledge", text = "I recognized the extent of my folly and failure. I decided not to return to the world of the living." },
	{
		"return",
		text = {
			"I decided to stay here, even pass on into the great beyond at some point. Yet I still feel the pull of my fetters. I can faintly hear those who think they are my followers, calling to me.",
			"And I feel others, many others who crave my powers and try to bring me back for their own gain.",
		},
	},
	{
		"fetters",
		text = {
			"Over my time in Zarganash I split away the parts of me that my worldly fetters were bound to. Yet I had to recognize that they are still a part of me and I'm bound to them. ...",
			"The fetters and the efforts to call me back are empowering them. I feel them growing in strength and gaining awareness on their own. ...",
			"They are beginning to feed not only on the fetters and incarnations but also on me. As I grow weaker, they grow more powerful over time.",
		},
	},
	{ "powerful", text = "The only way I can get rid of them is to disperse them, to 'kill' them so to say. But they are tainted parts of myself and even going near them might endanger my sanity and stability. So all I can do is to ask you to do this daunting task." },
	{
		"task", when = won, action = function(player) player:own():receive_outfits("Revenant", 0) end,
		text = {
			"You did it! For the first time I can feel free from the pull of my past. Now I'm free at last. ...",
			"I might stay a while and teach other souls about the inner peace, but will eventually pass on. Thank you so much, my hero. My eternal gratitude and blessings will be with you!",
		},
	},
	{
		"task",
		text = "I'm aware I have no right to ask and I have little to offer as a payment, but I ask you nonetheless. Will you face my fettered vices and destroy them for me?",
		yes = {
			text = "Thank you for accepting this burden.",
			action = function(player) player:own():set_data("soul_war.access", true) end,
		},
	},
	{
		"burden",
		text = {
			"You will have to reach each of the negative parts of my personality that I split away. They are hidden deep in the depths of Zarganash and will have corrupted and twisted their surroundings into dangerous nightmares. ...",
			"Even worse, you'll likely encounter minions of those who want to claim my soul as their prize for their own depraved reasons. You will have to destroy my shards to set me free.",
		},
	},
	{ "shards", run = tell_shards },
	{
		"taints", also = { "penalties" }, when = is_pure,
		text = "You are not tainted by the darkness of the world. You are pure and free from the burdens that others carry.",
	},
	-- ASSUMED(15.40): that it waits two weeks is known, the sentence is not.
	{
		"taints", also = { "penalties" }, when = still_waits,
		text = "The taints are still too fresh. Come back when two weeks have passed since you gained or lost the last one.",
	},
	{
		"taints", also = { "penalties" }, action = function(player) goshnar:clear(player:own()) end,
		text = "I have cleansed you from the taints that you carried with you. You are now free from the burden that you should not have to bear.",
	},
	{
		"hate",
		text = {
			"I hated the world for its flaws and the reluctance of people to comply with my will. I was convinced I was destined for greatness and to change everything. Ordinary beings were far beneath me and my consideration. ...",
			"All this opposition, all the wars were a nuisance on my way to greatness. I would have sacrificed the whole world to reach my goals.",
		},
	},
	{ "fermuba", text = "My daughter was as ambitious as me, yet she lacked my intellect and my raw talent. She still was great and talented yet I sadly let her feel my disdain. One of the many errors that my way of hubris made me do." },
	{
		"ferumbras",
		text = {
			"Even in the lands of the dead, this one caused a stir. The dead were whispering his name. It made me feel jealous and angry at first, but at some point, after much self-reflection, I could recognize my own faults in the stories about him.",
			"It was almost like looking into a mirror for the first time. However, he lived way later than me, and I never met his soul here, so I can't tell more about him.",
		},
	},
	{ "grandson", text = "I'm not aware of the fate of my linage. Neither I'm able to relate to the mortal world in that way. Each of us is an individual, not bound by ties of blood or herritage." },
	{ "pale worm", text = "His avatar might be destroyed for now and it'd grip on Zarganash considerably weakened. Yet he burrowed to deep into the essence of this realm to be annihilated this easy." },
	{
		"necromant king",
		text = {
			"They called me the necromant king, in an act of reverence, but to me it was always more of a slander. To limit my greatness to this insignificant aspect was an insult to my ego. But I let it slip for the greater good. ...",
			"I felt it was beneath me to correct them and I went along.",
		},
	},
	{ "minions", also = { "followers" }, text = "I despised my followers for their petty agendas and for their limited vision of my own goals and personality." },
})
