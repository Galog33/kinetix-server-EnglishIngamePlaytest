local config = {
	[1] = "Ashari, |PLAYERNAME|. How... nice to see a human taking interest in a beautiful art such as music.",
	[2] = "Ashari, |PLAYERNAME|... that sound was.. interesting.",
	[3] = "Ashari, |PLAYERNAME|. You've made some... progress playing the lyre, haven't you..? I want to believe you have.",
	[4] = "|PLAYERNAME|. My regular visitor. I certainly... appreciate your efforts to entertain me, but let me assure you, I'm quite comfortable up here by myself. Alone. In silence.",
	[5] = "Ashari, |PLAYERNAME|. I'm starting to feel a little sorry... for your lyre. Being forced to produce such noise must be a tragic fate.",
	[6] = "|PLAYERNAME|! You're driving me insane! I beg you, take your lyre away from this sacred and peaceful place.",
	[7] = "|PLAYERNAME|! My ears! I'd prefer listening to drunken dwarves rambling all day to the sound of your lyre! Please, at least get it tuned. Here, you can have this elvish diapason.",
}

local npcHandler = npc("Edala", {
	job = "trader",
	outfit = { look = 63 },
	messages = {
		walkaway = "Asha Thrazi, |PLAYERNAME|!",
		farewell = "Asha Thrazi, |PLAYERNAME|!",
	},
	answers = {
		-- Fire of the Suns
		{
			"suns",
			also = { "fire" },
			text = "Would you like to receive that protection for a sacrifice of |BLESSCOST| gold, child?",
			yes = { text = "So receive the fire of the suns, pilgrim.", blesses = 4, cost = "|BLESSCOST|" },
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
		{ "phoenix", also = { "spark" }, text = "The spark of the phoenix is given by the dwarven priests of earth and fire in Kazordoon." },
		{ "solitude", also = { "wisdom" }, text = "Talk to the hermit Eremo on the isle of Cormaya about this blessing." },
		-- Greeting message
		{ "ashari", text = "Greetings, |PLAYERNAME|.", greets = true },
		--Farewell message
		{ "asgha thrazi", text = "Asha Thrazi, |PLAYERNAME|.", parts = true },
	},
})

local function greetCallback(npc, creature)
	local playerId = creature:getId()
	local player = Player(creature)
	local lyreProgress = player:getStorageValue(Storage.Diapason.Lyre)
	local greetMessage = config[lyreProgress]
	if greetMessage and player:getStorageValue(Storage.Diapason.Edala) == 1 and player:getStorageValue(Storage.Diapason.EdalaTimer) < os.time() then
		player:setStorageValue(Storage.Diapason.Edala, 0)
		player:setStorageValue(Storage.Diapason.EdalaTimer, os.time() + 86400)
		if lyreProgress == 7 then
			player:setStorageValue(Storage.Diapason.Lyre, 8)
			player:addItem(12547, 1)
		end
		npcHandler:setMessage(MESSAGE_GREET, greetMessage)
	else
		npcHandler:setMessage(MESSAGE_GREET, "Ashari, |PLAYERNAME|.")
	end
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
