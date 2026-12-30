local errands = include("quests/errands")

local QUEST = "U8_2.TheInquisitionQuest."
local QUESTLINE = QUEST .. "Questline"
local GUARDS = { "Tim", "Kulag", "Grof", "Miles", "Walter" }
local HOLY_WATER, HOLY_WATER_PRICE, GRIMOIRE, DEMONIC_ESSENCE = 133, 1000, 7874, 6499
local OUTFIT = "Demon Hunter"

local npcHandler = npc("Henricus", {
	job = "banker",
	outfit = { look = 132, head = 79, legs = 96 },
	shop = {
		{ "holy water", id = HOLY_WATER, buy = HOLY_WATER_PRICE, needs = { Storage.Quest.U8_2.TheInquisitionQuest.Questline, 12 } },
		{ "special flask", id = 133, buy = 1000 },
	},
	messages = {
		greet = "Greetings, fellow {believer} |PLAYERNAME|!",
		farewell = "Always be on guard, |PLAYERNAME|!",
		walkaway = "This ungraceful haste is most suspicious!",
	},
	answers = {
		{ "paladin", text = "It's a shame that only a few paladins still use their abilities to further the cause of the gods of good. Too many paladins have become selfish and greedy." },
		{ "knight", text = "Nowadays, most knights seem to have forgotten the noble cause to which all knights were bound in the past. Only a few have remained pious, serve the gods and follow their teachings." },
		{ "sorcerer", text = "Those who wield great power have to resist great temptations. We have the burden to eliminate all those who give in to the temptations." },
		{ "druid", text = "The druids here still follow the old rules. Sadly, the druids of Carlin have left the right path in the last years." },
		{ "dwarf", text = "The dwarfs are allied with Thais but follow their own obscure religion. Although dwarfs keep mostly to themselves, we have to observe this alliance closely." },
		{ "kazordoon", text = "The dwarfs are allied with Thais but follow their own obscure religion. Although dwarfs keep mostly to themselves, we have to observe this alliance closely." },
		{ "elves", text = "Those elves are hardly any more civilised than orcs. They can become a threat to mankind at any time." },
		{ "ab'dendriel", text = "Those elves are hardly any more civilised than orcs. They can become a threat to mankind at any time." },
		{ "venore", text = "Venore is somewhat difficult to handle. The merchants have a close eye on our activities in their city and our authority is limited there. However, we will use all of our influence to prevent a second Carlin." },
		{ "drefia", text = "Drefia used to be a city of sin and heresy, just like Carlin nowadays. One day, the gods decided to destroy this town and to erase all evil there." },
		{ "darashia", text = "Darashia is a godless town full of mislead fools. One day, it will surely share the fate of its sister town Drefia." },
		{ "demon", text = "Demons exist in many different shapes and levels of power. In general, they are servants of the dark gods and command great powers of destruction." },
		{ "carlin", text = "Carlin is a city of sin and heresy. After the reunion of Carlin with the kingdom, the inquisition will have much work to purify the city and its inhabitants." },
		{ "zathroth", text = "We can see his evil influence almost everywhere. Keep your eyes open or the dark one will lead you on the wrong way and destroy you." },
		{ "crunor", text = "The church of Crunor works closely together with the druid guild. This makes a cooperation sometimes difficult." },
		{ "gods", text = "We owe to the gods of good our creation and continuing existence. If it weren't for them, we would surely fall prey to the minions of the vile and dark gods." },
		{ "church", text = "The churches of the gods united to fight heresy and dark magic. They are the shield of the true believers, while the inquisition is the sword that fights all enemies of virtuousness." },
		{ "inquisitor", text = "The churches of the gods entrusted me with the enormous and responsible task to lead the inquisition. I leave the field work to inquisitors who I recruit from fitting people that cross my way." },
		{ "believer", text = "Belive on the gods and they will show you the path." },
		{ "job", text = "By edict of the churches I'm the Lord Inquisitor." },
		{ "name", text = "I'm Henricus, the Lord Inquisitor." },
		-- Dialogue keywords the NPC answers on the official server
		{ "ruthless seven", text = "They're one of the mightiest weapons that our enemies have at disposal. They're the leaders of some of the most powerful forces of demonkind." },
		{ "first dragon", text = "He was bested in combat, but the hero who killed him, was that humble that he never claimed the fame." },
		{ "vampire", text = "These rotting minions of evil prey upon humanity as wolfs prey upon sheep. Only true faith will drive them back. If you fail on your path of virtuousness, you will easily fall prey to those creatures of the night." },
		{ "ghost", text = "Most ghosts are evil spirits that may not enter the afterlife due to their sins. ... A few ghosts, though, are pious souls who stick to the world of the living to fulfil an unfinished duty." },
		{ "kurik", text = "Kurik has only few followers who aren't united in a church. Only a few books contain teachings of Kurik and carry his legacy for those interested." },
		{ "witch", text = "The witches refused to join the druid or the sorcerer guild. They stuck to their own believes and rejected any supervision and guidance by the churches. Of course, such behaviour led to corruption by the forces of darkness." },
		{
			"dark",
			text = {
				"The dark powers are always present. If a human shows only the slightest weakness, they try to corrupt him and to lure him into their service. ...",
				"We must be constantly aware of evil that comes in many disguises.",
			},
		},
		{
			"king",
			text = {
				"The Thaian kings are crowned by a representative of the churches. This means they reign in the name of the gods of good and are part of the godly plan for humanity. ...",
				"As nominal head of the church of Banor, the kings aren't only worldly but also spiritual authorities. ...",
				"The kings fund the inquisition and sometimes provide manpower in matters of utmost importance. The inquisition, in return, protects the realm from heretics and individuals that aim to undermine the holy reign of the kings.",
			},
		},
		{
			"banor",
			text = {
				"In the past, the order of Banor was the only order of knighthood in existence. In the course of time, the order concentrated more and more on spiritual matters rather than on worldly ones. ...",
				"Nowadays, the order of Banor sanctions new orders and offers spiritual guidance to the fighters of good.",
			},
		},
		{ "fardos", text = "The priests of Fardos are often mystics who have secluded themselves from worldly matters. Others provide guidance and healing to people in need in the temples." },
		{
			"uman",
			text = {
				"The church of Uman oversees the education of the masses as well as the doings of the sorcerer and druid guilds. It decides which lines of research are in accordance with the will of Uman and which are not. ...",
				"Concerned, the inquisition watches the attempts of these guilds to become more and more independent and to make own decisions. ...",
				"Unfortunately, the sorcerer guild has become dangerously influential and so the hands of our priests are tied due to political matters ...",
				"The druids lately claim that they are serving Crunor's will and not Uman's. Such heresy could only become possible with the independence of Carlin from the Thaian kingdom. ...",
				"The spiritual centre of the druids switched to Carlin where they have much influence and cannot be supervised by the inquisition.",
			},
		},
		{
			"fafnar",
			text = {
				"Fafnar is mostly worshipped by the peasants and farmers in rural areas. ...",
				"The inquisition has a close eye on these activities. Simply people tend to mix local superstitions with the teachings of the gods. This again may lead to heretical subcults.",
			},
		},
		{
			"edron",
			text = {
				"Edron illustrates perfectly why the inquisition is needed and why we need more funds and manpower. ...",
				"Our agents were on their way to investigate certain occurrences there when some faithless knights fled to some unholy ruins. ...",
				"We were unable to wipe them out and the local order of knighthood was of little help. ...",
				"It's almost sure that something dangerous is going on there, so we have to continue our efforts.",
			},
		},
		{
			"ankrahmun",
			text = {
				"Even though they claim differently, this city is in the firm grip of Zathroth and his evil minions. Their whole twisted religion is a mockery of the teachings of our gods ...",
				"As soon as we have gathered the strength, we should crush this city once and for all.",
			},
		},
	},
})

local function at(first, last)
	return function(player)
		local step = player:own():quest(QUESTLINE)
		return step >= first and step <= (last or first)
	end
end

local function advance(step, mission, state)
	return function(player)
		player:own():set_quest(QUESTLINE, step)
		if mission then
			player:own():set_quest(QUEST .. mission, state)
		end
	end
end

-- The same, with a vial of holy water for the way.
local function sends_with_water(step, mission, state)
	local go = advance(step, mission, state)
	return function(player)
		go(player)
		player:own():hand(HOLY_WATER)
	end
end

local function guards_tested(player)
	for _, name in ipairs(GUARDS) do
		if player:own():quest(QUEST .. name .. "Guard") ~= 1 then
			return false
		end
	end
	return true
end

------------------------------------------------------------------ the blessing

-- The five of the pilgrimage, all at once for a little more.
local FIRST, LAST, MORE = 2, 6, 1.1

local function price_of(player, count)
	return math.floor(Blessings.price(player:getLevel()) * count * MORE)
end

local function wants_blessing(player)
	return #Blessings.missing(player, FIRST, LAST) > 0
end

local function can_pay(player)
	return player:getMoney() + player:getBankBalance() >= price_of(player, #Blessings.missing(player, FIRST, LAST))
end

local function bless(player)
	local missing = Blessings.missing(player, FIRST, LAST)
	if not player:removeMoneyBank(price_of(player, #missing)) then
		return
	end
	for _, blessing in ipairs(missing) do
		player:addBlessing(blessing, 1, Blessings.NPC)
	end
	player:getPosition():sendMagicEffect(CONST_ME_HOLYAREA)
end

local blessing = {
	"bless",
	when = at(25),
	text = function(player)
		local count = #Blessings.missing(player, FIRST, LAST)
		return ("Do you want to receive the blessing of the inquisition - which means %s blessings - for %d gold?"):format(
			count == 5 and "all five available" or count, price_of(player, count)
		)
	end,
	answers = {
		{ "yes", text = "You already have been blessed!", reset = true, when = function(player) return not wants_blessing(player) end },
		{ "yes", text = "Come back when you have enough money.", reset = true, when = function(player) return not can_pay(player) end },
		{ "yes", text = "You have been blessed by all of five gods, |PLAYERNAME|!", reset = true, action = bless },
		{ "no", text = "Then no.", reset = true },
	},
}

------------------------------------------------------------------ the missions

local join = {
	text = "Do you want to join the inquisition?",
	yes = {
		text = "So be it. Now you are a member of the inquisition. You might ask me for a {mission} to raise in my esteem.",
		reset = true,
		action = advance(1),
	},
	no = "Then no.",
}

-- Asks whether it is done, and hears `yes` only from who did it.
local function report(first, last, text, done, thanks, missing, action)
	return {
		"mission", also = { "report" }, when = at(first, last), text = text,
		answers = {
			{ "yes", text = thanks, when = done, reset = true, action = action },
			{ "yes", text = missing, reset = true },
			{ "no", text = "Then no.", reset = true },
		},
	}
end

local function mission(first, last, text, action)
	return { "mission", also = { "report" }, when = at(first, last), text = text, action = action, reset = true }
end

npcHandler:answers({
	{ "join", when = at(0), text = join.text, yes = join.yes, no = join.no },
	{ "mission", also = { "report" }, when = at(0), text = join.text, yes = join.yes, no = join.no },
	blessing,
	{ "bless", text = "You cannot get this blessing unless you have completed The Inquisition Quest." },
	{
		"flask",
		when = at(12, 25),
		text = ("Do you want to buy the special flask of holy water for %d gold?"):format(HOLY_WATER_PRICE),
		answers = errands.deal({
			price = HOLY_WATER_PRICE, gives = { { HOLY_WATER, 1 } },
			thanks = "Here is your new flask, |PLAYERNAME|!", poor = "Come back when you have enough money.", refuses = "Then no.",
		}),
	},
	{ "flask", text = "You do not need this flask right now." },

	mission(1, 1, {
		"Let's see if you are worthy. Take an inquisitor's field guide from the box in the back room. ...",
		"Follow the instructions in the guide to talk to the Thaian guards that protect the walls and gates of the city and test their loyalty. Then report to me about your {mission}.",
	}, advance(2, "Mission01", 1)),
	report(2, 2, "Your current mission is to investigate the reliability of certain guards. Are you done with that mission?",
		guards_tested, {
			"Indeed, this is exactly what my other sources told me. Of course I knew the outcome of this investigation in advance. This was just a test. ...",
			"Well, now that you've proven yourself as useful, you can ask me for another mission. Let's see if you can handle some field duty, too.",
		}, "You haven't done your mission yet.", advance(3, "Mission01", 7)),

	mission(3, 3, {
		"Listen, we have information about a heretic coven that hides in a mountain called the Big Old One. The witches reach this cursed place on flying brooms and think they are safe there. ...",
		"I've arranged a flying carpet that will bring you to their hideout. Travel to Femor Hills and tell the carpet pilot the codeword 'eclipse' ...",
		"He'll bring you to your destination. At their meeting place, you'll find a cauldron in which they cook some forbidden brew ...",
		"Use this vial of holy water to destroy the brew. Also steal their grimoire and bring it to me.",
	}, sends_with_water(4, "Mission02", 1)),
	mission(4, 4, "Your current mission is to destroy the witches' brew with the vial of holy water and to steal their grimoire."),
	report(5, 5, "Your current mission is to destroy this coven. Are you done with that mission?",
		function(player)
			return player:getItemCount(GRIMOIRE) > 0
		end,
		"Fine, fine. You have proven that you can work efficiently. Still, only further missions will show if you are truly capable. Ask me for another mission if you're ready.",
		"You need bring me the witches' grimoire.",
		function(player)
			if player:own():take(GRIMOIRE) then
				advance(6, "Mission02", 3)(player)
			end
		end),

	mission(6, 6, {
		"I think it's time to truly test your abilities. One of our allies has requested assistance. I think you are just the right person to help him ...",
		"Storkus is an old and grumpy dwarf who works as a vampire hunter since many, many decades. He's quite successful but even he has his limits. ...",
		"So occasionally, we send him help. In return he trains and tests our recruits. It's an advantageous agreement for both sides ...",
		"You'll find him in his cave at the mountain outside of Kazordoon. He'll tell you about your next mission.",
	}, function(player)
		if player:own():quest(QUEST .. "Mission03") < 1 then
			player:own():set_quest(QUEST .. "Mission03", 1)
		end
	end),
	report(7, 10, "Your current mission is to help the vampire hunter Storkus. Are you done with that mission?", at(10),
		"Good, you've returned. Your skill in practical matters seems to be useful. If you're ready for a further mission, just ask.",
		"You haven't done your mission with {Storkus} yet.", advance(11, "Mission03", 6)),

	mission(11, 11, {
		"We've got a report about an abandoned and haunted house in Liberty Bay. I want you to examine this house. It's the only ruin in Liberty Bay so you should have no trouble finding it. ...",
		"There's an evil being somewhere. I assume that it will be easier to find the right spot at night. Use this vial of holy water on that spot to drive out the evil being.",
	}, sends_with_water(12, "Mission04", 1)),
	report(12, 13, "Your current mission is to exorcise an evil being from a house in Liberty Bay. Are you done with that mission?", at(13),
		"Well, this was an easy task, but your next mission will be much more challenging.",
		"You haven't done your mission yet.", advance(14, "Mission04", 3)),

	mission(14, 14, {
		"You've handled heretics, witches, vampires and ghosts. Now be prepared to face the most evil creatures we are fighting - demons. Your new task is extremely simple, though far from easy. ...",
		"Go and slay demonic creatures wherever you find them. Bring me 20 of their essences as a proof of your accomplishments.",
	}, advance(15, "Mission05", 1)),
	{
		"mission",
		also = { "report" },
		when = function(player)
			return at(15)(player) and player:getItemCount(DEMONIC_ESSENCE) >= 20
		end,
		text = {
			"You're indeed a dedicated protector of the true believers. Don't stop now. Kill as many of these creatures as you can. ...",
			"I also have a reward for your great efforts. Talk to me about your {outfit} anytime from now on. Afterwards, let's talk about the next mission that's awaiting you.",
		},
		reset = true,
		action = function(player)
			if player:own():take(DEMONIC_ESSENCE, 20) then
				advance(16, "Mission05", 2)(player)
			end
		end,
	},
	mission(15, 15, "You need 20 of them."),
	mission(16, 16, "Talk to me about your {outfit} anytime from now on. Afterwards, let's talk about the next mission that's awaiting you."),

	mission(17, 17, {
		"We've got information about something very dangerous going on on the isle of Edron. The demons are preparing something there ...",
		"Something that is a threat to all of us. Our investigators were able to acquire vital information before some of them were slain by a demon named Ungreez. ...",
		"It'll be your task to take revenge and to kill that demon. You'll find him in the depths of Edron. Good luck.",
	}, advance(18, "Mission06", 1)),
	mission(18, 18, "Your current mission is to take revenge and to kill the demon Ungreez. You'll find him in the depths of Edron."),
	mission(19, 19, {
		"So the beast is finally dead! Thank the gods. At least some things work out in our favour ...",
		"Our other operatives were not that lucky, though. But you will learn more about that in your next {mission}.",
	}, advance(20, "Mission06", 3)),

	mission(20, 20, "Destroy the shadow nexus using this vial of holy water and kill all demon lords.", sends_with_water(21, "Mission07", 1)),
	report(21, 22, "Your current mission is to destroy the shadow nexus in the Demon Forge. Are you done with that mission?", at(22), {
		"Incredible! You're a true defender of faith! I grant you the title of a High Inquisitor for your noble deeds. From now on you can obtain the blessing of the inquisition which makes the pilgrimage of ashes obsolete ...",
		"The blessing of the inquisition will bestow upon you all available blessings for a slightly higher price than if you'd buy them separately. Also, don't forget to ask me about your {outfit} to receive the final addon as demon hunter.",
	}, "Come back when you have destroyed the shadow nexus.", function(player)
		advance(23, "Mission07", 3)(player)
		player:own():achieve("High Inquisitor")
	end),
	mission(23, 23, "Don't forget to ask me about your {outfit} to receive the final addon as demon hunter."),

	{
		"outfit",
		when = at(16),
		text = "Here is your demon hunter outfit. You deserve it. Unlock more addons by completing more missions.",
		reset = true,
		action = function(player)
			advance(17, "Mission05", 3)(player)
			player:own():give_outfit(OUTFIT)
			player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
		end,
	},
	{
		"outfit",
		when = function(player)
			return at(19, 22)(player) and not player:own():has_outfit(OUTFIT, 1)
		end,
		text = "Here is the first addon for your demon hunter outfit. You deserve it. Unlock more addons by completing more missions.",
		reset = true,
		action = function(player)
			player:own():give_outfit(OUTFIT, 1)
			player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
		end,
	},
	{
		"outfit",
		when = at(23),
		text = "Here is the final addon for your demon hunter outfit. Congratulations!",
		reset = true,
		action = function(player)
			advance(24, "Mission07", 4)(player)
			player:own():set_quest(QUEST .. "RewardDoor", 1)
			-- Both, for who never asked for the first.
			player:own():give_outfit(OUTFIT, 3)
			player:own():achieve("Demonbane")
			player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
		end,
	},
})
