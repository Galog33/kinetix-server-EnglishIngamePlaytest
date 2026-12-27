npc("Tibra", {
	job = "trader",
	outfit = { look = 138, head = 41, body = 92, legs = 90, feet = 95 },
	messages = {
		greet = "Welcome in the name of the gods, pilgrim |PLAYERNAME|!",
		farewell = "Good bye, |PLAYERNAME|. May the gods be with you to guard and guide you, my child!",
	},
	answers = {
		-- Wooden Stake
		{
			"stake",
			text = "I think you have forgotten to bring your stake, my child.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) == 2 and player:getItemCount(5941) == 0
			end,
		},
		{
			"stake",
			text = "Yes, I was informed what to do. Are you prepared to receive my line of the prayer?",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) == 2
			end,
			yes = {
				text = "So receive my prayer: 'Hope may fill your heart - doubt shall be banned'. Now, bring your stake to Maealil in the elven settlement for the next line of the prayer. I will inform him what to do.",
				reset = true,
				action = function(player)
					player:setStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake, 3)
					player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
				end,
			},
			otherwise = "I will wait for you.",
		},
		{
			"stake",
			text = "You should visit Maealil in the elven settlement now, my child.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) == 3
			end,
		},
		{
			"stake",
			text = "You already received my line of the prayer, dear child.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) > 3
			end,
		},
		{ "stake", text = "A blessed stake? That is a strange request, my child. Maybe Quentin knows more, he is one of the oldest monks after all." },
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
		{ "job", text = "I am a priest of the great pantheon." },
		{ "life", text = "The teachings of Crunor tell us to honor life and not to harm it." },
		{ "mission", text = "It is my mission to bring the teachings of the gods to everyone." },
		{ "quest", text = "It is my mission to bring the teachings of the gods to everyone." },
		{ "name", text = "My name is Tibra. Your soul tells me that you are |PLAYERNAME|." },
		{ "queen", text = "Queen Eloise is wise to listen to the proposals of the druidic followers of Crunor." },
		{ "sell", text = "The grace of the gods must be earned, it cannot be bought!" },
		{ "tibia", text = "The world of Tibia is the creation of the gods." },
		{ "time", text = "Now, it is |TIME|." },
		{ "crypt", text = "There's something strange in its neighbourhood. But whom we gonna call for help if not the gods?" },
		{ "monsters", text = "Remind: Not everything you call monster is evil to the core!" },
		{ "excalibug", text = "The mythical blade was hidden in ancient times. Its said that powerful wards protect it." },
		{ "ferumbras", text = "The fallen one should be mourned, not feared." },
		{ "lugri", text = "Only a man can fall as low as he did. His soul rotted away already." },
		{ "gods", text = "The gods of good guard us and guide us, the gods of evil want to destroy us and steal our souls!" },
		{ "gods of good", text = "The gods we call the good ones are Fardos, Uman, the Elements, Suon, Crunor, Nornur, Bastesh, Kirok, Toth, and Banor." },
		{ "fardos", text = "Fardos is the creator. The great obsever. He is our caretaker." },
		{ "uman", text = "Uman is the positive aspect of magic. He brings us the secrets of the arcane arts." },
		{ "air", text = "Air is one of the primal elemental forces, sometimes worshipped by tribal shamans." },
		{ "fire", text = "Fire is one of the primal elemental forces, sometimes worshipped by tribal shamans." },
		{ "sula", text = "Sula is the essence of the elemental power of water." },
		{ "suon", text = "Suon is the lifebringing sun. He observes the creation with love." },
		{ "crunor", text = "Crunor, the great tree, is the father of all plantlife. He is a prominent god for many druids." },
		{ "nornur", text = "Nornur is the mysterious god of fate. Who knows if he is its creator or just a chronist?" },
		{ "bastesh", text = "Bastesh, the deep one, is the goddess of the sea and its creatures." },
		{ "kirok", text = "Kirok, the mad one, is the god of scientists and jesters." },
		{ "toth", text = "Toth, Lord of Death, is the keeper of the souls, the guardian of the afterlife." },
		{ "banor", text = "Banor, the heavenly warrior, is the patron of all fighters against evil. He is the gift of the gods to inspire humanity." },
		{ "evil", text = "The gods we call the evil ones are Zathroth, Fafnar, Brog, Urgith, and the Archdemons!" },
		{ "zathroth", text = "Zathroth is the destructive aspect of magic. He is the deciver and the thief of souls." },
		{ "fafnar", text = "Fafnar is the scorching sun. She observes the creation with hate and jealousy." },
		{ "brog", text = "Brog, the raging one, is the great destroyer. The berserk of darkness." },
		{ "urgith", text = "The bonemaster Urgith is the lord of the undead and keeper of the damned souls." },
		{ "archdemons", text = "The demons are followers of Zathroth. The cruelest are known as the ruthless seven." },
		{ "ruthless seven", text = "I don't want to talk about that subject!" },
	},
})
