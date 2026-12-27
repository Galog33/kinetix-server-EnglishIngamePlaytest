local npcHandler = npc("Brewster", {
	job = "banker",
	outfit = { look = 128, head = 57, body = 131, legs = 132, feet = 114 },
	messages = {
		greet = "Welcome, young |PLAYERNAME|! If you are heavily wounded or poisoned, I can {heal} you for free.",
		walkaway = "Remember: If you are heavily wounded or poisoned, I can heal you for free.",
		farewell = "May the gods bless you, |PLAYERNAME|!",
	},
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
				return player:getStorageValue(Storage.Quest.U9_80.AdventurersGuild.FreeStone.Brewster) ~= 1
			end,
			yes = {
				text = "Here you are. Take care.",
				reset = true,
				action = function(player)
					player:addItem(16277, 1)
					player:setStorageValue(Storage.Quest.U9_80.AdventurersGuild.FreeStone.Brewster, 1)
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
		-- Wooden Stake
		{
			"stake",
			text = "I think you have forgotten to bring your stake, pilgrim.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) == 9 and player:getItemCount(5941) == 0
			end,
		},
		{
			"stake",
			text = "Yes, I have been informed and haven't yet drunk enough to forget, so you can count yourself lucky. Are you prepared to <hicks> receive my line of the prayer?",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) == 9
			end,
			yes = {
				text = "So receive my prayer: 'Your hand shall be guided - your feet shall walk in <hicks> harmony'. Now, take your stake to Tyrias in <hicks> Liberty Bay for the next line of the prayer. I shall let him know what he is to do.",
				reset = true,
				action = function(player)
					player:setStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake, 10)
					player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
				end,
			},
			otherwise = "I'll wait for you.",
		},
		{
			"stake",
			text = "You should visit Tyrias in Liberty Bay now.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) == 10
			end,
		},
		{
			"stake",
			text = "You have already received my line of the prayer. Don't make me do more work than necessary!",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) > 10
			end,
		},
		{ "stake", text = "A blessed stake? That's a <hicks> strange request. Maybe Quentin knows more, he is one of the oldest monks after all." },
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

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "cough syrup") then
		npcHandler:say("The only person who might have some cough syrup is this druid Ustan. You find him in the tavern. Hmmm the tavern ... <hicks>", npc, creature)
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
