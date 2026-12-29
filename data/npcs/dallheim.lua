local SHIELDS = { 3410, 3411, 3412, 3426, 3430 }

local function has_shield(player)
	for _, id in ipairs(SHIELDS) do
		if player:getItemCount(id) > 0 then
			return true
		end
	end
	return false
end

local function at_level(level)
	return function(player)
		return player:getLevel() >= level
	end
end

local function mark(places)
	return function(player)
		for _, place in ipairs(places) do
			player:addMapMark(place.position, place.type, place.description)
		end
	end
end

npc("Dallheim", {
	outfit = { look = 268, head = 76, body = 38, legs = 76, feet = 95, addons = 2 },
	says = {
		"The most dangerous monsters of Rookgaard are on the other side of this bridge.",
		"Want to know what monsters are good for you at your level? Just ask me!",
		"I'll crush all monsters who dare to attack our base.",
		"Are you injured or poisoned? I can help you.",
		"For Rookgaard! For Tibia!",
	},
	messages = {
		walkaway = "Hm.",
	},
	answers = {
		-- Greeting and Farewell
		{
			"hi",
			also = { "hello" },
			text = "Greetings, |PLAYERNAME|! You're looking really bad. Let me heal your wounds.",
			greets = true,
			when = function(player)
				return player:getHealth() < 65 or player:getCondition(CONDITION_POISON) ~= nil
			end,
			action = function(player)
				local health = player:getHealth()
				if health < 65 then
					player:addHealth(65 - health)
				end
				player:removeCondition(CONDITION_POISON)
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
			end,
		},
		{
			"hi",
			also = { "hello" },
			text = "<nods> At your service, |PLAYERNAME|, protecting the {village} from {monsters}.",
			greets = true,
			when = function(player)
				return player:getSex() == PLAYERSEX_FEMALE
			end,
		},
		{ "bye", also = { "farewell" }, text = "Bye, |PLAYERNAME|.", parts = true },
		-- Monster
		{
			"monster",
			text = "Hmm, |PLAYERNAME|. I really don't know if you should go into the wilderness without a shield. You should earn some money by hunting rats under the village first until you can afford at least a wooden shield.",
			when = function(player)
				return not has_shield(player)
			end,
		},
		{ "monster", text = "It looks like you have mastered the drill.", when = at_level(10) },
		{ "monster", text = "It looks like you have mastered the drill. Talk to the {oracle} to travel to other places and start getting some real battle experience.", when = at_level(8) },
		{
			"monster",
			text = "You are almost strong enough to leave this island. If you'd like to go somewhere new, why don't you try skeletons? I'll mark a cave on your map, but be careful, there are lots of other creatures on the way.",
			when = at_level(7),
			action = mark({ { position = Position(31972, 32130, 7), type = MAPMARK_GREENSOUTH, description = "Skeleton Cave" } }),
		},
		{
			"monster",
			text = "Nice job out there, |PLAYERNAME|. Have you already explored the whole North Ruin? If you are courageous enough, you could test your skills on wasps. But be careful, they are fast and poisonous! I'll mark them for you.",
			when = at_level(6),
			action = mark({ { position = Position(32000, 32139, 7), type = MAPMARK_GREENNORTH, description = "Wasps' Nest" }, { position = Position(32000, 32137, 6), type = MAPMARK_GREENNORTH, description = "Wasp Hive" } }),
		},
		{
			"monster",
			text = "Are you already tired of the North Ruin? You could try some bears, but be careful, they hit hard. I'll mark a cave on your map.",
			when = at_level(5),
			action = mark({ { position = Position(32146, 32207, 7), type = MAPMARK_GREENSOUTH, description = "Bear Cave" } }),
		},
		{
			"monster",
			text = "You're halfway on leaving this island. I guess you might be ready for some stronger monsters such as {trolls} or {orcs}. Check out the North Ruin which I'll mark on your map right now, but don't go too deep.",
			when = at_level(4),
			action = mark({ { position = Position(32094, 32137, 7), type = MAPMARK_GREENSOUTH, description = "North Ruin" } }),
		},
		{
			"monster",
			text = "Well, you can still stay with {spiders} or {snakes}, but maybe you'd like to try fighting a {bug} or even a {wolf}? I'll mark a den that I know on your map right now. Don't forget torch and rope!",
			when = at_level(3),
			action = mark({ { position = Position(32155, 32122, 7), type = MAPMARK_GREENSOUTH, description = "Wolf Den" } }),
		},
		{
			"monster",
			text = "You still look a little wimpy. If you want to kill something other than {rats}, you may leave town to hunt {spiders} or {snakes}. I'll mark some spawns on your map right now. Don't forget torch and rope!",
			when = at_level(2),
			action = mark({ { position = Position(32027, 32171, 7), type = MAPMARK_GREENSOUTH, description = "Snake Swamp" }, { position = Position(31967, 32169, 7), type = MAPMARK_GREENSOUTH, description = "Spiderweb Hole" } }),
		},
		{
			"monster",
			text = "You are much too young and inexperienced to cross the bridge. Stay in the sewers. I'll mark an entrance on your map right now.",
			when = at_level(1),
			action = mark({ { position = Position(32097, 32205, 7), type = MAPMARK_GREENSOUTH, description = "Sewer Entrance" } }),
		},
		{ "hint", run = StdModule.rookgaardHints },
		{ "name", text = "Dallheim, at your service." },
		{ "job", text = "I'm the guard of this bridge. I defend Rookgaard against the beasts of the {wilderness} and the {dungeons}, and even of the stinking {sewers}." },
		{ "time", text = "My duty is eternal. Time is of no importance." },
		{ "bank", text = "Before you fight monsters, deposit your money there. If you die, you won't lose it if it's save in the bank." },
		{ "how", "are", "you", text = "Fine." },
		{ "help", text = "I have to stay here, sorry. But I can heal you if you are wounded. I have also valuable information about {monsters}." },
		{ "information", text = "I'm an expert concerning the wildlife and {monsters} on this island." },
		{ "citizen", text = "I'll protect all citizens alike. That is my {job} and duty." },
		{ "rat", text = "Did you know that rats are among the most dangerous animals in whole Tibia? Each day, they kill many people who are overestimating their powers. Don't be one of them!" },
		{ "spider", text = "There are two types of spiders on this island: normal spiders and poison spiders. As their name says, the latter ones can poison you which will cause a constant loss of your health. Beware of them!" },
		{ "troll", text = "Once you have upgraded your starter {equipment} a little - maybe leather stuff - and got a better weapon as well as a shield, you should be able to kill trolls." },
		{ "wolf", also = { "wolves" }, text = "You need a stronger weapon than the starter club to kill wolves. Maybe a {sabre} or a short {sword} will do." },
		{ "orc", text = "Orcs are a constant menace. There are even stronger species of orcs on the main continent." },
		{ "minotaur", text = "Minotaurs are very strong. You will need a group of people or at least level 6 and good equipment to be able to kill them." },
		{ "bug", text = "They are a little tougher than they look like, but they're still good beginner monsters." },
		{ "skeleton", text = "The skeletons on this island are usually fairly hidden. They are often found near graves and always underground. Beware of their evil life drain." },
		{ "bear", text = "A bear can easily kill you if you don't pay attention." },
		{ "wasp", text = "Wasps are the fastest monsters on this island and they poison you. If you ever run into one and are already low of health, fear for your life!" },
		{ "snake", text = "Snakes can poison you, too, but their poison is usually not as dangerous as that of poison spiders. Just be careful and kill them fast." },
		{ "premium", text = "Premium warriors pay. They gain many advantages this way." },
		{ "king", text = "HAIL TO THE KING!" },
		{ "academy", text = "All that theory won't help you without some real battle practice." },
		{ "temple", text = "A place of protection. Nothing can harm you there." },
		{ "dungeon", text = "I can mark you some dungeons on your map if you ask me about {monsters} suited for your level." },
		{ "sewer", text = "The sewers are crowded with {rats}. They make fine targets for young heroes." },
		{ "wilderness", text = "There are {wolves}, {bears}, {snakes}, {deer}, and {spiders} in the wilderness past this bridge." },
		{ "god", text = "I'm a follower of {Banor}." },
		{ "banor", text = "The heavenly warrior! Hail to him!" },
		{ "magic", text = "I'm not interested in such party tricks." },
		{ "tibia", text = "A nice place for a hero, but nothing for whelps." },
		{ "rookgaard", also = { "village" }, text = "It's my duty to protect this village and its {citizens}." },
		{ "monster", text = "It looks like you have mastered the drill." },
		{ "trade", also = { "offer", "stuff", "wares", "sell", "buy", "sword", "sabre", "equip", "weapon", "armor", "shield", "food", "potion" }, text = "Sorry, I don't trade. Ask the shop owners for a trade instead." },
		-- Names
		{ "norma", text = "I don't approve of her opening a bar. Those drunken adventurers stumbling over the bridge at nighttime are not especially helpful in improving the situation." },
		{ "loui", text = "Zerbrus tells me such strange stories about him. Well, he sees him all day from the west bridge." },
		{ "santiago", text = "He dedicated his life to welcoming newcomers to this island." },
		{ "zirella", text = "Nice old lady." },
		{ "al", "dee", text = "He has been on this island as long as me." },
		{ "amber", text = "I don't trust her." },
		{ "cipfried", text = "He guards the temple and can heal you if you are badly injured or poisoned, just like me." },
		{ "dixi", text = "She's {Obi's} granddaughter and deals with {armors} and {shields}. Her shop is south west of town, close to the temple." },
		{ "hyacinth", text = "Strange fellow, hides somewhere in the mountains of the isle." },
		{ "lee'delle", text = "Her shop is on the {premium} side of town. Best offers around." },
		{ "lily", text = "Sometimes I wish I had an easy job like her, selling {potions} all day." },
		{ "oracle", text = "You can find the oracle on the top floor of the {academy}, just above Seymour. Go there when you are level 8." },
		{ "paulie", text = "The local bank clerk." },
		{ "seymour", text = "Leave me alone with this wimp." },
		{ "tom", text = "He's the local tanner. You could try selling fresh corpses or leather to him." },
		{ "dallheim", text = "At your service." },
		{ "zerbrus", text = "He's guarding the west bridge. Not that a real threat would lurk on the other side." },
		{ "billy", also = { "willie" }, text = "He is a fine cook and farmer. He buys and sells {food}." },
		-- Healing
		{ "heal", text = "You are burning. Let me quench those flames.", cures = "fire", effect = "green magic", heals_to = 65 },
		{
			"heal",
			text = "You are poisoned. I will help you.",
			when = function(player)
				return player:getCondition(CONDITION_POISON) ~= nil
			end,
			action = function(player)
				local health = player:getHealth()
				if health < 65 then
					player:addHealth(65 - health)
				end
				player:removeCondition(CONDITION_POISON)
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_RED)
			end,
		},
		{
			"heal",
			text = "You are looking really bad. Let me heal your wounds.",
			when = function(player)
				return player:getHealth() < 65
			end,
			action = function(player)
				local health = player:getHealth()
				if health < 65 then
					player:addHealth(65 - health)
				end
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
			end,
		},
		{ "heal", text = "You aren't looking really bad. Eat some food to regain strength." },
	},
})
