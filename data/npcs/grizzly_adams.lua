-- Grizzly Adams and his hunting tasks. What each asks for and gives is in
-- `lib/quests/hunting_tasks.lua`; here is only what he says.
local hunting = include("quests/hunting_tasks")

local POINTS = Storage.Quest.U8_5.KillingInTheNameOf.Points

local npcHandler = npc("Grizzly Adams", {
	job = "sailor",
	outfit = { look = 144, head = 116, body = 78, legs = 94, feet = 78, addons = 3 },
	shop = {
		-- From the rank of a Huntsman on
		{ "antlers", sell = 50, needs = { POINTS, 10 } },
		{ "bloody pincers", sell = 100, needs = { POINTS, 10 } },
		{ "crab pincers", sell = 35, needs = { POINTS, 10 } },
		{ "cyclops toe", sell = 55, needs = { POINTS, 10 } },
		{ "cavebear skull", sell = 550, needs = { POINTS, 10 } },
		{ "cheesy figurine", sell = 150, needs = { POINTS, 10 } },
		{ "colourful feather", sell = 110, needs = { POINTS, 10 } },
		{ "cyclops trophy", id = 7398, sell = 500, needs = { POINTS, 10 } },
		{ "draken trophy", sell = 15000, needs = { POINTS, 10 } },
		{ "draptor scales", sell = 800, needs = { POINTS, 10 } },
		{ "elven hoof", sell = 115, needs = { POINTS, 10 } },
		{ "frosty ear of a troll", sell = 30, needs = { POINTS, 10 } },
		{ "giant crab pincer", sell = 950, needs = { POINTS, 10 } },
		{ "goblin ear", sell = 20, needs = { POINTS, 10 } },
		{ "hollow stampor hoof", sell = 400, needs = { POINTS, 10 } },
		{ "hydra head", sell = 600, needs = { POINTS, 10 } },
		{ "lancer beetle shell", sell = 80, needs = { POINTS, 10 } },
		{ "lizard trophy", sell = 8000, needs = { POINTS, 10 } },
		{ "mantassin tail", sell = 280, needs = { POINTS, 10 } },
		{ "marsh stalker beak", sell = 65, needs = { POINTS, 10 } },
		{ "marsh stalker feather", sell = 50, needs = { POINTS, 10 } },
		{ "maxilla", sell = 250, needs = { POINTS, 10 } },
		{ "minotaur trophy", id = 7401, sell = 500, needs = { POINTS, 10 } },
		{ "mutated bat ear", sell = 420, needs = { POINTS, 10 } },
		{ "panther head", sell = 750, needs = { POINTS, 10 } },
		{ "panther paw", sell = 300, needs = { POINTS, 10 } },
		{ "quara bone", sell = 500, needs = { POINTS, 10 } },
		{ "quara eye", id = 11488, sell = 350, needs = { POINTS, 10 } },
		{ "quara pincers", sell = 410, needs = { POINTS, 10 } },
		{ "quara tentacle", sell = 140, needs = { POINTS, 10 } },
		{ "rabbit's foot", sell = 50, needs = { POINTS, 10 } },
		{ "rorc feather", sell = 70, needs = { POINTS, 10 } },
		{ "sabretooth", sell = 400, needs = { POINTS, 10 } },
		{ "sandcrawler shell", sell = 20, needs = { POINTS, 10 } },
		{ "scarab pincers", sell = 280, needs = { POINTS, 10 } },
		{ "stampor horn", sell = 280, needs = { POINTS, 10 } },
		{ "stampor talons", sell = 150, needs = { POINTS, 10 } },
		{ "terramite legs", sell = 60, needs = { POINTS, 10 } },
		{ "terramite shell", sell = 170, needs = { POINTS, 10 } },
		{ "terrorbird beak", sell = 95, needs = { POINTS, 10 } },
		{ "slingshot", buy = 34000, needs = { POINTS, 10 } },
		-- Big Game Hunter
		{ "bonebeast trophy", sell = 6000, needs = { POINTS, 40 } },
		{ "deer trophy", id = 7397, sell = 3000, needs = { POINTS, 40 } },
		{ "lion trophy", id = 7400, sell = 3000, needs = { POINTS, 40 } },
		{ "orc trophy", sell = 1000, needs = { POINTS, 40 } },
		{ "wolf trophy", id = 7394, sell = 3000, needs = { POINTS, 40 } },
		{ "werecrocodile trophy", sell = 15000, needs = { POINTS, 40 } },
		{ "werepanther trophy", sell = 14000, needs = { POINTS, 40 } },
		{ "weretiger trophy", sell = 15000, needs = { POINTS, 40 } },
		-- Trophy Hunter
		{ "behemoth trophy", id = 7396, sell = 20000, needs = { POINTS, 70 } },
		{ "demon trophy", id = 7393, sell = 40000, needs = { POINTS, 70 } },
		{ "dragon lord trophy", sell = 10000, needs = { POINTS, 70 } },
		{ "dragon trophy", id = 44158, sell = 4000, needs = { POINTS, 70 } },
		{ "disgusting trophy", sell = 3000, needs = { POINTS, 70 } },
		{ "werebadger trophy", id = 22101, sell = 9000, needs = { POINTS, 70 } },
		{ "wereboar trophy", id = 22102, sell = 10000, needs = { POINTS, 70 } },
		{ "werebear trophy", id = 22103, sell = 11000, needs = { POINTS, 70 } },
		{ "werefox trophy", id = 27706, sell = 9000, needs = { POINTS, 70 } },
		{ "werehyaena trophy", sell = 12000, needs = { POINTS, 70 } },
		{ "demon backpack", buy = 1000, needs = { POINTS, 70 } },
	},
	messages = {
		farewell = "Happy hunting, old chap!",
	},
})

------------------------------------------------------------------------- lines

local GOOD_HUNTING = {
	"Happy hunting, friend! When you have finished hunting, return here.",
	"Happy hunting, friend! Come back to me when you are done hunting.",
	"Happy hunting, old chap! Come back to me when you are through with your task.",
	"Happy hunting, old chap! Come back to me when you are done hunting.",
	"Happy hunting, old chap! Speak to me again when you are done hunting.",
	"Happy hunting, pal! Speak to me again when you are done hunting.",
	"Good show, old chap! Speak to me again when you are done hunting.",
	"Good choice! Speak to me again when you are done hunting.",
	"Good choice, pal! Speak to me again when you are done hunting.",
	"Good choice, old chap! Speak to me again when you are done hunting.",
}

local WELL_DONE = {
	"Nice work, old chap. If you're up for another hunting mission, just ask me for a {task}.",
	"Jolly good job you did there, old chap. If you're up for another hunting mission, just ask me for a {task}.",
	"Well done! If you're up for another hunting mission, just ask me for a {task}.",
	"That took some time, huh? Good hunting though. If you're up for another hunting mission, just ask me for a {task}.",
}

-- As someone asks for a task.
local questions = {
	Crocodiles = "They are a nuisance! You'll find them here in the jungle near the river. Hunt 300 crocodiles and you'll get a nice reward. Interested?",
	Badgers = "You'll find them in the surrounding of Svargrond. Hunt 300 badgers and you'll get a reward. Interested?",
	Tarantulas = "There is a veritable plague of tarantulas living in the caves north of the river to the east. Can you squish 300 tarantulas for the Hunting Elite. What do you say?",
	Carniphilas = "Damn walking weed-thingies! You'll find them deeper in the jungle. Weed out 150 carniphilas for our society. Alright?",
	["Stone Golems"] = "They can be found all over Tibia. You'll find them in mountain caves or rocky dungeons. Hunt 200 stone golems of them and come back to me. Understood?",
	Mammoths = "This particular species is found in Svargrond. Impressive beasts, but you wouldn't want one in your backyard. Hunt 300 mammoths of them. Alright?",
	Gnarlhounds = "This particular species is found in Zao Steppe. Hunt 300 gnarlhounds of them. Understood?",
	Terramites = "This particular species can be found beneath Zao Steppe. Hunt 300 terramites of them. Understood?",
	Apes = "You'll find the apes deeper in the jungle. Hunt 300 merlkins, kongras or sibangs to complete this task. Alright?",
	["Thornback Tortoises"] = "You'll find them on the Laguna Islands. Hunt 300 thornback tortoises of them. Interested?",
	Gargoyles = "They can be found all over Tibia. Hunt 200 gargoyles of them. Interested?",
	["Ice Golems"] = "The ice golems on the glacier of Hrodmir are becoming a threat to the civilians in Svargrond. Travel to the Ice Islands and hunt 300 ice golems. Do you accept this task?",
	["Quara Scouts"] = "The {scouts} can be found on Malada, one of the Shattered Isles. Your task is to kill 400 quara scouts. I accept quara constrictor scouts, quara hydromancer scouts, quara mantassin scouts, quara pincher scouts and quara predator scouts, are you in?",
	["Mutated Rats"] = "Recently, I heard of a disturbing development in Yalahar - a plague of monstrous Mutated rats! If they were to spread to the rest of Tibia.. <shudders> My task for you is to contain their numbers in Yalahar. Hunt 400 mutated rats of them. What do you say?",
	["Ancient Scarabs"] = "They can be found in tombs beneath the desert around Ankrahmun. Hunt 250 ancient scarabs of them. Interested?",
	Wyverns = "They can be found all over Tibia. Hunt 300 wyverns. Interested?",
	["Lancer Beetles"] = "Lancer beetle populations can be found on the landmass of Zao. Hunt down 300 of this crawlers for this task. Alright?",
	["Wailing Widows"] = "Wailing widow populations can be found on the landmass of Zao. Hunt down 400 of them. Alright?",
	["Killer Caimans"] = "Killer caiman populations can be found on the landmass of Zao. Hunt down 250 of them for this task. Interested?",
	Bonebeasts = "In this task you must defeat 300 bonebeasts. Are you sure that you want to start this task?",
	["Crystal Spiders"] = "In this task you must defeat 300 crystal spiders. Are you sure that you want to start this task?",
	["Mutated Tigers"] = "In this task you must defeat 250 mutated tigers. Are you sure that you want to start this task?",
	["Underwater Quara"] = "As you wish. Seek out a quara settlement and hunt 600 underwater quara, it doesn't matter which type you hunt. Alright?",
	["Giant Spiders"] = "Never liked spiders. Simply too many legs. And I always find them in my bath! Those nasty creepy-crawlies are a threat to the hygiene of every living being in Tibia. Hunt 500 of them. Okay?",
	Werewolves = "Those nasty creatures can be found on the island of Vengoth. Hunt 300 of them. Are you in?",
	Nightmares = "Nightmares and nightmare scions can be found all over Tibia. For this task kill 400 of them. Interested?",
	Hellspawns = "Recently, I heard of a disturbing development - hellspawns. If they spread to the rest of Tibia... <shudders> My task for you is to contain their numbers. Hunt 600 of them. What do you say?",
	["High Class Lizards"] = "I want you to decrease the number of high class lizards on the Zaoan landmass. Hunt 800 of them. I accept lizard chosens, lizard dragon priests, lizard high guards, lizard legionnaires and lizard zaoguns. Are you interested?",
	Stampors = "Stampors can be found in a dungeon on the Zaoan landmass. Hunt 600 of them. Are you interested?",
	["Brimstone Bugs"] = "You can find them on the Zaoan landmass. Kill 500 brimstone bugs to complete this task. Are you in?",
	["Mutated Bats"] = "Recently, I heard of a disturbing development in Yalahar - a plague of monstrous mutated bats! If they were to spread to the rest of Tibia... <shudders> My task for you is to contain their numbers in Yalahar. Hunt 400 of them. What do you say?",
	Hydras = "The hydras are located in the eastern jungle of Tiquanda and there are several mountain caves that are inhabited by them. Your task is to hunt a mere 650 hydras. Are you willing to do that?",
	["Serpent Spawns"] = "Very dangerous, nasty and slimy creatures. They live deep in the old ruins of Banuta. I think a mere 800 serpent spawns should do the trick. What do you say?",
	Medusae = "They live deep in the old ruins of Banuta and they are nasty! I think a mere 500 medusae should do the trick. What do you say?",
	Behemoths = "Behemoths must be kept away from the settlements at all costs. You'll find them east of here in the taboo-area or under Cyclopolis in Edron. Go there and hunt a few of them - shall we say... 700? Are you up for that?",
	["Sea Serpents"] = {
		"The sea serpent threat increases! Captain Haba knows where to find them. ...",
		"Go to Svargrond and talk to him. 900 sea serpents, including the young ones, should be enough to reduce the threat. Got it?",
	},
	Hellhounds = "These harbingers of darkness can be found in many deep dungeons all over Tibia. Kill 250 of them. Are you in?",
	["Ghastly Dragons"] = "Ghastly dragons are devastating creatures which can be found in many dangerous places all over Tibia. Kill 500 of them. Are you in?",
	["Undead Dragons"] = "You are a thrill seeker? Undead dragons belong to one of the most powerful races that can be found in Tibia. Kill 400 of them. Are you in?",
	Drakens = "Go to the Zaoan landmass and reduce their number! Kill 900 drakens, I'll accept: draken abomination, draken elite, draken spellweaver and draken warmaster. Are you in?",
	Destroyers = "You can find those dark creatures on several places all over Tibia. For this task I want you to kill 650 destroyers. Are you in?",
	Demons = "The spawn of pure evil must be erased from Tibia. You'll find demons lurking in the northern ruins of Edron as well as in some other deeper dungeons of Tibia. Slay 6666 demons for the greater good! Do you think you can handle this task?",
}

-- As a finished task leads to a boss.
local sent_to = {
	Snapper = {
		"Spiffing work, old chap. Now I have a special task for you. Recently several citizens of Port Hope vanished. It is rumoured that they were killed by a crocodile. The people call it 'Snapper'. Hunt down and kill that evil man-eating beast. ...",
		"Ask me about new {tasks} if you're up for a further hunting mission. Be aware that you can only have one 'Snapper' task active at the same time!",
	},
	Hide = "Nicely done! Now I shall assign you a special task. Rumour has it that there is an ancient and evil tarantula who preys on humans. She is called 'Hide'. Track her down and kill her! Good luck, old chap.",
	Deathbine = {
		"Well done, old chap. Now i shall assign you a special task. Rumour has it that there is an old carniphila somewhere in the jungle. Find Deathbine's hideout and kill it! Good luck, old chap ...",
		"Ask me about new {tasks} if you're up for further hunting mission. Be aware that you can only have one 'Deathbine' task active at the same time!",
	},
	Bloodtusk = "Jolly good job you did there, but now I have a special task for you. The citizens of Svargrond live in fear because of a frightfully bad-tempered mammoth they call 'Blood Tusk'. Go there and put an end to him. Happy hunting!",
	Shardhead = {
		"As I see it, you need more of a challenge! I have heard that there is an ice golem the hunters in Svargrond call 'Shardhead'. It is an extremely dangerous example of its kind! ...",
		"I believe you are equal to the task, |PLAYERNAME|! If you're up for another hunting mission, just ask me for a {task}. Be aware that you can only have one 'Shardhead' task active at the same time!",
	},
	Esmeralda = {
		"Very good work, old chap. Lucky you are here - I have just been told of a task which is perfect for you. ...",
		"The Yalaharians are having a spot of bother with a huge mutated rat. They call it 'Esmeralda' and you should find her somewhere in the sewers. Good hunting!",
	},
	Fleshcrawler = {
		"Very good work, old chap. Lucky you are here - I have just been told of a task which is perfect for you. ...",
		"The people of Ankrahmun are having a spot of bother with a huge ancient scarab. They call it 'Fleshcrawler' and you should find and kill it. Good hunting! ...",
		"If you're up for another hunting mission, just ask me for a {task}. Be aware that you can only have one 'Fleshcrawler' task active at the same time!",
	},
	Ribstride = {
		"Very good work, old chap. Have you heard about 'Ribstride'? It must have a hideout. Try to find it and slay the beast. ...",
		"If you're up for another hunting mission, just ask me for a {task}. Be aware that you can only have one 'Ribstride' task active at the same time!",
	},
	Bloodweb = {
		"Very good work, old chap. Have you heard about 'Bloodweb'? It must have a hideout. Try to find it and slay the beast. ...",
		"If you're up for another hunting mission, just ask me for a {task}. Be aware that you can only have one 'Bloodweb' task active at the same time!",
	},
	Thul = {
		"Superb work. However, there is something else I want you to do. It is said that there is a quara general named 'Thul' who is responsible for the attacks on Liberty Bay. Find and kill the general and bring peace back to Liberty Bay! ...",
		"If you're up for another hunting mission, just ask me for a {task}. Be aware that you can only have one 'Thul' task active at the same time!",
	},
	["Old Widow"] = "Well THAT was a hunt. Good job. Have you heard about the 'Old Widow'? It must have a hideout. Try to find it and slay the beast. You can ask about new {tasks} by the way. Be aware that you can only have one 'Old Widow' task active at the same time!",
	Hemming = {
		"What an impressive hunt. Nicely done. By the way there is still something I want you to do for me. 'Hemming' a furious werewolf is up to mischief. Find its hideout and bring it down! ...",
		"If you're up for another hunting mission, just ask me for a {task}. Be aware that you can only have one 'Hemming' task active at the same time!",
	},
	Tormentor = {
		"Thumbs up, nice performance. Have you heard about 'Tormentor'? Find it and slay the beast. ...",
		"If you're up for another hunting mission, just ask me for a {task}. Be aware that you can only have one 'Tormentor' task active at the same time!",
	},
	Flameborn = "Well THAT was a hunt. Good job. Have you heard about 'Flameborn'? It must have a hideout. Try to find it and slay the beast. You can ask about new {tasks} by the way. Be aware that you can only have one 'Flameborn' task active at the same time!",
	Fazzrah = {
		"What an impressive hunt. Nicely done. Have you heard about 'Fazzrah'? Try to find it and slay the beast. ...",
		"You can ask about new {tasks} by the way. Be aware that you can only have one 'Fazzrah' task active at the same time!",
	},
	Tromphonyte = {
		"Nicely done. However, there is something else I want you to do. I have heard that there is a stampor the hunters in the Muggy Plains call 'Tromphonyte'. It is an extremely dangerous example of its kind! ...",
		"I believe you are equal to the task, |PLAYERNAME|! Find and kill it and bring peace back! ...",
		"If you're up for another hunting mission, just ask me for a {task}. Be aware that you can only have one 'Tromphonyte' task active at the same time!",
	},
	["Sulphur Scuttler"] = "If you're up for another hunting mission, just ask me for a {task}. Be aware that you can only have one 'Sulphur Scuttler' task active at the same time!",
	["Bruise Payne"] = "If you're up for another hunting mission, just ask me for a {task}. Be aware that you can only have one 'Bruise Payne' task active at the same time!",
	Many = "If you're up for another hunting mission, just ask me for a {task}. Be aware that you can only have one 'Many' task active at the same time!",
	["Noxious Spawn"] = {
		"My - you can be proud of yourself! However, you're not finished yet. There are rumours about a being called 'The Noxious Spawn' which was seen deep down in the ruins of Banuta. Try to find its hideout. ...",
		"You can ask about new {tasks} by the way. Be aware that you can only have one 'Noxious Spawn' task active at the same time!",
	},
	Gorgo = "If you're up for another hunting mission, just ask me for a {task}. Be aware that you can only have one 'Gorgo' task active at the same time!",
	Stonecracker = {
		"Such marvellous hunting skills! Perhaps you can help me with this one. Have you heard about 'Stonecracker'? ...",
		"It's the oldest and most dangerous of all behemoths and was last seen under the Cyclopolis in Edron. What do you think? Are you hunter enough? I think you are!",
	},
	Leviathan = {
		"Good job, old chap! Are you up for a challenge? Have you heard of the legendary sea serpent called the 'Leviathan'? It must be somewhere near the spot you found. ...",
		"This is a true test of your hunting skills - find it and kill it. Good hunting! ...",
		"You can ask about new {tasks} by the way. Be aware that you can only have one 'Leviathan' task active at the same time!",
	},
	Kerberos = {
		"Outstanding! You do have impressive hunting skills. Have you already heard about Kerberos the oldest and most dangerous of all hellhounds? He must have a hideout somewhere. Try to find him and slay the beast. ...",
		"You can ask about new tasks by the way. Be aware that you can only have one Kerberos task active at the same time!",
	},
	Ethershreck = "If you're up for another hunting mission, just ask me for a {task}. Be aware that you can only have one 'Ethershreck' task active at the same time!",
	["Paiz the Pauperizer"] = "If you're up for another hunting mission, just ask me for a {task}. Be aware that you can only have one 'Paiz the Pauperizer' task active at the same time!",
	Bretzecutioner = "If you're up for another hunting mission, just ask me for a {task}. Be aware that you can only have one 'Bretzecutioner' task active at the same time!",
	Zanakeph = "If you're up for another hunting mission, just ask me for a {task}. Be aware that you can only have one 'Zanakeph' task active at the same time!",
}

-- As someone chooses a boss.
local GO = "Okay. Go forth and kill him."
local chosen = {
	Deathbine = "Find Deathbine, the old carniphila, somewhere in the jungle. Find its hideout and kill it!",
	Many = "Keep your head and focus when you confront her!",
	Gorgo = "Okay. Happy hunting!",
	Stonecracker = "Smash it to smithereens!",
}

local promotions = {
	{
		"You gained 10 points! Let me promote you to the first rank: 'Huntsman'. Congratulations! ...",
		"If you find any trophies - either monster heads or other parts of monsters that you don't need - feel free to ask me for a trade.",
	},
	{
		"You gained 20 points. It's time for a promotion. You advance to the rank of a 'Ranger'. Congratulations! ...",
		"Oh, I made a deal with Lorek. He ships Rangers from our society - and higher ranks of course - to Banuta, Chor or near the mountain pass to Darama. Just ask him for a passage.",
	},
	{
		"Good show! You gained 40 points for the 'Paw and Fur - Hunting Elite'. You have earned the right to join the ranks of those known as 'Big game hunter'. Congratulations! ...",
		"From now on I'll buy more trophies from you!",
	},
	{
		"Spiffing! You gained 70 hunting points! From now on you can call yourself a 'Trophy hunter'. As a reward I have this special backpack for you and in addition, you can sell some more rare trophies to me. ...",
		"Ask me for {special} tasks from time to time.",
	},
	"Congratulations, |PLAYERNAME|! You have gained the highest rank: 'Elite hunter'. If you haven't done yet, ask me for the {special} task.",
}

----------------------------------------------------------------------- helpers

local function one_of(lines)
	return lines[math.random(#lines)]
end

local function add(lines, text)
	for _, line in ipairs(type(text) == "table" and text or { text }) do
		lines[#lines + 1] = line
	end
end

-- "{a}, {b} and {c}.", in lines of a few names each.
local MOST_NAMES = 8
local function listed(begins, names, last)
	local lines, line = {}, begins
	for index, name in ipairs(names) do
		local after = index == #names and "." or index == #names - 1 and " " .. last .. " " or ", "
		line = line .. name .. after
		if index % MOST_NAMES == 0 and index < #names then
			lines[#lines + 1] = line .. "..."
			line = ""
		end
	end
	lines[#lines + 1] = line
	return lines
end

local function marked(tasks)
	local names = {}
	for index, task in ipairs(tasks) do
		names[index] = "{" .. task.name:lower() .. "}"
	end
	return names
end

-- An answer that ends the subject: what run(player) tells, or none.
local function does(run)
	return function(npc, player, _, _, given)
		local handler = given.npcHandler
		if not handler:checkInteraction(npc, player) then
			return false
		end
		local text = run(player:own())
		if not text then
			return false
		end
		handler:resetNpc(npc, player)
		handler:say(text, npc, player)
		return true
	end
end

local function own(rule)
	return function(player)
		return rule(player:own()) and true or false
	end
end

----------------------------------------------------------- what waits for them

-- Both the bosses that fell and those that did not are told at once.
local function reported(player)
	local killed = hunting.report_bosses(player)
	if #killed > 0 then
		local names = {}
		for index, boss in ipairs(killed) do
			names[index] = boss.name
		end
		return ("You've killed %s! Let's continue with your normal {tasks}."):format(table.concat(names, ", "))
	end
end

local HOLY_ICON = {
	"Such brave deed deserves a special reward! Take this holy icon. It neutralises great evil and gives you access to areas which are protected by those forces. But remember ...",
	"This is a one-time opportunity! You won't get the holy icon twice.",
}
local NO_POINTS = {
	"Ah, okay. This time you'll just get an experience reward, no points for our society as you already gained enough points for your level range. Ask me for a {boss} and the choice is yours. ...",
	"Level up and new tasks and thus points will be available.",
}

-- Hands in everything that is done.
local function handed_in(player)
	local lines, rate = {}, configManager.getNumber(configKeys.RATE_KILLING_IN_THE_NAME_OF_POINTS)
	local finished = false
	for _, task in ipairs(hunting.started(player)) do
		if hunting.is_done(player, task) then
			finished = true
			local worth, extra, boss = hunting.finish(player, task, rate)
			if task.item then
				add(lines, HOLY_ICON)
			elseif boss then
				add(lines, sent_to[boss.name])
			elseif worth == 0 and #lines == 0 then
				add(lines, NO_POINTS)
			elseif extra > 0 and #lines == 0 then
				add(lines, ("You're lucky today. This time you'll get an experience reward and %d extra points for our society."):format(extra))
			end
		end
	end
	if finished then
		return #lines > 0 and lines or one_of(WELL_DONE)
	end
end

local TOO_MANY = "You've three unfinished tasks running old chap. If you want to accept a new one, you have to delete one of your old ones. Do you want to delete a task?"

local function is_full(player)
	return #hunting.started(player) >= hunting.AT_ONCE
end

-- The tasks of someone's level.
local function choice(player)
	local number, tier = hunting.tier_of(player)
	if number == 0 then
		return "Come back to me when you are a little stronger, my friend."
	end
	local may = {}
	for _, task in ipairs(hunting.tasks) do
		if hunting.may_start(player, task) then
			may[#may + 1] = task
		end
	end
	if #may == 0 then
		return "You have done all I could ask of someone of your level, old chap. Come back when you have levelled up."
	elseif not hunting.has_enough(player) then
		return listed("Alright, what would you like to hunt? ", marked(may), "or")
	end
	local lines = {}
	if tier.to == math.huge then
		add(lines, "Alright, what would you like to hunt? Be aware you won't gain any paw and fur points as you already achieved the highest rank, but you'll get an experience reward and can face bosses. ...")
	else
		add(lines, ("You may not advance in your rank anymore until you've levelled up. But you can accept tasks without getting Paw & Fur points, just for an experience reward and the possibility to fight a boss from the range lower than level %d. ..."):format(tier.to + 1))
	end
	add(lines, listed("You can try ", marked(may), "and"))
	return lines
end

------------------------------------------------------------------ giving one up

-- After the list, the name of one of them.
local cancelling = {}
for index, task in ipairs(hunting.tasks) do
	cancelling[index] = {
		task.name:lower():gsub("s$", ""), also = task.also and { task.also } or nil,
		when = own(function(player)
			return hunting.is_on(player, task)
		end),
		text = function(player)
			return ("You currently killed %d/%d %s. Canceling this task will restart the count. Are you sure you want to cancel this task?"):format(hunting.kills(player:own(), task), task.kills, task.name)
		end,
		yes = {
			run = does(function(player)
				hunting.give_up(player, task)
				return ("You have canceled the task %s."):format(task.name)
			end),
		},
		no = "Speak to me again when you are done hunting",
	}
end

local function which_one(player)
	local started = hunting.started(player:own())
	if #started == 0 then
		return "You haven't started any task yet."
	end
	return ("Canceling a task will make the counter restart. Which of these tasks you want cancel? %s?"):format(table.concat(marked(started), " or "))
end

----------------------------------------------------------------------- answers

npcHandler:setCallback(CALLBACK_GREET, function(_, player)
	player = player:own()
	local text = "Welcome to the 'Paw and Fur - Hunting Elite' |PLAYERNAME|. Feel free to do {tasks} for us."
	if not hunting.is_member(player) then
		text = "Hi there, do you want to to {join} the 'Paw and Fur - Hunting Elite'?"
	elseif hunting.next_rank(player) then
		text = ("Good to see you again |PLAYERNAME|. You gained %d points for our society. Ask me for {promotion} to advance your rank!"):format(hunting.points(player))
	end
	npcHandler:setMessage(MESSAGE_GREET, text)
	return true
end)

local function is_stranger(player)
	return not hunting.is_member(player)
end

npcHandler:answers({
	{
		"join", also = { "yes" }, when = own(is_stranger), reset = true,
		text = "Great! A warm welcome to our newest member: |PLAYERNAME|! Ask me for a {task} if you want to go on a hunt.",
		action = function(player)
			hunting.join(player:own())
		end,
	},
	{ "task", also = { "mission", "boss", "special", "promotion", "report" }, when = own(is_stranger), reset = true, text = "You'll have to {join}, to get any {tasks}." },
	{
		"report",
		run = does(function(player)
			return reported(player) or "You have nothing to report."
		end),
	},
})

-- Two monsters of legend, only for trophy hunters.
-- ASSUMED(15.40): how often they may go back, once if it did not fall, as told
-- by players.
local TROPHY_HUNTER, MISSED = 4, "quests.hunting_tasks.missed."
local specials = {
	{
		"MissionTiquandasRevenge", "TiquandasRevengeCount", level = 90,
		sends = {
			"Have you heard about {Tiquanda's Revenge}? It is said that the jungle itself is alive and takes revenge for all the bad things people have done to it. ...",
			"I myself believe that there is some truth in this clap-trap. Something 'real' which must have a hideout somewhere. Go find it and take revenge yourself! Ask me about the {special} task when you're done.",
		},
		waits = "You have already started the task. Go find Tiquandas Revenge and take revenge yourself!",
		thanks = "Great achievement, old chap! You are an outstanding hunter, no doubt about it!",
	},
	{
		"MissionDemodras", "DemodrasCount", level = 100,
		sends = "This task is a very dangerous one. I want you to look for {Demodras'} hideout. It might be somewhere under the {Plains of Havoc}. Good luck, old chap, come back in one piece and ask me about the special task when you're done.",
		waits = "You have already started the special task. Find Demodras and kill it.",
		thanks = "Jolly good show! You can cross swords with any creature in this world! I bow to you.",
	},
}

local function special_task(player)
	if hunting.rank(player) < TROPHY_HUNTER then
		return "Only trophy hunters may ask for the special tasks of our society."
	end
	for _, special in ipairs(specials) do
		local quest, killed = special[1], "BossKillCount." .. special[2]
		local at = hunting.get(player, quest)
		if at == 0 then
			if player:level() < special.level then
				return "I have nothing special for you yet. Come back when you are more experienced, old chap."
			end
			hunting.set(player, killed, 0)
			hunting.set(player, quest, 1)
			return special.sends
		elseif at == 1 then
			return special.waits
		elseif at == 2 and hunting.get(player, killed) > 0 then
			hunting.set(player, quest, 3)
			return special.thanks
		elseif at == 2 and not player:data(MISSED .. quest) then
			player:set_data(MISSED .. quest, true)
			hunting.set(player, quest, 1)
			return special.waits
		elseif at == 2 then
			hunting.set(player, quest, 3)
			return "It got away from you twice, old chap. There won't be another chance to find it."
		end
	end
	return "You have already finished all special tasks."
end

local bosses = {}
for index, boss in ipairs(hunting.bosses) do
	bosses[index] = {
		boss.name:lower(),
		run = does(function(player)
			local may, reason = hunting.may_choose(player, boss)
			if may then
				local free = hunting.choose(player, boss)
				return free and "You're a lucky one. You can go and kill him without spending your 'boss points'. Have fun!" or chosen[boss.name] or GO
			elseif reason == "active" then
				return ("You have '%s' task active."):format(boss.name)
			elseif reason == "done" then
				return ("You have already hunted down '%s'. Choose one that is worthy of your level."):format(boss.name)
			end
		end),
	}
end

npcHandler:answers({
	{ "special", run = does(special_task) },
	{
		"promotion",
		run = does(function(player)
			local row = hunting.next_rank(player)
			if not row then
				return "You have not enough points for promotion."
			end
			local number = hunting.rank(player) + 1
			hunting.promote(player, row)
			return promotions[number]
		end),
	},
	{ "boss", run = does(reported) },
	{
		"boss", answers = bosses,
		when = own(function(player)
			return hunting.get(player, "BossPoints") > 0
		end),
		text = function(player)
			local names, tier = {}, hunting.tier_of(player:own())
			for _, boss in ipairs(hunting.bosses) do
				if boss.tier <= tier then
					names[#names + 1] = (boss.the and "the {%s}" or "{%s}"):format(boss.name)
				end
			end
			return listed("You can choose between ", names, "and")
		end,
	},
	{
		"boss", reset = true,
		text = function(player)
			return ("You have %d boss points."):format(hunting.get(player:own(), "BossPoints"))
		end,
	},
	{
		"status",
		run = does(function(player)
			local lines = {}
			for index, task in ipairs(hunting.started(player)) do
				lines[index] = ("Task name: %s. Current kills: %d."):format(task.name, hunting.kills(player, task))
			end
			return #lines > 0 and "The status of your current tasks is:\n" .. table.concat(lines, "\n") or "You haven't started any task yet."
		end),
	},
	{
		"started",
		run = does(function(player)
			local started = marked(hunting.started(player))
			if #started == 0 then
				return "You haven't started any task yet."
			end
			return ("The current task%s %s."):format(#started > 1 and "s that you started are" or " that you started is", table.concat(started, " and "))
		end),
	},
	{ "cancel", text = which_one, answers = cancelling },
	{
		"points", also = { "rank" },
		run = does(function(player)
			local rank = hunting.ranks[hunting.rank(player)]
			local called = rank and ("are %s %s"):format(rank[1]:match("^[AE]") and "an" or "a", rank[1]) or "haven't been ranked yet"
			return ("At this time, you have %d Paw & Fur points. You %s."):format(hunting.points(player), called)
		end),
	},
	{
		"task", also = { "mission" },
		run = does(function(player)
			local text = reported(player)
			if text then
				return text
			elseif hunting.next_rank(player) then
				return "You are ready to advance one rank in our society |PLAYERNAME|. Ask me for a {promotion} first."
			end
			return handed_in(player) or not is_full(player) and choice(player) or nil
		end),
	},
	{ "task", also = { "mission" }, text = TOO_MANY, yes = { text = which_one, answers = cancelling }, no = "Speak to me again when you are done hunting" },
})

-- The name of a task: it begins, goes on or may not be done again.
for _, task in ipairs(hunting.tasks) do
	local name, also = task.name:lower():gsub("s$", ""), task.also and { task.also } or nil
	local function fits(player)
		return hunting.is_member(player) and hunting.may_start(player, task)
	end
	npcHandler:answers({
		{
			name, also = also, text = TOO_MANY,
			when = own(function(player)
				return fits(player) and is_full(player)
			end),
			yes = { text = which_one, answers = cancelling },
			no = "Speak to me again when you are done hunting",
		},
		{
			name, also = also, when = own(fits),
			text = function(player)
				if task.points > 0 and hunting.has_enough(player:own()) then
					return ("You already achieved the maximum rank for your level range. If you accept this task, you won't gain points for our society. Hunt %d %s and you'll be rewarded with experience and the possibility to choose a {boss}. Are you in, old chap?"):format(task.kills, task.name)
				end
				return questions[task.name] or ("In this task you must defeat %d %s. Are you sure that you want to start this task?"):format(task.kills, task.name)
			end,
			yes = {
				run = does(function(player)
					-- It may have changed since the question.
					if fits(player) and not is_full(player) then
						hunting.start(player, task)
						return one_of(GOOD_HUNTING)
					end
				end),
			},
			no = "Then not.",
		},
		{
			name, also = also,
			run = does(function(player)
				if hunting.is_on(player, task) then
					return ("You currently killed %d/%d %s."):format(hunting.kills(player, task), task.kills, task.name)
				elseif hunting.tier_of(player) == task.tier and hunting.is_used_up(player, task) then
					return ("You have already completed this task %d times."):format(hunting.get(player, task.times))
				end
			end),
		},
	})
end
