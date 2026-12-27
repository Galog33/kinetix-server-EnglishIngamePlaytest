npc("Norf", {
	outfit = { look = 57 },
	messages = {
		greet = "Welcome, pilgrim. How may I {help} you? Are you in need of {healing}?",
	},
	answers = {
		-- Spiritual Shielding
		{
			"spiritual",
			also = { "shield" },
			text = "Here in the whiteflower temple you may receive the blessing of spiritual shielding. But we must ask of you to sacrifice |BLESSCOST| gold. Are you still interested?",
			yes = { text = "So receive the shielding of your spirit, pilgrim.", blesses = 5, cost = "|BLESSCOST|" },
			otherwise = "Fine. You are free to decline my offer.",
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
		{ "embrace", text = "The druids north of Carlin will provide you with the embrace of Tibia." },
		{ "suns", also = { "fire" }, text = "You can ask for the blessing of the two suns in the suntower near Ab'Dendriel." },
		{ "phoenix", also = { "spark" }, text = "The spark of the phoenix is given by the dwarven priests of earth and fire in Kazordoon." },
		{ "solitude", also = { "wisdom" }, text = "Talk to the hermit Eremo on the isle of Cormaya about this blessing." },
		-- Dialogue keywords the NPC answers on the official server
		{ "sacred places", text = "Just ask in which of the five blessings you are interested in." },
		{ "enhanced", text = "It is said that one enhanced blessing, the 'heart of the mountain', has been lost in the icy wastes of Svargrond. Find a nomad far to the west of these barren lands, hiding in the cold there, slightly above ground. ... It is also said that a mysterious djinn, bound to an existence of slavery, lies buried somewhere beneath the northern Tiquanda jungle. I cannot confirm whether this tale is true but if you find him, you shall also find the 'blood of the mountain'." },
		{ "pilgrim", text = "I am here to provide one of the five blessings." },
		{ "ashes", text = "Whenever you receive a lethal wound, your vital force is damaged and there is a chance that you lose some of your equipment. With every single of the five blessings you have, this damage and chance of loss will be reduced." },
		{ "name", text = "My name is Norf." },
		{ "job", text = "I am here to provide one of the five blessings." },
	},
})
