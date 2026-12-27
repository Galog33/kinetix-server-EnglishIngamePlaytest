local npcHandler = npc("Bunny Bonecrusher", {
	job = "trader",
	outfit = { look = 139, head = 96, legs = 79, feet = 115 },
	messages = {
		greet = "Address me properly |PLAYERNAME|!",
		walkaway = "LONG LIVE THE QUEEN!",
		farewell = "LONG LIVE THE QUEEN!",
	},
	answers = {
		{ "hail general", text = "Salutations, commoner |PLAYERNAME|!" },
		{ "how", "are", "you", text = "We are in constant training and in perfect health." },
		{ "job", text = "I am the general of the queen's army. I don't have time to explain this concept to you." },
		{ "bonecrusher", text = "Our family has been serving the Carlin army since countless generations!" },
		{ "sister", text = "Our family has been serving the Carlin army since countless generations!" },
		{ "family", text = "She is one of my beloved sisters and serves Carlin as a town guard." },
		{ "queen", text = "HAIL TO QUEEN ELOISE, OUR NOBLE {LEADER}!" },
		{ "leader", text = "Queen Eloise is a fine leader for our fair town, indeed!" },
		{ "army", text = "The army protects the defenceless males of our {city}. Our elite forces are the {Green Ferrets}." },
		{ "city", text = "Our city blends in with the nature surrounding it. Our {druids} take care of that." },
		{ "druids", text = "They are our main magic support and play a major role in our battle {tactics}." },
		{ "tactics", text = "Our tactic is to kiss." },
		{ "kiss", text = "K.I.S.S.! Keep It Simple, Stupid! Complicated tactics are too easy to be crushed by a twist of fate." },
		{ "green ferrets", text = "Our elite forces are trained by rangers and druids. In the woods they come a close second to elves." },
		{ "join", text = "Join what?" },
		{ "join army", text = "Sorry, we don't recruit foreigners. Maybe you can join if you prove yourself in a mission for the queen." },
		-- Dialogue keywords the NPC answers on the official server
		{ "druid", text = "They are our main magic support and play a major role in our battle tactics." },
		{ "dogs of war", text = "This is a men's club, mainly busy with bragging and drinking alcohol." },
		{ "knights of noodles", text = "They are rumoured to be skilled fighters. Then again, in the land of the blind..." },
		{ "reports", text = "Our reports are only for internal use." },
		{ "commoner", text = "I am the general of the queen's army! You really should consider to join, sister." },
		{ "subjects", text = "Our citizens are lucky to live under the wise rule of our beloved queen!" },
		{ "thais", text = "It's just a rotten hideout for drunks and men too lazy to do some serious work." },
		{ "cemetery", text = "Bah! Just men's tales! Who believes in such rubbish? Perhaps we should put some men there overnight and see what happens. Hehehe!" },
		{ "crypt", text = "Bah! Just men's tales! Who believes in such rubbish? Perhaps we should put some men there overnight and see what happens. Hehehe!" },
		{ "graveyard", text = "Bah! Just men's tales! Who believes in such rubbish? Perhaps we should put some men there overnight and see what happens. Hehehe!" },
		{ "castle", text = "The castle was not built for defence but as a residence for the royal family." },
		{ "gods", text = "I worship Banor, the first warrior!" },
		{ "banor", text = "He is the idol for all fighting women and a reminder of what a man could become if he jumps over his own shadow!" },
		{ "zathroth", text = "Don't mention the dark one in the city of life!" },
		{ "armor", text = "Cornelia forges the armor for our troops." },
		{ "cornelia", text = "Cornelia forges the armor for our troops." },
		{ "barbara", text = "She is one of the Green Ferrets and one of the queen's bodyguards." },
		{ "fenbala", text = "She is one of the Green Ferrets and one of the queen's bodyguards." },
		{ "rowenna", text = "Rowenna is responsible for our troops' supply of weapons." },
		{ "weapon", text = "Rowenna is responsible for our troops' supply of weapons." },
		{ "harkath bloodblade", text = "Old man. I can't tell what's worse for the shape of Thais' army." },
		{ "legola", text = "She is a distant cousin of me and my sisters." },
		{ "monster", text = "We cleared the woods around Carlin of most monsters. But lately, more and more show up again." },
		{ "ferumbras", text = "Believe it or not, I killed him two times with my own bow, but some unholy forces rise him again and again." },
		{ "excalibug", text = "I'm sure only a woman has the courage and strength to wield this weapon of myth." },
		{ "swear", text = "Take this!" },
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
		if player:getStorageValue(Storage.Quest.U8_1.TowerDefenceQuest.Questline) < 1 then
			npcHandler:say({
				"Normally we don't assign missions to civilians - and particularly to MALE civilians - but in this case I think we can make an exception. ...",
				"I need a courier to deliver a parcel to the watchtower in Femor Hills. You think you can handle that??",
			}, npc, creature)
			npcHandler:setTopic(playerId, 1)
		elseif player:getStorageValue(Storage.Quest.U8_1.TowerDefenceQuest.Questline) == 4 then
			npcHandler:say("Alright, you delivered the parcel. So what is the password Thanita told you?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		end
	elseif npcHandler:getTopic(playerId) == 1 and MsgContains(message, "yes") then
		npcHandler:say("I am not sure if I should be glad now or not but anyway ... you will get a password so I will know if you just threw it away or actually delivered it. Here is the parcel. See you ....or not.", npc, creature)
		player:addItem(140, 1)
		player:setStorageValue(Storage.Quest.U8_1.TowerDefenceQuest.Questline, 1)
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 2 and MsgContains(message, "password*") then
		npcHandler:say("That's right. Here is your reward some elementary arrows. You did pretty well on your mission!", npc, creature)
		player:addItem(762, 50)
		player:addItem(774, 50)
		player:addItem(763, 50)
		player:addItem(761, 50)
		player:setStorageValue(Storage.Quest.U8_1.TowerDefenceQuest.Questline, 5)
		npcHandler:setTopic(playerId, 0)
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
