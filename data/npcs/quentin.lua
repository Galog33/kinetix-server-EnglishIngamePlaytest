npc("Quentin", {
	outfit = { look = 57 },
	messages = {
		greet = "Welcome, young |PLAYERNAME|! If you are heavily wounded or poisoned, I can {heal} you for free or you want the {adventurer stone}?",
		walkaway = "Remember: If you are heavily wounded or poisoned, I can heal you for free.",
		farewell = "May the gods bless you, |PLAYERNAME|!",
	},
	answers = {
		-- Wooden Stake Quest
		{
			"stake",
			text = {
				"A blessed stake to defeat evil spirits? I do know an old prayer which is said to grant sacred power and to be able to bind this power to someone, or something. ...",
				"However, this prayer needs the combined energy of ten priests. Each of them has to say one line of the prayer. ...",
				"I could start with the prayer, but since the next priest has to be in a different location, you probably will have to travel a lot. ...",
				"Is this stake really important enough to you so that you are willing to take this burden?",
			},
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) == -1
			end,
			yes = {
				text = "Alright, I guess you need a stake first. Maybe Gamon can help you, the leg of a chair or something could just do. Try asking him for a stake, and if you have one, bring it back to me.",
				reset = true,
				goodbye = true,
				action = function(player)
					player:setStorageValue(Storage.Quest.U7_8.FriendsAndTraders.DefaultStart, 1)
					player:setStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake, 1)
				end,
			},
		},
		-- First prayer
		{
			"stake",
			text = "I guess you couldn't convince Gamon to give you a stake, eh?",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) == 1 and player:getItemCount(5941) == 0
			end,
		},
		{
			"stake",
			text = "Ah, I see you brought a stake with you. Are you ready to receive my line of the prayer then?",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) == 1
			end,
			yes = {
				text = "So receive my prayer: 'Light shall be near - and darkness afar'. Now, bring your stake to Tibra in the Carlin church for the next line of the prayer. I will inform her what to do.",
				reset = true,
				action = function(player)
					player:setStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake, 2)
					player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
				end,
			},
			otherwise = "I will wait for you.",
		},
		{
			"stake",
			text = "You should visit Tibra in the Carlin church now.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) == 2
			end,
		},
		{ "stake", text = "You already received my line of the prayer." },
		-- Twist of Fate
		{
			"twist of fate",
			text = {
				"This is a special blessing I can bestow upon you once you have obtained at least one of the other blessings and which functions a bit differently. ...",
				"It only works when you're killed by other adventurers, which means that at least half of the damage leading to your death was caused by others, not by monsters or the environment. ...",
				"The {twist of fate} will not reduce the death penalty like the other blessings, but instead prevent you from losing your other blessings as well as the amulet of loss, should you wear one. It costs the same as the other blessings. ...",
				"Would you like to receive that protection for a sacrifice of |PVPBLESSCOST| gold, child?",
			},
			yes = { text = "So receive the protection of the twist of fate, pilgrim.", blesses = 1, cost = "|PVPBLESSCOST|" },
			otherwise = "Fine. You are free to decline my offer.",
		},
		-- Adventurer Stone
		{
			"adventurer stone",
			text = "Keep your adventurer's stone well.",
			when = function(player)
				return player:getItemById(16277, true)
			end,
		},
		{
			"adventurer stone",
			text = "Ah, you want to replace your adventurer's stone for free?",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U9_80.AdventurersGuild.FreeStone.Quentin) ~= 1
			end,
			yes = {
				text = "Here you are. Take care.",
				reset = true,
				action = function(player)
					player:addItem(16277, 1)
					player:setStorageValue(Storage.Quest.U9_80.AdventurersGuild.FreeStone.Quentin, 1)
				end,
			},
			otherwise = "No problem.",
		},
		{
			"adventurer stone",
			text = "Ah, you want to replace your adventurer's stone for 30 gold?",
			answers = {
				{
					"yes",
					text = "Here you are. Take care.",
					reset = true,
					when = function(player)
						return player:getMoney() + player:getBankBalance() >= 30
					end,
					action = function(player)
						if player:removeMoneyBank(30) then
							player:addItem(16277, 1)
						end
					end,
				},
				{ "yes", text = "Sorry, you don't have enough money.", reset = true },
				{ "", text = "No problem.", reset = true },
			},
		},
		-- Healing
		{ "heal", text = "You are burning. Let me quench those flames.", cures = "fire", effect = "green magic" },
		{ "heal", text = "You are poisoned. Let me soothe your pain.", cures = "poison", effect = "red magic" },
		{ "heal", text = "You are electrified, my child. Let me help you to stop trembling.", cures = "energy", effect = "green magic" },
		{
			"heal",
			text = "You are hurt, my child. I will heal your wounds.",
			when = function(player)
				return player:getHealth() < 40
			end,
			action = function(player)
				local health = player:getHealth()
				if health < 40 then
					player:addHealth(40 - health)
				end
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
			end,
		},
		{ "heal", text = "You aren't looking that bad. Sorry, I can't help you. But if you are looking for additional protection you should go on the {pilgrimage} of ashes or get the protection of the {twist of fate} here." },
		{ "pilgrimage", text = "Whenever you receive a lethal wound, your vital force is damaged and there is a chance that you lose some of your equipment. With every single of the five {blessings} you have, this damage and chance of loss will be reduced." },
		{ "blessings", text = "There are five blessings available in five sacred places: the {spiritual} shielding, the spark of the {phoenix}, the {embrace} of Tibia, the fire of the {suns} and the wisdom of {solitude}. Additionally, you can receive the {twist of fate} here." },
		{
			"spiritual",
			also = { "shield" },
			text = "I see you received the spiritual shielding in the whiteflower temple south of Thais.",
			when = function(player)
				return player:hasBlessing(1)
			end,
		},
		{
			"embrace",
			text = "I can sense that the druids north of Carlin have provided you with the Embrace of Tibia.",
			when = function(player)
				return player:hasBlessing(2)
			end,
		},
		{
			"suns",
			also = { "fire" },
			text = "I can see you received the blessing of the two suns in the suntower near Ab'Dendriel.",
			when = function(player)
				return player:hasBlessing(3)
			end,
		},
		{
			"phoenix",
			also = { "spark" },
			text = "I can sense that the spark of the phoenix already was given to you by the dwarven priests of earth and fire in Kazordoon.",
			when = function(player)
				return player:hasBlessing(4)
			end,
		},
		{
			"solitude",
			also = { "wisdom" },
			text = "I can sense you already talked to the hermit Eremo on the isle of Cormaya and received this blessing.",
			when = function(player)
				return player:hasBlessing(5)
			end,
		},
		{ "spiritual", also = { "shield" }, text = "You can ask for the blessing of spiritual shielding in the whiteflower temple south of Thais." },
		{ "embrace", text = "The druids north of Carlin will provide you with the embrace of Tibia." },
		{ "suns", also = { "fire" }, text = "You can ask for the blessing of the two suns in the suntower near Ab'Dendriel." },
		{ "phoenix", also = { "spark" }, text = "The spark of the phoenix is given by the dwarven priests of earth and fire in Kazordoon." },
		{ "solitude", also = { "wisdom" }, text = "Talk to the hermit Eremo on the isle of Cormaya about this blessing." },
		-- Dialogue keywords the NPC answers on the official server
		{ "harkath bloodblade", text = "A hard man but his heart is in the right place." },
		{ "ferumbras", text = "Hush! Do not mention the Evil One in these walls." },
		{ "excalibug", text = "Legends tell us that that Excalibug is a gift of the gods. Banor used in his battles. They say it was passed on to one of his followers." },
		{ "equipment", text = "First you should buy a bag or backpack. That way your hands will be free to hold a weapon and a shield." },
		{ "tibianus", text = "Our king resides in the castle to the west." },
		{ "mcronald", text = "The McRonalds run the local farm." },
		{ "eclesius", text = "I hope I won't become that forgetful when I'm old. But he is a good man, although I don't know him very well." },
		{ "general", text = "Harkath Bloodblade is his name." },
		{ "plants", text = "Just walk around, you will see grass, trees, and bushes." },
		{ "people", text = "I am a simple monk. I just know Sam, Frodo, and Gorn. They all live in the main street to the north." },
		{ "muriel", text = "Muriel is a famous sorcerer. He is the keeper of arcane secrets that are known only to few mortals." },
		{ "gregor", text = "The leader of the Knights' guild is a man of few words." },
		{ "marvik", text = "I admire the healing skills of Marvik." },
		{ "baxter", text = "He is the guard of the royal castle." },
		{ "oswald", text = "This man is spreading horrible rumours all the time." },
		{ "donald", text = "The McRonalds run the local farm." },
		{ "sherry", text = "The McRonalds run the local farm." },
		{ "spider", text = "There are spiders' nests beyond our city near Gorn's shop and at the McRonalds' farm in the east." },
		{ "tibia", text = "That is where we are. The world of Tibia. Admire its beauty." },
		{ "frodo", text = "He is the owner of Frodo's Hut, the tavern north of this temple." },
		{ "elane", text = "She is the leader of the local Paladins' guild." },
		{ "lynda", text = "She is a highly competent priest." },
		{ "lugri", text = "Please do not mention the fallen one." },
		{ "money", text = "If you need money you should slay monsters and take their gold. Look for spiders and rats." },
		{ "sewer", text = "You can enter the sewers thorugh a sewer grate. But watch out. There are many rats. And don't forget to bring a torch." },
		{ "fight", text = "Take a weapon into your hand and select a target. If you are wounded you should eat some food to heal your wounds." },
		{ "name", text = "My name is Quentin." },
		{ "news", text = "Sorry, I know nothing new. Please ask Frodo about that topic." },
		{ "life", text = "On Tibia there are many forms of life. There are plants and people and monsters." },
		{ "king", text = "Our king resides in the castle to the west." },
		{ "army", text = "I don't know much about the Tibian army. Ask general Harkath Bloodblade about that." },
		{ "gorn", text = "He is selling equipment. If you still have no backpack you should go and ask him for one." },
		{ "bozo", text = "He is the king's jester, but he believes himself to be the king of fools." },
		{ "gold", text = "If you need money you should slay monsters and take their gold. Look for spiders and rats." },
		{ "slay", text = "Take a weapon into your hand and select a target. If you are wounded you should eat some food to heal your wounds." },
		{ "food", text = "If you would like to heal your wounds you should eat some food. Frodo sells excellent meals. But if you are very weak you can also come to me. I will heal you." },
		{ "job", text = "Job? I have no job. I just live for the gods of Tibia." },
		{ "god", text = "They created Tibia and all life on it." },
		{ "sam", text = "He is our blacksmith. He sells weapons and armour." },
		{ "rat", text = "There are sewers underneath the city. They say these sewers are brimming with rats." },
		{ "eat", text = "If you would like to heal your wounds you should eat some food. Frodo sells excellent meals. But if you are very weak you can also come to me. I will heal you." },
	},
})
