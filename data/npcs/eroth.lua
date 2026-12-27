local npcHandler = npc("Eroth", {
	job = "trader",
	outfit = { look = 63 },
	messages = {
		greet = "I greet thee, outsider.",
		farewell = "Asha Thrazi. Go, where you have to go.",
		walkaway = "Asha Thrazi.",
	},
	answers = {
		{ teaches = "apprentice's strike", cost = 0 },
		{ teaches = "chameleon rune", cost = 1300 },
		{ teaches = "Convince Creature Rune", cost = 800, text = "Would you like to learn {convince creature} magic spell for 800 gold?" },
		{ teaches = "creature illusion", cost = 1000 },
		{ teaches = "destroy field rune", cost = 700 },
		{ teaches = "energy wall rune", cost = 2500 },
		{ teaches = "energy field rune", cost = 700 },
		{ teaches = "fire bomb rune", cost = 1500 },
		{ teaches = "fire wall rune", cost = 2000 },
		{ teaches = "fire field rune", cost = 500 },
		{ teaches = "poison wall rune", cost = 1600 },
		{ teaches = "poison field rune", cost = 300 },
		{ teaches = "summon creature", cost = 2000 },
		{ "invisibility", teaches = "Invisible", cost = 2000 },
		{ teaches = "magic shield", cost = 450 },
		{ teaches = "chill out", cost = 0 },
		{ teaches = "mud attack", cost = 0 },
		{ "spells", text = "I can teach you {attack} spells, {support} spells and spells for {runes}. What kind of spell do you wish to learn? I can also tell you which spells are available at your {level}." },
		{ "attack", text = "My attack spells are: {Apprentice's Strike}, {Chill Out} and {Mud Attack}." },
		{ "support", text = "My support spells are: {Convince Creature}, {Creature Illusion}, {Invisibility}, {Magic Shield} and {Summon Creature}." },
		{ "runes", text = "My rune spells are: {Chameleon} Rune, {Destroy Field} Rune, {Energy Field} Rune, {Energy Wall} Rune, {Fire Bomb} Rune, {Fire Field} Rune, {Fire Wall} Rune, {Poison Field} Rune and {Poison Wall} Rune." },
		{
			"level",
			text = "I have spells for level {1}, {8}, {14}, {15}, {16}, {17}, {18}, {23}, {25}, {27}, {29}, {33}, {35} and {41}.",
			answers = {
				{ "41", text = "For level 41 I have {Energy Wall} Rune for 2500 gold." },
				{ "35", text = "For level 35 I have {Invisibility} for 2000 gold." },
				{ "33", text = "For level 33 I have {Fire Wall} Rune for 2000 gold." },
				{ "29", text = "For level 29 I have {Poison Wall} Rune for 1600 gold." },
				{ "27", text = "For level 27 I have {Chameleon} Rune for 1300 gold and {Fire Bomb} Rune for 1500 gold." },
				{ "25", text = "For level 25 I have {Summon Creature} for 2000 gold." },
				{ "23", text = "For level 23 I have {Creature Illusion} for 1000 gold." },
				{ "18", text = "For level 18 I have {Energy Field} Rune for 700 gold." },
				{ "17", text = "For level 17 I have {Destroy Field} Rune for 700 gold." },
				{ "16", text = "For level 16 I have {Convince Creature} for 800 gold." },
				{ "15", text = "For level 15 I have {Fire Field} Rune for 500 gold." },
				{ "14", text = "For level 14 I have {Magic Shield} for 450 gold and {Poison Field} Rune for 300 gold." },
				{ "8", text = "For level 8 I have {Apprentice's Strike} for free." },
				{ "1", text = "For level 1 I have {Chill Out} for free and {Mud Attack} for free." },
			},
		},
		{ "job", text = "I am the leader of the Cenath caste." },
		{ "kuridai", text = "The Kuridai are aggressive and victims of their instincts. Without our help they would surely die in a foolish war." },
		{ "crunor", text = "Gods are for the weak. We will master the world on our own. We need no gods." },
		{ "deraisim", text = "They lack the understanding of unity. We are keeping them together and prevent them from being slaughtered one by one." },
		{ "cenath", text = "We are the shepherds of our people. The other castes need our guidance." },
		{ "magic", text = "Magic comes almost naturally to the Cenath. We keep the secrets of ages." },
		{ "spell", text = "I can teach the spells 'magic shield', 'destroy field', 'creature illusion', 'chameleon', 'convince creature', and 'summon creature'." },
		-- Greeting message
		{ "ashari", text = "I greet thee, outsider.", greets = true },
		--Farewell message
		{ "asgha thrazi", text = "Asha Thrazi. Go, where you have to go.", parts = true },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	-- Check if NPC can interact with the creature
	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	-- Check if the message contains "mission"
	if MsgContains(message, "mission") then
		-- Check if player is starting the quest
		if player:getStorageValue(Storage.Quest.U8_1.ToBlindTheEnemy.Questline) < 1 then
			npcHandler:say("Have you ever heard of Elvenbane? It is the castle west of Ab'Dendriel which is inhabited by villains from all over the continent. Any support in this war is welcome. Are you willing to help?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		-- Check if player has completed certain objectives
		elseif player:getStorageValue(Storage.Quest.U8_1.ToBlindTheEnemy.Questline) == 2 and player:getStorageValue(Storage.Quest.U8_1.ToBlindTheEnemy.DwarvenShield) == 1 and player:getStorageValue(Storage.Quest.U8_1.ToBlindTheEnemy.MorningStar) == 1 and player:getStorageValue(Storage.Quest.U8_1.ToBlindTheEnemy.BP1) == 1 and player:getStorageValue(Storage.Quest.U8_1.ToBlindTheEnemy.BP2) == 1 then
			npcHandler:say("I heard the blow! The reflection must have caused a overcharge of magical energy leading to the contraction and the implosion. Just like I hoped! Please take this as a reward. Thank you very much.", npc, creature)
			player:addItem(3082, 1)
			player:addItem(3035, 10)
			player:setStorageValue(Storage.Quest.U8_1.ToBlindTheEnemy.Questline, 3)
			npcHandler:setTopic(playerId, 0)
		end
	-- Check if the player has accepted the mission
	elseif npcHandler:getTopic(playerId) == 1 and MsgContains(message, "yes") then
		npcHandler:say({
			"Recently we found out that they are in the possession of a scrying crystal ball. They can hear all our discussions about tactics and upcoming attacks. ...",
			"No wonder that they always have been so well prepared. Now you come into play, destroy the scrying crystal ball in Elvenbane. It should be on the top floor. ...",
			"We don't really know how to destroy it but we suppose it may work if you reflect the invisible power of the ball. The beam should be adjusted to Ab'Dendriel. Take this mirror and give it a try. Good luck.",
		}, npc, creature)
		player:addItem(3463, 1)
		player:setStorageValue(Storage.Quest.U8_1.ToBlindTheEnemy.Questline, 1)
		npcHandler:setTopic(playerId, 0)
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
