local npcHandler = npc("Eremo", {
	job = "sailor",
	outfit = { look = 130, body = 109, legs = 128, feet = 128 },
	shop = {
		{ "amulet of loss", buy = 50000, sell = 45000 },
		{ "broken amulet", sell = 50000 },
		{ "protection amulet", buy = 700, count = 250 },
	},
	messages = {
		greet = "Welcome to my little garden, adventurer |PLAYERNAME|!",
		farewell = "It was a pleasure to help you, |PLAYERNAME|.",
		walkaway = "It was a pleasure to help you, |PLAYERNAME|.",
	},
	answers = {
		-- Wisdom of Solitude
		{
			"solitude",
			also = { "wisdom" },
			text = "Would you like to receive that protection for a sacrifice of |BLESSCOST| gold, child?",
			yes = { text = "So receive the wisdom of solitude, pilgrim.", blesses = 2, cost = "|BLESSCOST|" },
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
		{ "heal", text = "You aren't looking that bad. Sorry, I can't help you. But if you are looking for additional \n\t\tprotection you should go on the {pilgrimage} of ashes or get the protection of the {twist of fate} here." },
		-- Teleport back
		{
			"cormaya",
			also = { "back", "passage", "pemaret" },
			text = "Should I teleport you back to Pemaret?",
			yes = { text = "Here you go!", travel = Position(33288, 31956, 6) },
			otherwise = { text = "Maybe later.", goodbye = true },
		},
		{ "pilgrimage", text = "Whenever you receive a lethal wound, your vital force is damaged and there is a \n\t\tchance that you lose some of your equipment. With every single of the five {blessings} you have, \n\t\tthis damage and chance of loss will be reduced." },
		{ "blessings", text = "There are five blessings available in five sacred places: the {spiritual} shielding, \n\t\tthe spark of the {phoenix}, the {embrace} of Tibia, the fire of the {suns} and the wisdom of {solitude}. \n\t\tAdditionally, you can receive the {twist of fate} here." },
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
			text = "I can sense that the spark of the phoenix already was given to you by \n\t\tthe dwarven priests of earth and fire in Kazordoon.",
			when = function(player)
				return player:hasBlessing(4)
			end,
		},
		{ "spiritual", also = { "shield" }, text = "You can ask for the blessing of spiritual shielding in the whiteflower temple south of Thais." },
		{ "embrace", text = "The druids north of Carlin will provide you with the embrace of Tibia." },
		{ "suns", also = { "fire" }, text = "You can ask for the blessing of the two suns in the suntower near Ab'Dendriel." },
		{ "phoenix", also = { "spark" }, text = "The spark of the phoenix is given by the dwarven priests of earth and fire in Kazordoon." },
		{ "job", text = "I teach some spells, provide one of the five blessings, and sell some amulets. \n\t\tAsk me for a trade if you like." },
		{ "name", text = "I am Eremo, an old man who has seen many things." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "letter") then
		if player:getStorageValue(Storage.Quest.U7_8.TheShatteredIsles.ReputationInSabrehaven) == 7 then
			if player:getItemCount(3506) > 0 then
				if player:removeItem(3506, 1) then
					npcHandler:say("A letter from that youngster Morgan? I believed him dead since years. These news are good news indeed. Thank you very much, my friend.", npc, creature)
					player:setStorageValue(Storage.Quest.U7_8.TheShatteredIsles.ReputationInSabrehaven, 8)
				end
			end
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
