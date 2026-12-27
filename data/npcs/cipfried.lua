local npcHandler = npc("Cipfried", {
	outfit = { look = 57 },
	walks = { every = 1 },
	says = {
		"Feeling lost, my child? Ask me for hints or help!",
		"Come to me if you need healing!",
		"Welcome to the temple of Rookgaard!",
		"Don't despair! Help is near!",
	},
	messages = {
		walkaway = "Well, bye then.",
		farewell = "Farewell, |PLAYERNAME|!",
	},
	answers = {
		{ "hint", run = StdModule.rookgaardHints },
		{ "name", text = "My name is Cipfried." },
		{ "job", text = "Me? Oh, I'm just a humble {monk}. Ask me if you need {help} or {healing}." },
		{ "time", text = "Now it is |TIME|, my child." },
		{ "monk", text = "I have sacrificed my life to serve the good gods of {Tibia} and to help newcomers in this world." },
		{ "bank", text = "You can deposit your money at the bank. That way you won't lose it if you get {killed}. The bank is just under the academy and to the right." },
		{ "destiny", text = "Your near destiny will be to choose a {vocation} once you are level 8. Whether you will become a {knight}, {sorcerer}, {paladin} or {druid} is a big decision!" },
		{ "tibia", text = "That's where we are - the world of Tibia, in a village called {Rookgaard}, to be precise, with many {monsters}, {quests} and {citizens} around." },
		{ "help", text = "How can I help you? I can tell you about specific {citizens} if you tell me their name. I can also give you general {hints} about {Tibia}. " },
		{ "citizen", text = "Only a few people live in our village, most of them are {merchants}. You can either ask them for a {trade} or about various other topics, like the names of other citizens, their {job} or Tibia in general." },
		{ "trade", text = "I don't have any goods for trade, but if you ask one of the {merchants}, he or she will gladly show you what you can buy or sell." },
		{ "rat", text = "A single rat doesn't pose a grave danger to you, but be careful not to get cornered by many of them. They could still {kill} you." },
		{ "spider", text = "If you face spiders, beware of the {poisonous} ones. If you are poisoned, you will constantly lose health. Come to me and I'll heal you from poison." },
		{ "kill", text = "If you get killed, you will revive in this temple. However, you will lose experience and also equipment, which can be quite painful. Take good care of yourself!" },
		{ "poison", text = "Poison is very dangerous! Don't ever drink green liquids, they are poisonous and will make you lose health!" },
		{ "vocation", text = "There are four vocations in Tibia: {knight}, {sorcerer}, {paladin} or {druid}. Each vocation has its unique special abilities." },
		{ "knight", text = "Knights are close combat fighters. They usually wield melee weapons such as swords, axes or clubs." },
		{ "druid", text = "Druids are nature magicians. Their speciality is casting ice and earth magic, as well as providing healing for others." },
		{ "paladin", text = "Paladins are well-trained distance fighters and can cast holy magic. You will usually see them wearing bows or crossbows." },
		{ "sorcerer", text = "Sorcerers are elemental magicians. They have mastered fire, energy and death magic." },
		{ "shop", text = "You can buy and sell goods from merchants. To do so, simply talk to them and ask them for a {trade}. They will gladly show you their offers and also the things they buy from you." },
		{ "equip", text = "You can buy equipment from the {merchants} in this village once you earned some {gold}. Some {monsters} also carry equipment pieces with them." },
		{ "shovel", text = "Shovels are very useful. There may be a hidden entrance under a loose pile of stone and without a shovel, how would you know?" },
		{ "rope", text = "Never go adventuring without a rope! If you don't have one when you fall through a hole in the ground, you won't be able to leave without a rope." },
		{ "weapon", text = "To defend yourself against enemies, you will need a weapon. You can purchase weapons at {Obi}'s shop." },
		{ "food", text = "Food is very important for your health. If you are hurt in a fight with a {monster}, select 'Use' on food such as cheese, ham or meat to eat it. This will slowly refill your health." },
		{ "premium", text = "As a premium adventurer, you are an official tax payer and thus privileged in many ways. For example, you can travel by {ship} and get better deals from {merchants}." },
		{
			"ship",
			text = {
				"Ships are a comfortable way of travelling to distant cities. At any harbour, you can board the ship and ask its captain where he sails to.",
				"Travelling by ship will cost you some gold, though, so be sure to have money with you.",
			},
		},
		{ "potion", text = "Potions will come in handy once you are in a fight deep in a dungeon. If you aren't in immediate danger, you can simply eat {food} to regain health, though." },
		{ "academy", text = "The academy is just north of here. You can learn helpful things there from {Seymour}, if you wish to!" },
		{ "king", text = "Well, King Tibianus of course. The island of {Rookgaard} belongs to his kingdom." },
		{ "rookgaard", text = "The {gods} have chosen this isle as the point of arrival for newborn souls. The {citizens} will help you if you ask them." },
		{ "god", text = "They created {Tibia} and all life on it. Visit our {academy} and learn about them." },
		{ "monster", text = "Monsters are a constant threat to this village. You would tremendously help us by fighting them, starting with {rats} in the {sewers}, then turning to {spiders} or {wolves}." },
		{ "merchant", text = "You can buy and sell goods from merchants. To do so, simply talk to them and ask them for a {trade}. They will gladly show you their offers and also the things they buy from you." },
		{ "sewer", text = "The sewers are right below this village. North of this temple, you find a sewer grate which leads down, but there are also many small huts in the village which are connected to the sewers." },
		{ "buy", also = { "sell" }, text = "I'm sorry, but I'm not interested in worldly goods. If you want to buy or sell something, you should ask a local merchant for a trade." },
		{ "shield", also = { "armor" }, text = "To defend yourself against enemies, you will need armor and shields. You can purchase both at {Dixi}'s shop." },
		{ "money", also = { "gold" }, text = "You can earn a fair amount of gold by fighting {monsters} and picking up the things they carry. Many {citizens} are buying some of that loot, simply ask around." },
		{ "quest", also = { "mission" }, text = "Oh, I can handle my tasks myself, thank you. If you are looking for something to do, you should listen to the local {citizens} and ask them for {quests}. You could also help us fight {monsters}." },
		{ "wolf", also = { "wolves" }, text = "Wolves can only be found outside of the village. If you want to know where their dens are, best talk to {Dallheim} or {Zerbrus} at the bridges." },
		{ "adventure", also = { "explore" }, text = "I can see a bright future for you... you will soon embark on a very big adventure and explore the world of {Tibia} - maybe even influence history!" },
		{ "heal", text = "You are burning. Let me quench those flames.", cures = "fire", effect = "green magic", heals_to = 65 },
		{
			"heal",
			text = "You are poisoned. I will help you.",
			when = function(player)
				return player:getCondition(CONDITION_POISON)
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
			text = "Let me heal your wounds.",
			when = function(player)
				return player:getHealth() < 185 and player:getHealth() < player:getBaseMaxHealth()
			end,
			action = function(player)
				local health = player:getHealth()
				player:addHealth(185 - health)
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
			end,
		},
		{ "heal", text = "You aren't looking really bad, |PLAYERNAME|. I can only help in cases of real emergencies. Raise your health simply by eating {food}." },
		-- Names
		{ "obi", text = "Obi's {shop} is to the north-east of this humble temple. He sells {weapons}, and his granddaughter {Dixi} sells {armor} and {shields} upstairs." },
		{ "norma", text = "She recently opened a little bar north of this village." },
		{ "loui", text = "That's a sad story. He used to help me guard this temple, but for some reason he went out of his mind." },
		{ "santiago", text = "I absolutely appreciate what he's doing. He has helped me a lot since he took up the job of welcoming newcomers to this island." },
		{ "zirella", text = "That old lady hasn't had an easy life. Her son {Tom} completely abandoned her, but I have no idea why." },
		{ "al", "dee", text = "In Al Dee's shop you'll find important general equipment such as {ropes}, {shovels} and torches." },
		{ "amber", text = "Amber is such a lovely girl, and also a very experienced {explorer} and {adventurer}. It's always interesting to chat with her." },
		{ "billy", text = "He's a farmer, just like his cousin {Willie}. He doesn't talk to everybody, though." },
		{ "willie", text = "Willie is a farmer, just like his cousin {Billy}. His farm is located left of the temple. You can buy and sell {food} there." },
		{ "cipfried", text = "Yes? How can I {help} you?" },
		{ "dixi", text = "That's {Obi's} granddaughter. Her counter is just upstairs from Obi's shop. She helps him by selling {armor} and {shields}." },
		{ "hyacinth", text = "Hyacinth is a close friend of mine. He left the village many years ago to live in solitude. I think all this bustle here simply was too much for him." },
		{ "lee'delle", text = "Lee'Delle's shop is on the {premium} side of the village. You should visit her!" },
		{ "lily", text = "You must have passed the house of Lily on your way here. She sells {potions}. If you pick blueberries or find cookies, she'll buy them from you." },
		{ "oracle", text = "You can find the oracle on the top floor of the {academy}, just above {Seymour}. Go there when you are level 8 to find your {destiny}." },
		{ "paulie", text = "He is the {bank} clerk, making sure your {money} remains safe." },
		{ "seymour", text = "Seymour is a loyal follower of the {king} and a teacher in the {academy}." },
		{ "tom", text = "Tom is the main provider for leather armor in this village. You can sell fresh corpses or even minotaur leather to him." },
		{ "dallheim", also = { "zerbrus" }, text = "May the gods bless our loyal guardsmen! Day and night they stand watch on our bridges, ensuring that it is not passed by dangerous {monsters}!" },
	},
})

local function greetCallback(npc, creature)
	local playerId = creature:getId()
	local player = Player(creature)
	local health = player:getHealth()
	local lowHealth = health < 65
	local poisoned = player:getCondition(CONDITION_POISON)
	if lowHealth or poisoned then
		npcHandler:setMessage(MESSAGE_GREET, "Hello, |PLAYERNAME|! You are looking really bad. Let me heal your wounds. It's my job after all.")
		if lowHealth then
			player:addHealth(65 - health)
		end
		if poisoned then
			player:removeCondition(CONDITION_POISON)
		end
		player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
	else
		npcHandler:setMessage(MESSAGE_GREET, "Hello, |PLAYERNAME|! I'll {heal} you if you are injured or poisoned. Feel free to ask me for {help} or general {hints}.")
	end
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
