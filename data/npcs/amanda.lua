local Questline = Storage.Quest.U8_1.RestInHallowedGround.Questline
local function at_step(step)
	return function(player)
		return player:getStorageValue(Questline) == step
	end
end

npc("Amanda", {
	job = "banker",
	outfit = { look = 138, head = 96, body = 95, feet = 114 },
	messages = {
		greet = "Welcome, young |PLAYERNAME|! If you are heavily wounded or poisoned, I can {heal} you for free.",
		walkaway = "Remember: If you are heavily wounded or poisoned, I can heal you for free.",
		farewell = "May the gods bless you, |PLAYERNAME|!",
	},
	answers = {
		-- Mission (Tibia Tales: Rest In Hallowed Ground)
		{
			"mission",
			text = "Well, I would do it myself but I can't leave town for a longer time. Would you be so kind to bring me a vial of holy water from the White Raven Monastery?",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U8_1.RestInHallowedGround.Questline) == -1
			end,
			yes = {
				text = "I thank you a lot in advance. The power of the holy water from the White Raven Monastery is legendary. For my task it is indispensable. We talk about that when you get back.",
				reset = true,
				action = function(player)
					player:setStorageValue(Storage.Quest.U8_1.RestInHallowedGround.Questline, 1)
				end,
			},
			otherwise = "It's your decision. I will ask the next believing mind that visits the temple of Banor's blood.",
		},
		{ "mission", text = "First of all, you have to find a way to enter the Isle of the Kings and get some holy water from the White Raven Monastery.", when = at_step(1) },
		{
			"mission",
			text = "Have you heard about the unholy graveyard north of Edron? Go there and spill some holy water on every grave. Once you are done, come back to me.",
			when = at_step(2),
			action = function(player)
				player:setStorageValue(Questline, 3)
			end,
		},
		{ "mission", text = "I feel that the spirits have not come to a rest yet. There must still be some graves left to sanctify.", when = at_step(3) },
		{
			"mission",
			text = "I appreciate your help. May Banor be always on your side. Here, your reward is this package which contains five mana and five health potions.",
			when = at_step(4),
			action = function(player)
				player:setStorageValue(Questline, 5)
				player:addItem(268, 5)
				player:addItem(266, 5)
			end,
		},
		{ "mission", text = "Your mission here on Tibia is to be polite and friendly. The gods will reward you, I promise!" },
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
				return player:getStorageValue(Storage.Quest.U9_80.AdventurersGuild.FreeStone.Amanda) ~= 1
			end,
			yes = {
				text = "Here you are. Take care.",
				reset = true,
				action = function(player)
					player:addItem(16277, 1)
					player:setStorageValue(Storage.Quest.U9_80.AdventurersGuild.FreeStone.Amanda, 1)
				end,
			},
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
		-- Wooden Stake
		{
			"stake",
			text = "I think you have forgotten to bring your stake, my child.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) == 6 and player:getItemCount(5941) == 0
			end,
		},
		{
			"stake",
			text = "Yes, I was informed what to do. Are you prepared to receive my line of the prayer?",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) == 6
			end,
			yes = {
				text = "So receive my prayer: 'Wicked curses shall be broken'. Now, bring your stake to Kasmir in Darashia for the next line of the prayer. I will inform him what to do.",
				reset = true,
				action = function(player)
					player:setStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake, 7)
					player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
				end,
			},
			otherwise = "I'll wait for you.",
		},
		{
			"stake",
			text = "You should visit Kasmir in Darashia now, my child.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) == 7
			end,
		},
		{
			"stake",
			text = "You already received my line of the prayer.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) > 7
			end,
		},
		{ "stake", text = "A blessed stake? That's a strange request. Maybe Quentin knows more, he is one of the oldest monks after all." },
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
	},
})
