local npcHandler = npc("Lily", {
	job = "banker",
	outfit = { look = 138, head = 78, body = 101, legs = 86, feet = 115 },
	says = {
		"Are you injured or poisoned? Get your potions here! All natural, no artificial ingredients!",
		"Hey you, over there! Let's have a little chat, shall we?",
		"Oh, just in case you are looking for the marketplace and dungeons, just follow the path to the east.",
		"Anyone got some cookies for me?",
		"Do you need help? Just ask me about anything you'd like to know!",
		"I'm buying all of your blueberries for my famous blueberry juice!",
	},
	shop = {
		{ "antidote potion", buy = 50 },
		{ "blueberry", sell = 1 },
		{ "cookie", id = 130, sell = 1 },
		{ "empty potion flask", sell = 5 },
		{ "empty potion flask", id = 284, sell = 5 },
		{ "empty potion flask", id = 285, sell = 5 },
		{ "small health potion", buy = 20 },
		{ "vial", sell = 5 },
	},
	messages = {
		walkaway = "May Crunor bless you!",
		farewell = "Take care, |PLAYERNAME|.",
		trade = "Of course, just browse through my offers. If you buy a potion, don't forget that there's a {deposit} of 5 gold on the empty flask.",
	},
	answers = {
		-- The Rookie Guard Quest - Mission 04: Home-Brewed
		-- Mission 4: Start
		{
			"yes",
			also = { "mission" },
			text = {
				"That's great to hear! You see, I'm not the only potion brewer on Rookgaard. The hermit Hyacinth has his little alchemy lab outside the village. ...",
				"He's old and can't make his way into the village anymore, but needs some of the herbs that grow only around here. Could you please deliver a bag of herbs to Hyacinth?",
			},
			when = function(player)
				return player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission04) == 1
			end,
			yes = {
				text = {
					"Here you go, honey. I really appreciate your help. To find Hyacinth, leave the village to the north and go pretty much straight to the east. ...",
					"His little alchemy lab is on top of a mountain. I'll mark the ramp leading up on your map, here. Don't stray from the path! There are dangerous monsters roaming the island.",
				},
				action = function(player)
					player:setStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission04, 2)
					player:addItemEx(Game.createItem(12671, 1), true, CONST_SLOT_WHEREEVER)
					player:addMapMark({ x = 32091, y = 32178, z = 7 }, MAPMARK_GREENNORTH, "North Exit")
					player:addMapMark({ x = 32139, y = 32176, z = 7 }, MAPMARK_GREENNORTH, "To Hyacinth")
				end,
			},
			no = "Oh. Well, if you change your mind, let me know.",
		},
		-- Mission 4: Decline
		{
			"no",
			text = "Oh. In that case, maybe you're interested in a {trade} - I sell potions and buy a few other things.",
			reset = true,
			when = function(player)
				return player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission04) == 1
			end,
		},
		-- Mission 4: Confirm Delivered (Without)
		{
			"yes",
			text = "No, you haven't. If you're looking for the way to Hyacinth, just leave the village to the north and then go east. I've marked it on your map!",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission04) == 2
			end,
		},
		-- Mission 4: Confirm Not Delivered (Without)
		{
			"no",
			text = "Is something... wrong? You didn't lose the herbs, did you?",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission04) == 2
			end,
			yes = {
				text = "Well, at least you're honest. I can give you another sack, but only if you promise not to lose them this time. Okay?",
				yes = {
					text = {
						"Here you go, honey. I really appreciate your help. To find Hyacinth, leave the village to the north and go pretty much straight to the east. ...",
						"His little alchemy lab is on top of a mountain. I'll mark the ramp leading up on your map, here. Don't stray from the path! There are dangerous monsters roaming the island.",
					},
					reset = true,
					action = function(player)
						player:addItemEx(Game.createItem(12671, 1), true, CONST_SLOT_WHEREEVER)
					end,
				},
				no = "Oh. Well, if you change your mind, let me know.",
			},
			no = "Phew. That's a relief. Well, don't forget to deliver them to Hyacinth! They have to be fresh to create potions.",
		},
		{ "sell", text = "Just ask me for a {trade} to see what I buy from you. If you want to sell {blueberries}, ask me about them separately." },
		{ "stuff", also = { "wares", "offer", "buy" }, text = "Just ask me for a {trade} to see my offers. If you want to sell {blueberries}, ask me about them separately." },
		{ "help", also = { "information" }, text = "How can I help you? If you like to buy something, just ask me for a {trade}. We can also chat about {Tibia}. Or, I could give you general {hints} about the game." },
		{ "hint", run = StdModule.rookgaardHints },
		{ "equip", text = "You definitely need a good {weapon}, an {armor} and a {shield}. Also, you should never leave for a {dungeon} without {rope}, {shovel} and {torch}." },
		{ "how", "are", "you", text = "I'm in tune with myself and with nature. Thank you." },
		{ "job", text = "I'm a {druid}, bound to the spirit of nature. My {potions} will help you if you feel bad. I also buy {blueberries} and {cookies}. Just ask me for a {trade}." },
		{ "name", text = "My name is Lily, like the flower. It also stands for purity, just like my {potions} are!" },
		{ "time", text = "It's about |TIME|. But does it really matter? Don't rush yourself and enjoy all these little moments." },
		{ "bank", text = "It's wise to store most of your gold at the bank below the academy. It's safer that way." },
		{ "citizen", text = "If you tell me the name of a citizen, I'll tell you what I know about him or her." },
		{ "antidote", text = "Antidote potions will cure {poisoning}. They also have a lovely {blueberry} taste. You only need them when you get poisoned deep down in a dungeon, else just go to the {temple} for a free heal!" },
		{ "poisoning", text = "Some creatures like snakes or poison spiders can poison you. That will diminish your health over a certain amount of time, so be careful when dealing with those creatures!" },
		{ "druid", text = "Being a druid is a wonderful profession. You control the forces of nature and can heal others." },
		{ "shop", text = "There are many shops around here which are owned by local {citizens}." },
		{ "temple", text = "The temple is just to the right. You can get a healing for free there if you are badly injured or poisoned." },
		{ "tibia", text = "Tibia is our beautiful world, created by the gods. Being a {druid}, I'm a worshipper of {Crunor}." },
		{ "crunor", text = "Crunor is the great lord of trees and the creator of all plants. Despite what some people believe, he didn't create the {monsters}, though." },
		{ "food", text = "Oh, I'm sorry honey, I don't sell food. If you are hungry, visit one of the farmers {Billy} and {Willie}. I buy {blueberries} and {cookies}, though." },
		{
			"premium",
			text = {
				"If you purchase premium time for your account, this opens up a lot of possibilities. ...",
				"For example, you will be able to travel off the mainland, ride a mount and benefit from offline training as well as having more outfits and magic spells to choose from.",
			},
		},
		{ "potion", text = "I can offer you homemade {antidote} potions and small {health} potions. Ask me for a {trade} if you like to see them." },
		{ "health", text = "Health potions will heal you for about 75 hit points. It can't hurt to carry one with you, just in case." },
		{ "king", text = "I think Tibia would be a better place without authorities who lead others to war. Can't we just all live in peace?" },
		{ "academy", text = "The academy is the big stone building in the town centre. If you're ready to leave Rookgaard, go there to see the {oracle}." },
		{ "rookgaard", text = "Well, in this village and its surroundings you can {train} your skills until you are level 8. Then you should see the {oracle} and head to the {main} continent." },
		{ "train", text = "To train your skills, simply help us {fighting} monsters." },
		{ "fight", text = " If you want to fight monsters, you should get better {equipment} from the {merchants}. You should also talk to one of the bridge {guards} to find suitable monsters for you." },
		{ "merchant", text = "To view the offers of a merchant, simply talk to him or her and ask for a {trade}. They will gladly show you their offers and also the things they buy from you." },
		{ "main", text = "The main continent is huge! The gods of Tibia created everything from great seas, deep jungles and large deserts." },
		{ "monster", text = "Sadly, our little village of {Rookgaard} is invaded by monsters. From the {dungeons} they creep to the surface and attack the city. We always need adventurers helping us to {fight} them." },
		{ "weapon", text = "If you are looking for weapons, you should visit {Obi}'s shop east of here. Or, if you have a {premium} account, go to {Lee'Delle} for better offers." },
		{ "armor", text = "Armors? Best buy them at {Dixi}'s little counter, just upstairs from {Obi}'s shop. Or, if you have a {premium} account, go to {Lee'Delle} for better offers." },
		{ "shield", text = "Shields? Best buy them at {Dixi}'s little counter, just upstairs from {Obi}'s shop. Or, if you have a {premium} account, go to {Lee'Delle} for better offers." },
		{ "dungeon", text = "If you need information about the dungeons here, you should talk to one of the bridge {guards}. They will show you where to go." },
		{ "guard", text = "Our bridge guards are {Dallheim} and {Zerbrus}. You can find Dallheim if you follow the path to the right, then turn north at the {temple}." },
		{ "cookie", text = "Yum, cookies! If you have some for me, just ask me for a trade." },
		{ "money", also = { "gold" }, text = "Earn gold by fighting {monsters} and picking up what they carry. Sell it to {merchants} to make profit!" },
		{ "deposit", also = { "flask", "vial" }, text = "I will pay you 5 gold for every empty vial and potion flask. Just ask me for a {trade}." },
		{ "shovel", also = { "rope", "torch" }, text = "You best buy such equipment at {Al Dee}'s store in the North of the village. Or, if you have a {premium} account, go to {Lee'Delle} for better offers." },
		{
			"cooki",
			text = "Oh yes, I love cookies! Will you accept 1 gold for it?",
			answers = {
				{
					"yes",
					text = "Fine! Here's your gold.",
					reset = true,
					when = function(player)
						return player:getItemCount(3598) > 0
					end,
					action = function(player)
						player:removeItem(3598, 1)
						player:addMoney(1)
					end,
				},
				{ "yes", text = "Sorry, you do not have one.", reset = true },
				{ "", text = "Oh, what a pity.", reset = true },
			},
		},
		{
			"blueberry",
			also = { "blueberries", "berry" },
			text = "Oh, do you have blueberries for sale? I need them for my {antidote potion}. I give you 1 gold for 5 of them, yes?",
			answers = {
				{
					"yes",
					text = "Fine! Here's your gold.",
					reset = true,
					when = function(player)
						return player:getItemCount(3588) >= 5
					end,
					action = function(player)
						player:removeItem(3588, 5)
						player:addMoney(1)
					end,
				},
				{ "yes", text = "Oh, I'm sorry. I'm not buying less than 5 blueberries.", reset = true },
				{ "", text = "As you wish.", reset = true },
			},
		},
		-- Names
		{ "obi", text = "He sells {weapons}. His shop is east of here." },
		{ "norma", text = "I don't know what to think about all this new bar. {Rookgaard} needs a little peace!" },
		{ "loui", text = "He used to help me gather blueberries. Then, one day, he suddenly stopped comming here. They say he went a little out of his mind." },
		{ "santiago", text = "We tried everything to fight that cockroach plague in his cellar, but natural anti-bug potions simply won't help. I guess those roaches need to be fought with stronger weapons." },
		{ "zirella", text = "That poor old woman. I wish I could help her." },
		{ "al", "dee", text = "Best tool shop in town, if you ask me." },
		{ "amber", text = "I heard that she's recovering below the academy. She has been on an exciting expedition. I haven't talked to her yet, though." },
		{ "cipfried", text = "Visiting Cipfried in the {temple} is a good idea if you are injured or poisoned. He can heal you." },
		{ "dixi", text = "She's {Obi}'s granddaughter and deals with {armors} and {shields}, just upstairs from Obi's shop." },
		{ "hyacinth", text = "Hyacinth also sells small health potions. He lives outside the village, in a hidden place." },
		{ "lee'delle", text = "If you are a {premium} adventurer, you should check out {Lee'Delle's} shop. She lives in the western part of town, just across the bridge." },
		{ "lily", text = "Yes?" },
		{ "oracle", text = "You can find the oracle on the top floor of the {academy}, just above {Seymour}. Go there when you are level 8 to reach more areas of {Tibia}." },
		{ "paulie", text = "He takes care of the {bank}, keeping our money safe." },
		{ "seymour", text = "Seymour is a teacher running the {academy}. He has many important {information} about Tibia." },
		{ "tom", text = "He's the local tanner. You could try selling fresh corpses or leather to him." },
		{ "dallheim", also = { "zerbrus" }, text = "He is a great warrior. He can also tell you much about {monsters} and {dungeons} on this island." },
		{ "billy", also = { "willie" }, text = "He's a farmer and sells {food}. Food will help you regain health when you are injured. Many {monsters} also carry food with them." },
	},
})

local function greetCallback(npc, creature)
	local playerId = creature:getId()
	local player = Player(creature)
	-- Continue mission 4
	if player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission04) == 1 then
		npcHandler:setMessage(MESSAGE_GREET, "Oh hey, |PLAYERNAME|! Vascalir must have sent you to help me with a little {mission}, right?")
		-- Not finished mission 4
	elseif player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission04) == 2 then
		npcHandler:setMessage(MESSAGE_GREET, "Hello, |PLAYERNAME|! Back so soon? Have you delivered the herbs to Hyacinth?")
	else
		npcHandler:setMessage(MESSAGE_GREET, "Welcome, |PLAYERNAME|! You look a little stressed today. If you like to view my offers of potions, just ask me for a {trade}. In case you're looking for the marketplace and dungeons, just follow the path to the east!")
	end
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
