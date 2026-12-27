npc("Rahkem", {
	job = "banker",
	outfit = { look = 130, body = 77, legs = 87, feet = 116 },
	says = { "Please, not so loud, not so loud. Some of us are trying to rest in peace here." },
	answers = {
		-- Twist of Fate
		{
			"twist of fate",
			text = {
				"This is a special blessing I can bestow upon you once you have obtained at least one of the other blessings and which functions a bit differently. ...",
				"It only works when you're killed by other adventurers, which means that at least half of the damage leading to your death was caused by others, not by monsters or the environment. ...",
				"The {twist of fate} will not reduce the death penalty like the other blessings, but instead prevent you from losing your other blessings as well as the amulet of loss, should you wear one. It costs the same as the other blessings. ...",
				"Would you like to receive that protection for a sacrifice of |PVPBLESSCOST| gold, child?",
			},
			yes = { text = "So receive the protection of the twist of fate, pilgrim.", blesses = 6, cost = "|PVPBLESSCOST|" },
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
				return player:getStorageValue(Storage.Quest.U9_80.AdventurersGuild.FreeStone.Rahkem) ~= 1
			end,
			yes = {
				text = "Here you are. Take care.",
				reset = true,
				action = function(player)
					player:addItem(16277, 1)
					player:setStorageValue(Storage.Quest.U9_80.AdventurersGuild.FreeStone.Rahkem, 1)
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
		-- Wooden Stake
		{
			"stake",
			text = "I think you have forgotten to bring your stake, pilgrim.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) == 8 and player:getItemCount(5941) == 0
			end,
		},
		{
			"stake",
			text = "Yes, I was informed what to do. Are you prepared to receive my line of the prayer?",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) == 8
			end,
			yes = {
				text = "So receive my prayer: 'Let there be power and compassion'. Now, bring your stake to Brewster in Port Hope for the next line of the prayer. I will inform him what to do.",
				reset = true,
				action = function(player)
					player:setStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake, 9)
					player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
				end,
			},
			otherwise = "I will wait for you.",
		},
		{
			"stake",
			text = "You should visit Brewster in Port Hope now.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) == 9
			end,
		},
		{
			"stake",
			text = "You already received my line of the prayer.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) > 9
			end,
		},
		{ "stake", text = "A blessed stake? That is a strange request. Maybe Quentin knows more, he is one of the oldest monks after all." },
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
		{ teaches = "summon druid familiar", cost = 50000, premium = true },
		{ teaches = "nature's embrace", cost = 500000, premium = true },
		{ teaches = "restoration", cost = 500000, premium = true },
		{ teaches = "strong ice strike", cost = 6000, premium = true },
		{ teaches = "strong ice wave", cost = 7500, premium = true },
		{ teaches = "strong terra strike", cost = 6000, premium = true },
		{ teaches = "strong haste", cost = 1300, premium = true },
		{ "ultimate healing rune", teaches = "ultimate healing rune", cost = 1500 },
		{ teaches = "ultimate healing", cost = 1000 },
		{ teaches = "ultimate light", cost = 1600, premium = true },
		{ "intense healing rune", teaches = "intense healing rune", cost = 600 },
		{ teaches = "intense healing", cost = 350 },
		{ teaches = "light magic missile rune", cost = 500 },
		{ teaches = "heavy magic missile rune", cost = 1500 },
		{ "cure poison rune", teaches = "cure poison rune", cost = 600 },
		{ teaches = "cure bleeding", cost = 2500, premium = true },
		{ teaches = "cure burning", cost = 2000, premium = true },
		{ teaches = "cure electrification", cost = 1000, premium = true },
		{ teaches = "cure poison", cost = 150 },
		{ teaches = "cancel magic shield", cost = 450, premium = true },
		{ teaches = "energy wall rune", cost = 2500 },
		{ teaches = "energy field rune", cost = 700 },
		{ teaches = "energy strike", cost = 800 },
		{ teaches = "fire bomb rune", cost = 1500 },
		{ teaches = "fire wall rune", cost = 2000 },
		{ teaches = "fire field rune", cost = 500 },
		{ teaches = "flame strike", cost = 800 },
		{ teaches = "poison bomb rune", cost = 1000, premium = true },
		{ teaches = "poison wall rune", cost = 1600 },
		{ teaches = "poison field rune", cost = 300 },
		{ teaches = "stone shower rune", cost = 1100, premium = true },
		{ teaches = "soulfire rune", cost = 1800, premium = true },
		{ teaches = "stalagmite rune", cost = 1400 },
		{ teaches = "icicle rune", cost = 1700, premium = true },
		{ teaches = "avalanche rune", cost = 1200 },
		{ teaches = "explosion rune", cost = 1800 },
		{ teaches = "disintegrate rune", cost = 900 },
		{ teaches = "destroy field rune", cost = 700 },
		{ teaches = "Paralyse Rune", cost = 1900, premium = true },
		{ teaches = "animate dead rune", cost = 1200, premium = true, text = "Would you like to learn {animate dead} magic spell for 1200 gold?" },
		{ teaches = "chameleon rune", cost = 1300 },
		{ teaches = "Convince Creature Rune", cost = 800, text = "Would you like to learn {convince creature} magic spell for 800 gold?" },
		{ teaches = "creature illusion", cost = 1000 },
		{ teaches = "envenom", cost = 6000, premium = true },
		{ teaches = "food", cost = 300 },
		{ teaches = "great light", cost = 500 },
		{ teaches = "heal friend", cost = 800, premium = true },
		{ teaches = "ice strike", cost = 800 },
		{ teaches = "ice wave", cost = 850 },
		{ teaches = "Invisible", cost = 2000, premium = true },
		{ teaches = "mass healing", cost = 2200, premium = true },
		{ teaches = "physical strike", cost = 800 },
		{ teaches = "summon creature", cost = 2000 },
		{ teaches = "terra strike", cost = 800 },
		{ teaches = "terra wave", cost = 2500 },
		{ teaches = "apprentice's strike", cost = 0 },
		{ teaches = "chill out", cost = 0 },
		{ teaches = "find fiend", cost = 1000 },
		{ teaches = "find person", cost = 80 },
		{ teaches = "haste", cost = 600 },
		{ teaches = "levitate", cost = 500 },
		{ teaches = "light healing", cost = 0 },
		{ teaches = "light", cost = 0 },
		{ teaches = "magic patch", cost = 0 },
		{ teaches = "magic rope", cost = 200 },
		{ teaches = "magic shield", cost = 450, premium = true },
		{ teaches = "mud attack", cost = 0 },
		{ "spells", text = "I can teach you {attack} spells, {healing} spells, {support} spells and spells for {runes}. What kind of spell do you wish to learn? I can also tell you which spells are available at your {level}." },
		{ "attack", text = "My attack spells are: {Apprentice's Strike}, {Chill Out}, {Creature Illusion}, {Energy Strike}, {Envenom}, {Flame Strike}, {Ice Strike}, {Ice Wave}, {Mud Attack}, {Physical Strike}, {Strong Ice Strike}, {Strong Ice Wave}, {Strong Terra Strike}, {Terra Strike} and {Terra Wave}." },
		{ "healing", text = "My healing spells are: {Cure Bleeding}, {Cure Burning}, {Cure Electrification}, {Cure Poison}, {Heal Friend}, {Intense Healing}, {Light Healing}, {Magic Patch}, {Mass Healing}, {Nature's Embrace}, {Restoration} and {Ultimate Healing}." },
		{ "support", text = "My support spells are: {Animate Dead}, {Cancel Magic Shield}, {Convince Creature}, {Find Fiend}, {Find Person}, {Food}, {Great Light}, {Haste}, {Invisible}, {Levitate}, {Light}, {Magic Rope}, {Magic Shield}, {Strong Haste}, {Summon Creature}, {Summon Druid Familiar} and {Ultimate Light}." },
		{ "runes", text = "My rune spells are: {Avalanche} Rune, {Chameleon} Rune, {Cure Poison Rune}, {Destroy Field} Rune, {Disintegrate} Rune, {Energy Field} Rune, {Energy Wall} Rune, {Explosion} Rune, {Fire Bomb} Rune, {Fire Field} Rune, {Fire Wall} Rune, {Heavy Magic Missile} Rune, {Icicle} Rune, {Intense Healing Rune}, {Light Magic Missile} Rune, {Paralyse} Rune, {Poison Bomb} Rune, {Poison Field} Rune, {Poison Wall} Rune, {Soulfire} Rune, {Stalagmite} Rune, {Stone Shower} Rune and {Ultimate Healing Rune}." },
		{
			"level",
			text = "I have spells for level {1}, {8}, {9}, {10}, {12}, {13}, {14}, {15}, {16}, {17}, {18}, {20}, {21}, {22}, {23}, {24}, {25}, {26}, {27}, {28}, {29}, {30}, {31}, {33}, {35}, {36}, {38}, {40}, {41}, {45}, {50}, {54}, {70}, {80}, {200} and {300}.",
			answers = {
				{ "300", text = "For level 300 I have {Nature's Embrace} for 500000 gold and {Restoration} for 500000 gold." },
				{ "200", text = "For level 200 I have {Summon Druid Familiar} for 50000 gold." },
				{ "80", text = "For level 80 I have {Strong Ice Strike} for 6000 gold." },
				{ "70", text = "For level 70 I have {Strong Terra Strike} for 6000 gold." },
				{ "54", text = "For level 54 I have {Paralyse} Rune for 1900 gold." },
				{ "50", text = "For level 50 I have {Envenom} for 6000 gold." },
				{ "45", text = "For level 45 I have {Cure Bleeding} for 2500 gold." },
				{ "41", text = "For level 41 I have {Energy Wall} Rune for 2500 gold." },
				{ "40", text = "For level 40 I have {Strong Ice Wave} for 7500 gold." },
				{ "38", text = "For level 38 I have {Terra Wave} for 2500 gold." },
				{ "36", text = "For level 36 I have {Mass Healing} for 2200 gold." },
				{ "35", text = "For level 35 I have {Invisible} for 2000 gold." },
				{ "33", text = "For level 33 I have {Fire Wall} Rune for 2000 gold." },
				{ "31", text = "For level 31 I have {Explosion} Rune for 1800 gold." },
				{ "30", text = "For level 30 I have {Avalanche} Rune for 1200 gold, {Cure Burning} for 2000 gold and {Ultimate Healing} for 1000 gold." },
				{ "29", text = "For level 29 I have {Poison Wall} Rune for 1600 gold." },
				{ "28", text = "For level 28 I have {Icicle} Rune for 1700 gold and {Stone Shower} Rune for 1100 gold." },
				{ "27", text = "For level 27 I have {Animate Dead} for 1200 gold, {Chameleon} Rune for 1300 gold, {Fire Bomb} Rune for 1500 gold and {Soulfire} Rune for 1800 gold." },
				{ "26", text = "For level 26 I have {Ultimate Light} for 1600 gold." },
				{ "25", text = "For level 25 I have {Find Fiend} for 1000 gold, {Heavy Magic Missile} Rune for 1500 gold, {Poison Bomb} Rune for 1000 gold and {Summon Creature} for 2000 gold." },
				{ "24", text = "For level 24 I have {Stalagmite} Rune for 1400 gold and {Ultimate Healing Rune} for 1500 gold." },
				{ "23", text = "For level 23 I have {Creature Illusion} for 1000 gold." },
				{ "22", text = "For level 22 I have {Cure Electrification} for 1000 gold." },
				{ "21", text = "For level 21 I have {Disintegrate} Rune for 900 gold." },
				{ "20", text = "For level 20 I have {Intense Healing} for 350 gold and {Strong Haste} for 1300 gold." },
				{ "18", text = "For level 18 I have {Energy Field} Rune for 700 gold, {Heal Friend} for 800 gold and {Ice Wave} for 850 gold." },
				{ "17", text = "For level 17 I have {Destroy Field} Rune for 700 gold." },
				{ "16", text = "For level 16 I have {Convince Creature} for 800 gold and {Physical Strike} for 800 gold." },
				{ "15", text = "For level 15 I have {Cure Poison Rune} for 600 gold, {Fire Field} Rune for 500 gold, {Ice Strike} for 800 gold, {Intense Healing Rune} for 600 gold and {Light Magic Missile} Rune for 500 gold." },
				{ "14", text = "For level 14 I have {Cancel Magic Shield} for 450 gold, {Flame Strike} for 800 gold, {Food} for 300 gold, {Haste} for 600 gold, {Magic Shield} for 450 gold and {Poison Field} Rune for 300 gold." },
				{ "13", text = "For level 13 I have {Great Light} for 500 gold and {Terra Strike} for 800 gold." },
				{ "12", text = "For level 12 I have {Energy Strike} for 800 gold and {Levitate} for 500 gold." },
				{ "10", text = "For level 10 I have {Cure Poison} for 150 gold." },
				{ "9", text = "For level 9 I have {Magic Rope} for 200 gold." },
				{ "8", text = "For level 8 I have {Apprentice's Strike} for free, {Find Person} for 80 gold, {Light} for free and {Light Healing} for free." },
				{ "1", text = "For level 1 I have {Chill Out} for free, {Magic Patch} for free and {Mud Attack} for free." },
			},
		},
	},
})
