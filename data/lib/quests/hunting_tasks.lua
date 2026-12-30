-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Killing in the Name of...: the hunting tasks of Grizzly Adams and of six
-- others. This is the place to change how many to kill and what it is worth.
--
-- What happens as something dies is in `scripts/quests/hunting_tasks.lua`, the
-- lairs are in `scripts/fights/hunting_tasks.lua` and what is said about it, in
-- the file of each NPC.
local hunting = {}

local QUEST = "U8_5.KillingInTheNameOf."
hunting.QUEST = QUEST

hunting.AT_ONCE = 3 -- tasks of Grizzly Adams that someone may have at a time
hunting.TIMES = 3 -- how often each of the first three tiers may be done

------------------------------------------------------------------------ helpers

function hunting.get(player, name)
	return player:quest(QUEST .. name)
end

function hunting.set(player, name, value)
	player:set_quest(QUEST .. name, value)
end

function hunting.has_begun(player, name)
	return player:has_begun(QUEST .. name)
end

local PLATINUM, GOLD = 3035, 3031

-- Experience, gold and an item, whichever a task has.
function hunting.reward(player, given)
	player:gain_experience(given.experience or 0)
	local gold = given.gold or 0
	if gold >= 100 then
		player:hand(PLATINUM, math.floor(gold / 100))
	end
	if gold % 100 > 0 then
		player:hand(GOLD, gold % 100)
	end
	if given.item then
		player:hand(given.item)
	end
end

------------------------------------------------------------- the hunting elite

-- The levels of each tier, and the points at which it gives no more of them.
hunting.tiers = {
	{ from = 6, to = 49, enough = 40 },
	{ from = 50, to = 79, enough = 70 },
	{ from = 80, to = 129, enough = 100 },
	{ from = 130, to = math.huge, enough = 100 },
}

-- What Grizzly Adams asks for: { name, how many, monsters, tier = 1, ... }.
--
-- also    another word for it
-- each    where each of several monsters is counted, for the quest log
-- count   where all of them are counted
-- boss    whose lair it leads to
-- once    done a single time; the others, as often as `TIMES` says, and those
--         of the last tier always
hunting.tasks = {
	{ "Crocodiles", 300, { "crocodile" }, tier = 1, count = "CrocodileCount", experience = 800, points = 1, boss = "Snapper" },
	{ "Badgers", 300, { "badger" }, tier = 1, count = "BadgerCount", experience = 500, points = 1 },
	{ "Tarantulas", 300, { "tarantula" }, tier = 1, count = "TarantulaCount", experience = 1500, points = 2, boss = "Hide" },
	{ "Carniphilas", 150, { "carniphila" }, tier = 1, count = "CarniphilasCount", experience = 2500, points = 3, boss = "Deathbine" },
	{ "Stone Golems", 200, { "stone golem" }, tier = 1, count = "StoneGolemCount", experience = 2000, points = 3 },
	{ "Mammoths", 300, { "mammoth" }, tier = 1, count = "MammothCount", experience = 5000, points = 3, boss = "Bloodtusk" },
	{ "Gnarlhounds", 300, { "gnarlhound" }, tier = 1, count = "GnarlhoundCount", experience = 1000, points = 2 },
	{ "Terramites", 300, { "terramite" }, tier = 1, count = "TerramiteCount", experience = 2500, points = 2 },
	{
		"Apes", 300, { "kongra", "merlkin", "sibang" }, tier = 1, count = "ApesCount",
		each = { "KongraCount", "MerlkinCount", "SibangCount" }, experience = 1000, points = 2,
	},
	{ "Thornback Tortoises", 300, { "thornback tortoise" }, tier = 1, count = "ThornbackTortoiseCount", experience = 1500, points = 2 },
	{ "Gargoyles", 200, { "gargoyle" }, tier = 1, count = "GargoyleCount", experience = 1500, points = 2 },

	{ "Ice Golems", 300, { "ice golem" }, tier = 2, count = "IceGolemCount", experience = 12000, points = 2, boss = "Shardhead" },
	{
		"Quara Scouts", 400, {
			"quara constrictor scout", "quara hydromancer scout", "quara mantassin scout", "quara pincher scout",
			"quara predator scout",
		}, tier = 2, count = "QuaraScoutsCount",
		each = {
			"QuaraConstrictorScoutCount", "QuaraHydromancerScoutCount", "QuaraMantassinScoutCount", "QuaraPincherScoutCount",
			"QuaraPredatorScoutCount",
		}, experience = 10000, points = 2,
	},
	{ "Mutated Rats", 400, { "mutated rat" }, tier = 2, count = "MutatedRatCount", experience = 10000, points = 2, boss = "Esmeralda" },
	{ "Ancient Scarabs", 250, { "ancient scarab" }, tier = 2, count = "AncientScarabCount", experience = 15000, points = 2, boss = "Fleshcrawler" },
	{ "Wyverns", 300, { "wyvern" }, tier = 2, count = "WyvernCount", experience = 12000, points = 2 },
	{ "Lancer Beetles", 300, { "lancer beetle" }, tier = 2, count = "LancerBeetleCount", experience = 8000, points = 2 },
	{ "Wailing Widows", 400, { "wailing widow" }, tier = 2, count = "WailingWidowCount", experience = 12000, points = 3 },
	{ "Killer Caimans", 250, { "killer caiman" }, tier = 2, count = "KillerCaimanCount", experience = 10000, points = 2 },
	{ "Bonebeasts", 300, { "bonebeast" }, tier = 2, count = "BonebeastCount", experience = 12000, points = 2, boss = "Ribstride" },
	{ "Crystal Spiders", 300, { "crystal spider" }, tier = 2, count = "CrystalSpiderCount", experience = 15000, points = 3, boss = "Bloodweb" },
	{ "Mutated Tigers", 250, { "mutated tiger" }, tier = 2, count = "MutatedTigerCount", experience = 12000, points = 3 },

	{
		"Underwater Quara", 600, {
			"quara constrictor", "quara hydromancer", "quara mantassin", "quara pincher", "quara predator",
		}, tier = 3, count = "UnderwaterQuarasCount",
		each = {
			"QuaraConstrictorCount", "QuaraHydromancerCount", "QuaraMantassinCount", "QuaraPincherCount", "QuaraPredatorCount",
		}, experience = 15000, points = 3, boss = "Thul",
	},
	{ "Giant Spiders", 500, { "giant spider" }, tier = 3, count = "GiantSpiderCount", experience = 20000, points = 3, boss = "Old Widow" },
	{ "Werewolves", 300, { "werewolf" }, also = "werewolf", tier = 3, count = "WerewolveCount", experience = 30000, points = 4, boss = "Hemming" },
	{
		"Nightmares", 400, { "nightmare", "nightmare scion" }, tier = 3, count = "NightmareCount",
		each = { "NightmareCount", "NightmareScionCount" }, experience = 25000, points = 3, boss = "Tormentor",
	},
	{ "Hellspawns", 600, { "hellspawn" }, tier = 3, count = "HellspawnCount", experience = 25000, points = 4, boss = "Flameborn" },
	{
		"High Class Lizards", 800, {
			"lizard chosen", "lizard dragon priest", "lizard high guard", "lizard legionnaire", "lizard zaogun",
		}, tier = 3, count = "HighClassLizardCount",
		each = {
			"LizardChosenCount", "LizardDragonPriestCount", "LizardHighGuardCount", "LizardLegionnaireCount", "LizardZaogunCount",
		}, experience = 30000, points = 3, boss = "Fazzrah",
	},
	{ "Stampors", 600, { "stampor" }, tier = 3, count = "StamporCount", experience = 20000, points = 3, boss = "Tromphonyte" },
	{ "Brimstone Bugs", 500, { "brimstone bug" }, tier = 3, count = "BrimstoneBugCount", experience = 15000, points = 3, boss = "Sulphur Scuttler" },
	{ "Mutated Bats", 400, { "mutated bat" }, tier = 3, count = "MutatedBatCount", experience = 20000, points = 2, boss = "Bruise Payne" },

	{ "Hydras", 650, { "hydra" }, tier = 4, count = "HydraCount", experience = 30000, points = 3, boss = "Many" },
	{ "Serpent Spawns", 800, { "serpent spawn" }, tier = 4, count = "SerpentSpawnCount", experience = 30000, points = 4, boss = "Noxious Spawn" },
	{ "Medusae", 500, { "medusa" }, also = "medusa", tier = 4, count = "MedusaCount", experience = 40000, points = 5, boss = "Gorgo" },
	{ "Behemoths", 700, { "behemoth" }, tier = 4, count = "BehemothCount", experience = 30000, points = 4, boss = "Stonecracker" },
	{
		"Sea Serpents", 900, { "sea serpent", "young sea serpent" }, tier = 4, count = "SeaSerpentsCount",
		each = { "SeaSerpentCount", "YoungSeaSerpentCount" }, experience = 30000, points = 4, boss = "Leviathan",
	},
	{ "Hellhounds", 250, { "hellhound" }, tier = 4, count = "HellhoundCount", experience = 40000, points = 5, boss = "Kerberos" },
	{ "Ghastly Dragons", 500, { "ghastly dragon" }, tier = 4, count = "GhastlyDragonCount", experience = 30000, points = 5, boss = "Ethershreck" },
	{
		"Drakens", 900, { "draken abomination", "draken elite", "draken spellweaver", "draken warmaster" }, tier = 4,
		count = "DrakenCount", each = { "DrakenAbominationCount", "DrakenEliteCount", "DrakenSpellweaverCount", "DrakenWarmasterCount" },
		experience = 30000, points = 3, boss = "Paiz the Pauperizer",
	},
	{ "Destroyers", 650, { "destroyer" }, tier = 4, count = "DestroyerCount", experience = 30000, points = 4, boss = "Bretzecutioner" },
	{ "Undead Dragons", 400, { "undead dragon" }, tier = 4, count = "UndeadDragonCount", experience = 50000, points = 6, boss = "Zanakeph" },
	-- Only for elite hunters. The holy icon opens the way to the Demon Oak.
	{
		"Demons", 6666, { "demon", "infernal demon" }, tier = 4, count = "DemonCount", experience = 100000, points = 0,
		item = 9388, rank = 5, once = true,
	},
}

-- Whose lairs they lead to: { how Grizzly calls it, achievement, tier }. Its
-- quest goes from 1, may go there, to 2, was there, and 3, told about it.
hunting.bosses = {
	{ "Snapper", "Blood-Red Snapper", tier = 1, monster = "The Snapper", the = true },
	{ "Hide", "No More Hiding", tier = 1 },
	{ "Deathbine", "Rootless Behaviour", tier = 1 },
	{ "Bloodtusk", "Meat Skewer", tier = 1, monster = "The Bloodtusk", the = true },
	{ "Shardhead", "Breaking the Ice", tier = 2 },
	{ "Fleshcrawler", "Crawling Death", tier = 2 },
	{ "Ribstride", "Spareribs for Dinner", tier = 2 },
	{ "Bloodweb", "Arachnoise", tier = 2, monster = "The Bloodweb" },
	{ "Esmeralda", "Twisted Mutation", tier = 2 },
	{ "Thul", "Back into the Abyss", tier = 3 },
	{ "Flameborn", "Scorched Flames", tier = 3 },
	{ "Sulphur Scuttler", "Something Smells", tier = 3 },
	{ "Old Widow", "Choking on Her Venom", tier = 3, monster = "The Old Widow", the = true },
	{ "Hemming", "Howly Silence", tier = 3 },
	{ "Tormentor", "Dream's Over", tier = 3 },
	{ "Fazzrah", "Zzztill Zzztanding!", tier = 3 },
	{ "Tromphonyte", "Stepped on a Big Toe", tier = 3 },
	{ "Bruise Payne", "Kapow!", tier = 3 },
	{ "Many", "One Less", tier = 4, monster = "The Many", the = true },
	{ "Noxious Spawn", "Hissing Downfall", tier = 4, monster = "The Noxious Spawn", the = true },
	{ "Stonecracker", "Just Cracked Me Up!", tier = 4 },
	{ "Gorgo", "The Serpent's Bride", tier = 4 },
	{ "Kerberos", "The Gates of Hell", tier = 4 },
	{ "Ethershreck", "Beautiful Agony", tier = 4 },
	{ "Zanakeph", "Back from the Dead", tier = 4 },
	{ "Paiz the Pauperizer", "Enter zze Draken!", tier = 4 },
	{ "Bretzecutioner", "King of the Ring", tier = 4 },
	{ "Leviathan", "The Drowned Sea God", tier = 4 },
}

-- What each rank of the society takes and is worth. `step` is how the quest log
-- knows it.
hunting.ranks = {
	{ "Huntsman", points = 10, level = 6, step = 0, experience = 5000, achievement = "Huntsman" },
	{ "Ranger", points = 20, level = 6, step = 2, experience = 8000 },
	{ "Big Game Hunter", points = 40, level = 50, step = 4, experience = 10000 },
	{ "Trophy Hunter", points = 70, level = 80, step = 6, experience = 15000, item = 9601 },
	{ "Elite Hunter", points = 100, level = 130, step = 7, experience = 30000, achievement = "Elite Hunter" },
}

-------------------------------------------------------------- those of the others

-- By who asks for them. `quest` is where the state is kept, and `on` in which
-- of its states players are hunting, 0 if it does not say.
hunting.others = {
	trolls = {
		"Trolls", 100, { "troll", "troll champion" }, quest = "TrollTask", count = "TrollCount",
		each = { "TrollCount", "TrollChampionCount" }, from = 6, to = 19, experience = 200, gold = 200,
	},
	goblins = {
		"Goblins", 150, { "goblin", "goblin scavenger", "goblin assassin" }, quest = "GoblinTask", count = "GoblinCount",
		each = { "GoblinCount", "GoblinScavengerCount", "GoblinAssassinCount" }, from = 6, to = 19, experience = 300, gold = 250,
	},
	rotworms = {
		"Rotworms", 300, { "rotworm", "carrion worm" }, quest = "RotwormTask", count = "RotwormCount",
		each = { "RotwormCount", "CarrionWormCount" }, from = 20, to = 39, experience = 1000, gold = 400,
	},
	cyclopes = {
		"Cyclopes", 500, { "cyclops", "cyclops drone", "cyclops smith" }, quest = "CyclopsTask", count = "CyclopsCount",
		each = { "CyclopsCount", "CyclopsDroneCount", "CyclopsSmithCount" }, from = 40, to = 59, experience = 3000, gold = 800,
	},
	green_djinns = {
		"Green Djinns", 500, { "green djinn", "efreet" }, quest = "GreenDjinnTask", count = "GreenDjinnCount",
		each = { "GreenDjinnCount", "EfreetCount" }, experience = 10000, gold = 5000,
	},
	blue_djinns = {
		"Blue Djinns", 500, { "blue djinn", "marid" }, quest = "BlueDjinnTask", count = "BlueDjinnCount",
		each = { "BlueDjinnCount", "MaridCount" }, experience = 10000, gold = 5000,
	},
	pirates = {
		"Pirates", 3000, { "pirate marauder", "pirate cutthroat", "pirate buccaneer", "pirate corsair" }, quest = "PirateTask",
		count = "PirateCount", each = { "PirateMarauderCount", "PirateCutthroatCount", "PirateBuccaneerCount", "PirateCorsairCount" },
		experience = 10000, gold = 5000,
	},
	minotaurs = {
		"Minotaurs", 5000, { "minotaur", "minotaur guard", "minotaur mage", "minotaur archer" }, quest = "BudrikMinos",
		count = "MinotaurCount", each = { "MinotaurCount", "MinotaurGuardCount", "MinotaurMageCount", "MinotaurArcherCount" },
		from = 1, to = 40,
	},
	-- Four thousand the first time, and a thousand each time after that.
	necromancers = {
		"Necromancers", 4000, { "necromancer", "priestess", "blood priest", "blood hand", "shadow pupil" },
		quest = "LugriNecromancers", on = { [0] = true, [3] = true }, count = "NecromancerCount",
		each = { "NecromancerCount", "PriestessCount", "BloodPriestCount", "BloodHandCount", "ShadowPupilCount" },
		from = 60, to = math.huge, again = 1000, experience = 40000,
	},
}

---------------------------------------------------------------- reading the lists

-- As in the list of quests: "Paiz the Pauperizer" is PaizThePauperizer.
local function key_of(name)
	return (name:gsub(" (%a)", string.upper))
end

local HUNTING = { [0] = true }
local by_monster = {}

local function complete(task)
	task.name, task.kills, task.monsters = task[1], task[2], task[3]
	task.on = task.on or HUNTING
	for index, monster in ipairs(task.monsters) do
		by_monster[monster] = by_monster[monster] or {}
		table.insert(by_monster[monster], { task = task, each = task.each and task.each[index] })
	end
end

for _, task in ipairs(hunting.tasks) do
	complete(task)
	local key = key_of(task.name)
	task.quest, task.times = "Task." .. key, "Times." .. key
end
for _, task in pairs(hunting.others) do
	complete(task)
end
for _, boss in ipairs(hunting.bosses) do
	boss.name, boss.achievement = boss[1], boss[2]
	boss.monster = boss.monster or boss.name
	local key = key_of(boss.name)
	boss.quest, boss.killed = "Boss." .. key, "BossKillCount." .. key .. "Count"
	hunting.bosses[boss.name] = boss
end

-- The names of all that counts for some task, in small letters.
function hunting.prey()
	local names = {}
	for name in pairs(by_monster) do
		names[#names + 1] = name
	end
	table.sort(names)
	return names
end

----------------------------------------------------------------------- hunting

function hunting.is_on(player, task)
	return hunting.has_begun(player, task.quest) and task.on[hunting.get(player, task.quest)] == true
end

function hunting.kills(player, task)
	return hunting.get(player, "MonsterKillCount." .. task.count)
end

function hunting.start(player, task, state)
	hunting.set(player, "Joined", 1)
	hunting.set(player, "MonsterKillCount." .. task.count, 0)
	for _, name in ipairs(task.each or {}) do
		hunting.set(player, "AltKillCount." .. name, 0)
	end
	hunting.set(player, task.quest, state or 0)
end

-- Whether someone has the level that a task of the others asks for.
function hunting.fits(player, task)
	return player:level() >= (task.from or 1) and player:level() <= (task.to or math.huge)
end

-- Whether it is being hunted and enough were killed.
function hunting.is_done(player, task, kills)
	return hunting.is_on(player, task) and hunting.kills(player, task) >= (kills or task.kills)
end

-- One more, for each task that asks for it.
function hunting.count(player, monster)
	for _, row in ipairs(by_monster[monster] or {}) do
		local task = row.task
		if hunting.is_on(player, task) then
			hunting.set(player, "MonsterKillCount." .. task.count, hunting.kills(player, task) + 1)
			if row.each then
				hunting.set(player, "AltKillCount." .. row.each, hunting.get(player, "AltKillCount." .. row.each) + 1)
			end
			-- The quest log shows the numbers above under this one.
			hunting.set(player, task.quest, hunting.get(player, task.quest))
		end
	end
end

----------------------------------------------------------------------- the ranks

function hunting.is_member(player)
	return hunting.has_begun(player, "QuestLogEntry")
end

function hunting.join(player)
	for _, name in ipairs({ "BossPoints", "QuestLogEntry", "Points" }) do
		hunting.set(player, name, 0)
	end
	hunting.set(player, "Joined", 1)
end

function hunting.points(player)
	return hunting.get(player, "Points")
end

-- From none to five, once Grizzly has told of it.
function hunting.rank(player)
	local rank = 0
	if hunting.has_begun(player, "PawAndFurRank") then
		for number, row in ipairs(hunting.ranks) do
			rank = hunting.get(player, "PawAndFurRank") >= row.step and number or rank
		end
	end
	return rank
end

-- The rank that waits for someone, if one does.
function hunting.next_rank(player)
	local row = hunting.ranks[hunting.rank(player) + 1]
	if row and hunting.points(player) >= row.points and player:level() >= row.level then
		return row
	end
end

function hunting.promote(player, row)
	hunting.set(player, "PawAndFurRank", row.step)
	hunting.reward(player, row)
	if row.achievement then
		player:achieve(row.achievement)
	end
end

------------------------------------------------------------ a task of the elite

function hunting.tier_of(player)
	for number, tier in ipairs(hunting.tiers) do
		if player:level() >= tier.from and player:level() <= tier.to then
			return number, tier
		end
	end
	return 0
end

-- Whether someone has as many points as their level lets them.
function hunting.has_enough(player)
	local _, tier = hunting.tier_of(player)
	return tier ~= nil and hunting.points(player) >= tier.enough
end

function hunting.started(player)
	local found = {}
	for _, task in ipairs(hunting.tasks) do
		if hunting.is_on(player, task) then
			found[#found + 1] = task
		end
	end
	return found
end

-- Whether it was done as often as it may.
function hunting.is_used_up(player, task)
	local most = task.once and 1 or task.tier < #hunting.tiers and hunting.TIMES or math.huge
	return hunting.get(player, task.times) >= most
end

function hunting.may_start(player, task)
	return hunting.is_member(player) and hunting.tier_of(player) == task.tier and hunting.rank(player) >= (task.rank or 0)
		and not hunting.is_on(player, task) and not hunting.is_used_up(player, task)
end

function hunting.give_up(player, task)
	if hunting.get(player, task.times) > 0 then
		hunting.set(player, task.quest, 1)
	else
		player:forget_quest(QUEST .. task.quest)
	end
end

-- Those above level 130 who joined late get some more points.
local function bonus(player)
	local points = hunting.points(player)
	if player:level() < 130 or points > 70 then
		return 0
	end
	return points <= 20 and 3 or points <= 40 and 2 or 1
end

-- Hands in a task. Tells the points it was worth, how many of them were a bonus
-- and the boss whose lair is open now. `rate` multiplies the points.
function hunting.finish(player, task, rate)
	hunting.set(player, task.times, hunting.get(player, task.times) + 1)
	hunting.set(player, task.quest, hunting.is_used_up(player, task) and (task.once and 1 or 2) or 1)
	local worth, extra, enough = 0, 0, hunting.has_enough(player)
	if task.points > 0 and not enough then
		extra = bonus(player)
		worth = task.points * rate + extra
		hunting.set(player, "Points", hunting.points(player) + worth)
	end
	local boss = hunting.bosses[task.boss]
	if boss and not enough and not hunting.awaits(player, boss) then
		hunting.open_lair(player, boss)
	elseif boss then
		hunting.set(player, "BossPoints", hunting.get(player, "BossPoints") + 1)
		boss = nil
	end
	-- At last, since it may raise someone to the tasks of the next levels.
	hunting.reward(player, task)
	hunting.set(player, "QuestLogEntry", hunting.get(player, "QuestLogEntry"))
	return worth, extra, boss
end

--------------------------------------------------------------------- the bosses

-- Whether its lair is open, or was entered and not told about.
function hunting.awaits(player, boss)
	local at = hunting.get(player, boss.quest)
	return at == 1 or at == 2
end

function hunting.open_lair(player, boss)
	hunting.set(player, boss.quest, 1)
	hunting.set(player, boss.killed, 0)
end

function hunting.has_beaten_all(player)
	for _, boss in ipairs(hunting.bosses) do
		if hunting.get(player, boss.quest) < 3 then
			return false
		end
	end
	return true
end

-- Tells Grizzly of each lair someone was in: the bosses that fell, and those
-- that did not.
-- ASSUMED(15.40): who did not kill it may go back after telling Grizzly, as in
-- Canary.
function hunting.report_bosses(player)
	local killed, missed = {}, {}
	for _, boss in ipairs(hunting.bosses) do
		if hunting.get(player, boss.quest) == 2 then
			if hunting.get(player, boss.killed) > 0 then
				hunting.set(player, boss.quest, 3)
				player:achieve(boss.achievement)
				killed[#killed + 1] = boss
			else
				hunting.set(player, boss.quest, 1)
				missed[#missed + 1] = boss
			end
		end
	end
	if #killed > 0 and hunting.has_beaten_all(player) then
		player:achieve("Pwned All Fur")
	end
	return killed, missed
end

-- Whether a boss may be chosen for a boss point and, if not, why. From level
-- 130 on, those of the lower tiers cost nothing; either way they are chosen only
-- once.
function hunting.may_choose(player, boss)
	local tier = hunting.tier_of(player)
	if boss.tier > tier or hunting.get(player, "BossPoints") < 1 then
		return false, "level"
	elseif hunting.awaits(player, boss) then
		return false, "active"
	elseif boss.tier < tier and hunting.get(player, boss.quest) == 3 then
		return false, "done"
	end
	return true
end

-- Tells whether it was free.
function hunting.choose(player, boss)
	local free = boss.tier < hunting.tier_of(player) and player:level() >= 130
	if not free then
		hunting.set(player, "BossPoints", hunting.get(player, "BossPoints") - 1)
	end
	hunting.open_lair(player, boss)
	return free
end

return hunting
