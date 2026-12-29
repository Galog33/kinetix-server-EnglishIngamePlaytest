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

npc("Zerbrus", {
	job = "banker",
	outfit = { look = 268, head = 76, body = 38, legs = 76, feet = 95, addons = 2 },
	says = {
		"Are you injured or poisoned? I can help you.",
		"For Rookgaard! For Tibia!",
		"No monster shall go past me.",
		"The premium side of Rookgaard lies beyond.",
		"Want to know what monsters are good for you at your level? Just ask me!",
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
		{ "monster", text = "Wow, |PLAYERNAME|! You have grown so much. I think there is nothing more I could teach you. Talk to the {oracle} to travel to other places which will pose more of a challenge for you. <bows>", when = at_level(8) },
		{ "monster", text = "Impressive, |PLAYERNAME|. You are almost strong enough to leave this island. Maybe you can take on minotaurs or rotworms now. There are no rotworms on this side of the island, ask Dallheim for their location.", when = at_level(7) },
		{ "monster", text = "Nice job out there,|PLAYERNAME|. If you are looking for a challenge, descend into the troll cave as deep as you can. Or explore the northern side of this island. Talk to {Dallheim} for directions.", when = at_level(6) },
		{
			"monster",
			text = "Nice job out there, |PLAYERNAME|. Are you looking for other monsters than {trolls} or {wolves}? Maybe you'd like to check out {skeletons}. I'll mark them for you so you can find them easily.",
			when = at_level(5),
			action = mark({ { position = Position(31977, 32228, 7), type = MAPMARK_GREENSOUTH, description = "Skeleton Cave" } }),
		},
		{
			"monster",
			text = "You're halfway to leaving this island, well done. {Spiders} or {wolves} are always good to fight, but if you want to move on, why don't you check out trolls? I'll mark you the troll cave on this side.",
			when = at_level(4),
			action = mark({ { position = Position(32002, 32212, 7), type = MAPMARK_GREENSOUTH, description = "Troll Cave" } }),
		},
		{
			"monster",
			text = "Good progress, |PLAYERNAME|. You can still stay with {spiders} or {snakes}, but maybe you'd like to try fighting a {wolf}? I'll mark some of their hills on your map.",
			when = at_level(3),
			action = mark({ { position = Position(32002, 32225, 7), type = MAPMARK_GREENNORTH, description = "Wolf Hill" }, { position = Position(31989, 32198, 7), type = MAPMARK_GREENNORTH, description = "Wolf Hill" } }),
		},
		{
			"monster",
			text = "You've already grown some, |PLAYERNAME|. You can either stay with {rats} or leave town to hunt {spiders} or {snakes}. I'll mark some spawns on your map.",
			when = at_level(2),
			action = mark({ { position = Position(32001, 32238, 7), type = MAPMARK_GREENSOUTH, description = "Snake Pit" }, { position = Position(32046, 32188, 7), type = MAPMARK_GREENSOUTH, description = "Spider Cave" } }),
		},
		{
			"monster",
			text = "You are just beginning your journey, dear |PLAYERNAME|. You can start by helping me fight {rats} in the sewers. I'll mark an entrance on your map.",
			when = at_level(1),
			action = mark({ { position = Position(32097, 32205, 7), type = MAPMARK_GREENSOUTH, description = "Sewer Entrance" } }),
		},
		{ "hint", run = StdModule.rookgaardHints },
		{ "name", text = "Zerbrus, at your service." },
		{ "job", text = "I'm the guard of this bridge. I defend Rookgaard against the beasts of the {wilderness} and the {dungeons}, and even of the stinking {sewers}." },
		{ "time", text = "My duty is eternal. Time is of no importance." },
		{ "bank", text = "Before you fight monsters, deposit your money there. If you die, you won't lose it if it's save in the bank." },
		{ "how", "are", "you", text = "Fine." },
		{ "help", text = "I have to stay here, sorry. But I can {heal} you if you are wounded. I have also valuable information about {monsters}." },
		{ "information", text = "I'm an expert concerning the wildlife and {monsters} on this island." },
		{ "citizen", text = "I'm not a gossiper, but if you want to know something about a certain Rookgaardian, ask." },
		{ "rat", text = "They're not that dangerous, but don't let yourself get cornered by many of them. They still can hurt." },
		{ "spider", text = "There are two types of spiders on this island: normal spiders and poison spiders. As their name says, the latter ones can poison you which will cause a constant loss of your health. Beware of them!" },
		{ "troll", text = "Once you have upgraded your starter {equipment} a little - maybe leather stuff - and got a better weapon as well as a shield, you should be able to kill trolls." },
		{ "wolf", also = { "wolves" }, text = "You need a stronger weapon than the starter club to kill wolves. Maybe a {sabre} or a short {sword} will do." },
		{ "orc", text = "The orcs have a hideout under the troll cave, just descend deep. Still, be very careful!" },
		{ "minotaur", text = "Minotaurs are very strong. You will need a group of people or at least level 6 and good equipment to be able to kill them." },
		{ "bug", text = "They are a little tougher than they look like, but they're still good beginner monsters." },
		{ "skeleton", text = "The skeletons on this island are usually fairly hidden. They are often found near graves and always underground. Beware of their evil life drain." },
		{ "bear", text = "There is a bear cave close to this bridge. Be careful, though, they hit hard!" },
		{ "wasp", text = "Wasp hives exist only behind the north bridge, so ask {Dallheim} for information. I'm glad there are no wasps here. They always make me jump." },
		{ "snake", text = "Snakes can poison you, too, but their poison is usually not as dangerous as that of poison spiders. Just be careful and kill them fast." },
		{ "premium", text = "Premium warriors pay. They gain many advantages this way." },
		{ "king", text = "HAIL TO THE KING!" },
		{ "academy", text = "It's north of the temple." },
		{ "temple", text = "A place of protection. Nothing can harm you there." },
		{ "dungeon", text = "I can mark you some dungeons on your map if you ask me about {monsters} suited for your level." },
		{ "sewer", text = "The sewers are crowded with {rats}. They make fine targets for young heroes." },
		{ "wilderness", text = "There are {wolves}, {bears}, {snakes}, {deer}, and {spiders} in the wilderness past this bridge." },
		{ "god", text = "I'm a follower of {Banor}." },
		{ "banor", text = "The heavenly warrior! Read {books} to learn about him." },
		{ "magic", text = "You will learn about magic soon enough." },
		{ "tibia", text = "In the world of Tibia, many challenges await the brave adventurer." },
		{ "book", text = "There are many books in the {academy}. Theory can be just as important as practice." },
		{ "rookgaard", also = { "protect" }, text = "It's my duty to protect this village and its {citizens}." },
		{ "monster", text = "It looks like you have mastered the drill." },
		{ "trade", also = { "offer", "stuff", "wares", "sell", "buy", "sword", "sabre", "equip", "weapon", "armor", "shield", "food", "potion" }, text = "Sorry, I don't trade. Ask the shop owners for a trade instead." },
		-- Names
		{ "norma", text = "I don't approve of her opening a bar. Those drunken adventurers stumbling over the bridge at nighttime are not especially helpful in improving the situation." },
		{ "loui", text = "Such a chicken-hearted person." },
		{ "obi", text = "He sells {weapons}. His shop is south west of town, close to the {temple}." },
		{ "santiago", text = "He dedicated his life to welcoming newcomers to this island." },
		{ "zirella", text = "She has her own problems." },
		{ "al", "dee", text = "There's something about this guy I don't like." },
		{ "amber", text = "She's very attractive. Too bad my duty leaves me no time to date her." },
		{ "cipfried", text = "He guards the temple and can heal you if you are badly injured or poisoned, just like me." },
		{ "dixi", text = "She's {Obi's} granddaughter and deals with {armors} and {shields}. Her shop is south west of town, close to the temple." },
		{ "hyacinth", text = "One of these reclusive druids." },
		{ "lee'delle", text = "Her shop is just north of the bridge. She really has good offers." },
		{ "lily", text = "Gentle girl, but a little to esoteric for my taste. However, her {potions} might come in handy." },
		{ "oracle", text = "You can find the oracle on the top floor of the {academy}, just above {Seymour}. Go there when you are level 8." },
		{ "paulie", text = "The local {bank} clerk." },
		{ "seymour", text = "His job of teaching young heroes is important for the survival of all of us." },
		{ "tom", text = "He's the local tanner. You could try selling fresh corpses or leather to him." },
		{ "dallheim", text = "He does a fine job, protecting the north bridge. He's been on duty longer than me and knows the north side of Rookgaard well." },
		{ "zerbrus", text = "At your service." },
		{ "billy", text = "He's a farmer. A little more friendly than his cousin {Willie}, he also buys and sells {food}." },
		{ "willie", text = "He's quite rude. Also, he buys and sells {food}." },
		-- Healing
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
