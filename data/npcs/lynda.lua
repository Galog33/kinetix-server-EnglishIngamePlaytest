local PROPOSED_STATUS, MARRIED_STATUS, PROPACCEPT_STATUS = 1, 2, 3
local ITEM_WEDDING_RING, ITEM_ENGRAVED_WEDDING_RING = 3004, 9585

local npcHandler, keywordHandler = npc("Lynda", {
	job = "trader",
	outfit = { look = 138, head = 79, body = 81, legs = 67, feet = 95 },
	messages = {
		greet = "Welcome in the name of the gods, pilgrim |PLAYERNAME|!",
		farewell = "Be careful on your journeys.",
		walkaway = "Be careful on your journeys.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "angelina") then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand) == 1 then
			npcHandler:say({
				"Angelina had been imprisoned? My, these are horrible news, but I am so glad to hear that she is safe now. ...",
				"I will happily carry out her wish and reward you, but I fear I need some important ingredients for my blessing spell first. ...",
				"Will you gather them for me?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "wand") or MsgContains(message, "rod") then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand) == 2 then
			npcHandler:say("Did you bring a sample of each wand and each rod with you?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		end
	elseif MsgContains(message, "sulphur") then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand) == 3 then
			npcHandler:say("Did you obtain 10 ounces of magic sulphur?", npc, creature)
			npcHandler:setTopic(playerId, 4)
		end
	elseif MsgContains(message, "soul stone") then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand) == 4 then
			npcHandler:say("Were you actually able to retrieve the Necromancer's soul stone?", npc, creature)
			npcHandler:setTopic(playerId, 5)
		end
	elseif MsgContains(message, "ankh") then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand) == 5 then
			npcHandler:say("Am I sensing enough holy energy from ankhs here?", npc, creature)
			npcHandler:setTopic(playerId, 6)
		end
	elseif MsgContains(message, "ritual") then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand) == 6 then
			if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWandTimer) < os.time() then
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand, 7)
				player:addOutfitAddon(138, 1) --female mage addon
				player:addOutfitAddon(141, 1) --female summoner addon
				player:addOutfitAddon(130, 1) --male mage addon
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
				npcHandler:say("I'm glad to tell you that I have finished the ritual, player. Here is your new wand. I hope you carry it proudly for everyone to see..", npc, creature)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("Please let me focus for a while, |PLAYERNAME|.", npc, creature)
			end
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say({
				"Thank you, I promise that your efforts won't be in vain! Listen closely now: First, I need a sample of five druid rods and five sorcerer wands. ...",
				"I need a snakebite rod, a moonlight rod, a necrotic rod, a terra rod and a hailstorm rod. Then, I need a wand of vortex, a wand of dragonbreath ...",
				"... a wand of decay, a wand of cosmic energy and a wand of inferno. Please bring them all at once so that their energy will be balanced. ...",
				"Secondly, I need 10 ounces of magic sulphur. It can absorb the elemental energy of all the wands and rods and bind it to something else. ...",
				"Next, I will need a soul stone. These can be used as a vessel for energy, evil as well as good. They are rarely used nowaday though. ...",
				"Lastly, I need a lot of holy energy. I can extract it from ankhs, but only a small amount each time. I will need about 20 ankhs. ...",
				"Did you understand everything I told you and will help me with my blessing?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("Alright then. Come back to with a sample of all five wands and five rods, please.", npc, creature)
			player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand, 2)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 3 then
			if player:getItemCount(3065) > 0 and player:getItemCount(3066) > 0 and player:getItemCount(3067) > 0 and player:getItemCount(3069) > 0 and player:getItemCount(3070) > 0 and player:getItemCount(3071) > 0 and player:getItemCount(3072) > 0 and player:getItemCount(3073) > 0 and player:getItemCount(3074) > 0 and player:getItemCount(3075) > 0 then
				npcHandler:say("Thank you, that must have been a lot to carry. Now, please bring me 10 ounces of magic sulphur.", npc, creature)
				player:removeItem(3065, 1)
				player:removeItem(3066, 1)
				player:removeItem(3067, 1)
				player:removeItem(3069, 1)
				player:removeItem(3070, 1)
				player:removeItem(3071, 1)
				player:removeItem(3072, 1)
				player:removeItem(3073, 1)
				player:removeItem(3074, 1)
				player:removeItem(3075, 1)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand, 3)
				npcHandler:setTopic(playerId, 0)
			end
		elseif npcHandler:getTopic(playerId) == 4 then
			if player:removeItem(5904, 10) then
				npcHandler:say("Very good. I will immediately start to prepare the ritual and extract the elemental energy from the wands and rods. Please bring me the Necromancer's soul stone now.", npc, creature)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand, 4)
				npcHandler:setTopic(playerId, 0)
			end
		elseif npcHandler:getTopic(playerId) == 5 then
			if player:removeItem(5809, 1) then
				npcHandler:say("You have found a rarity there, |PLAYERNAME|. This will become the tip of your blessed wand. Please bring me 20 ankhs now to complete the ritual.", npc, creature)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand, 5)
				npcHandler:setTopic(playerId, 0)
			end
		elseif npcHandler:getTopic(playerId) == 6 then
			if player:removeItem(3077, 20) then
				npcHandler:say("The ingredients for the ritual are complete! I will start to prepare your blessed wand, but I have to medidate first. Please come back later to hear how the ritual went.", npc, creature)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand, 6)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWandTimer, os.time() + 10800)
				npcHandler:setTopic(playerId, 0)
			end
		end
	end
end

local function tryEngage(npc, creature, message, keywords, parameters, node)
	local player = Player(creature)
	local playerStatus = getPlayerMarriageStatus(player:getGuid())
	local playerSpouse = getPlayerSpouse(player:getGuid())
	if playerStatus == MARRIED_STATUS then -- check if the player is already married
		npcHandler:say("You are already married to {" .. player:getName() .. "}.", npc, creature)
	elseif playerStatus == PROPOSED_STATUS then --check if the player already made a proposal to some1 else
		npcHandler:say("You already made a wedding proposal to {" .. player:getName() .. "}. You can always remove the proposal by saying {remove} proposal.", npc, creature)
	else
		local candidate = getPlayerGUIDByName(message)
		if candidate == 0 then -- check if there is actually a player called like this
			npcHandler:say("A player with this name does not exist.", npc, creature)
		elseif candidate == player:getGuid() then -- if it's himself, cannot marry
			npcHandler:say("You REALLY want to marry yourself? c'mon, be serious.", npc, creature)
		else
			if player:getItemCount(ITEM_WEDDING_RING) == 0 or player:getItemCount(9586) == 0 then -- check for items (wedding ring and outfit box)
				npcHandler:say("As I said, you need a wedding ring and the wedding outfit box in order to marry.", npc, creature)
			else
				local candidateStatus = getPlayerMarriageStatus(candidate)
				local candidateSpouse = getPlayerSpouse(candidate)
				if candidateStatus == MARRIED_STATUS then -- if the player you want to marry is already married and to whom
					npcHandler:say("{" .. getPlayerNameById(candidate) .. "} is already married to {" .. getPlayerNameById(candidateSpouse) .. "}.", npc, creature)
				elseif candidateStatus == PROPACCEPT_STATUS then -- if the player you want to marry is already going to marry some1 else
					npcHandler:say("{" .. getPlayerNameById(candidate) .. "} is already engaged to {" .. getPlayerNameById(candidateSpouse) .. "} and they will going to marry soon.", npc, creature)
				elseif candidateStatus == PROPOSED_STATUS then -- if he/she already made a proposal to some1
					if candidateSpouse == player:getGuid() then -- if this someone is you.
						-- if this some1 is not you
						npcHandler:say("Since both of you are willing to marry, I accept to celebrate your marriage, go prepare yourself, and tell me when you are ready for the {celebration}", npc, creature)
						player:removeItem(ITEM_WEDDING_RING, 1)
						player:removeItem(9586, 1) -- wedding outfit box
						player:addOutfit(329) --Wife
						player:addOutfit(328) --Husb
						setPlayerMarriageStatus(player:getGuid(), PROPACCEPT_STATUS)
						setPlayerMarriageStatus(candidate, PROPACCEPT_STATUS)
						setPlayerSpouse(player:getGuid(), candidate)
						local player = Player(getPlayerNameById(candidate))
						player:addOutfit(329)
						player:addOutfit(328)
					else
						npcHandler:say("{" .. getPlayerNameById(candidate) .. "} already made a wedding proposal to {" .. getPlayerNameById(candidateSpouse) .. "}.", npc, creature)
					end
				else -- if the player i want to propose doesn't have other proposal
					npcHandler:say("Ok, now let's wait and see if {" .. getPlayerNameById(candidate) .. "} accepts your proposal. I'll give you back your wedding ring as soon as {" .. getPlayerNameById(candidate) .. "} accepts your proposal or you {remove} it.", npc, creature)
					player:removeItem(ITEM_WEDDING_RING, 1)
					player:removeItem(9586, 1)
					setPlayerMarriageStatus(player:getGuid(), PROPOSED_STATUS)
					setPlayerSpouse(player:getGuid(), candidate)
				end
			end
		end
	end
	keywordHandler:moveUp(player, 1)
	return false
end

local function confirmWedding(npc, creature, message, keywords, parameters, node)
	local player = Player(creature)
	local playerStatus = getPlayerMarriageStatus(player:getGuid())
	local candidate = getPlayerSpouse(player:getGuid())
	if playerStatus == PROPACCEPT_STATUS then
		--  local item3 = Item(doPlayerAddItem(creature,ITEM_Meluna_Ticket,2))
		setPlayerMarriageStatus(player:getGuid(), MARRIED_STATUS)
		setPlayerMarriageStatus(candidate, MARRIED_STATUS)
		setPlayerSpouse(player:getGuid(), candidate)
		setPlayerSpouse(candidate, player:getGuid())
		-- Who was drunk as it was celebrated only knows of it on the day after.
		for _, one in ipairs({ player, Player(getPlayerNameById(candidate)) }) do
			if one and one:getCondition(CONDITION_DRUNK) then
				one:addAchievement("The Day After")
			end
		end
		local itemAttribute = Item(doPlayerAddItem(creature, ITEM_ENGRAVED_WEDDING_RING, 1))
		npcHandler:say({
			"Dear friends and family, we are gathered here today to witness and celebrate the union of " .. getPlayerNameById(candidate) .. " and " .. player:getName() .. " in marriage.",
			"Through their time together, they have come to realize that their personal dreams, hopes, and goals are more attainable and more meaningful through the combined effort and mutual support provided in love, commitment, and family;",
			"and so they have decided to live together as husband and wife. And now, by the power vested in me by the Gods of Tibia, I hereby pronounce you husband and wife.",
			"*After a whispered blessing opens an hand towards " .. player:getName() .. "* Take these two engraved wedding rings and give one of them to your spouse.",
			"You may now kiss your bride.",
			npc,
			creature,
			10000,
		})
		itemAttribute:setAttribute(ITEM_ATTRIBUTE_DESCRIPTION, player:getName() .. " & " .. getPlayerNameById(candidate) .. " forever - married on " .. os.date("%B %d, %Y."))
		itemAttribute:setAttribute(ITEM_ATTRIBUTE_DESCRIPTION, player:getName() .. " & " .. getPlayerNameById(candidate) .. " forever - married on " .. os.date("%B %d, %Y."))
	else
		npcHandler:say("Your partner didn't accept your proposal, yet", npc, creature)
	end
	return true
end

local function confirmRemoveEngage(npc, creature, message, keywords, parameters, node)
	local player = Player(creature)
	local playerStatus = getPlayerMarriageStatus(player:getGuid())
	local playerSpouse = getPlayerSpouse(player:getGuid())
	if playerStatus == PROPOSED_STATUS then
		npcHandler:say("Are you sure you want to remove your wedding proposal with {" .. getPlayerNameById(playerSpouse) .. "}?", npc, creature)
		node:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, moveup = 3, text = "Ok, let's keep it then." })

		local function removeEngage(creature, message, keywords, parameters, node)
			doPlayerAddItem(creature, ITEM_WEDDING_RING, 1)
			doPlayerAddItem(creature, 9586, 1)
			setPlayerMarriageStatus(player:getGuid(), 0)
			setPlayerSpouse(player:getGuid(), -1)
			npcHandler:say(parameters.text, npc, creature)
			keywordHandler:moveUp(player, parameters.moveup)
		end
		node:addChildKeyword({ "yes" }, removeEngage, { moveup = 3, text = "Ok, your marriage proposal to {" .. getPlayerNameById(playerSpouse) .. "} has been removed. Take your wedding ring back." })
	else
		npcHandler:say("You don't have any pending proposal to be removed.", npc, creature)
		keywordHandler:moveUp(player, 2)
	end
	return true
end

local function confirmDivorce(npc, creature, message, keywords, parameters, node)
	local player = Player(creature)
	local playerStatus = getPlayerMarriageStatus(player:getGuid())
	local playerSpouse = getPlayerSpouse(player:getGuid())
	if playerStatus == MARRIED_STATUS then
		npcHandler:say("Are you sure you want to divorce of {" .. getPlayerNameById(playerSpouse) .. "}?", npc, creature)
		node:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, moveup = 3, text = "Great! Marriages should be an eternal commitment." })

		local function divorce(creature, message, keywords, parameters, node)
			local player = Player(creature)
			local spouse = getPlayerSpouse(player:getGuid())
			setPlayerMarriageStatus(player:getGuid(), 0)
			setPlayerSpouse(player:getGuid(), -1)
			setPlayerMarriageStatus(spouse, 0)
			setPlayerSpouse(spouse, -1)
			player:addAchievementProgress("Commitment Phobic", 3)
			npcHandler:say(parameters.text, npc, creature)
			keywordHandler:moveUp(player, parameters.moveup)
		end
		node:addChildKeyword({ "yes" }, divorce, { moveup = 3, text = "Ok, you are now divorced of {" .. getPlayerNameById(playerSpouse) .. "}. Think better next time after marrying someone." })
	else
		npcHandler:say("You aren't married to get a divorce.", npc, creature)
		keywordHandler:moveUp(player, 2)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

local function is_married(player)
	return getPlayerMarriageStatus(player:getGuid()) == MARRIED_STATUS
end

npcHandler:answers({
	-- ASSUMED(15.40): the words; players only tell what has to be said.
	{
		"marriage",
		when = is_married,
		text = "You are married already. Does your heart still belong to your beloved?",
		answers = {
			{ "yes", text = "That is good to hear. May the gods bless your bond.", reset = true },
			{
				"no",
				text = "Your heart belongs to someone else? How sad for the one who trusted you.",
				reset = true,
				action = function(player) player:addAchievementProgress("Heartbreaker", 5) end,
			},
		},
	},
	{
		"marry",
		text = "Would you like to get married? Make sure you have a wedding ring and the wedding outfit box with you.",
		answers = {
			{ "no", text = "That's fine." },
			{
				"yes",
				text = "And who would you like to marry?",
				answers = {
					{ "[%w]", run = tryEngage },
				},
			},
		},
	},
	{
		"celebration",
		text = "Is your soulmate and friends here with you for the celebration?",
		answers = {
			{ "no", text = "Then go bring them here!" },
			{
				"yes",
				text = "Good, let's {begin} then!",
				answers = {
					{ "begin", run = confirmWedding },
				},
			},
		},
	},
	{ "remove", run = confirmRemoveEngage },
	{ "divorce", run = confirmDivorce },
	-- Dialogue keywords the NPC answers on the official server
	{ "the first dragon", text = "I heard he moved to a dungeon." },
	{ "how are you", text = "Thank you, I'm fine, and humble in the knowledge that the Gods are with me." },
	{ "ice cream", text = "Ice cream?? What ... ice cream you are talking about?" },
	{ "ferumbras", text = "He is a favourite of the Gods of Evil and one of their Champions. He will have his come uppance one day." },
	{ "excalibug", text = "This fabled weapon was lost in ancient times. The person who finds it will be all but invincible." },
	{ "monsters", text = "They are creatures of the Gods of Evil!" },
	{ "eclesius", text = "May the Gods protect him. And others around him. It's not easy living the way he does. Nor is it safe." },
	{ "elements", text = "Once, all elements were one. But when Tibiasula was murdered by Zathroth, fire, water, air and earth were birthed." },
	{ "kingsday", text = "I don't care about worldly celebrations." },
	{ "pilgrim", text = "I am a priest of the great pantheon." },
	{ "citizen", text = "The things I know about our citizens are confidential." },
	{ "bastesh", text = "Bastesh, the deep one, is the Goddess of the sea and its creatures." },
	{ "priest", text = "Well, as a priest I can tell you everything about blessings. I can also carry out a marriage ceremony to bind your and your beloved's soul together." },
	{ "fardos", text = "Fardos is the Creator, the Great Obsever. He is our caretaker." },
	{ "crunor", text = "Crunor, the Great Tree, is the father of all plant life. His branches provide shade and his sturdiness provides wisdom. He is an important God for many druids." },
	{ "nornur", text = "Nornur is the mysterious God of Fate. Who knows if he is its creator or just a chronist?" },
	{ "tibia", text = "The world of Tibia is the creation of the Gods." },
	{ "fight", text = "It is MY mission to teach, it is YOUR mission to fight!" },
	{ "lugri", text = "He is a follower of evil. The Gods will punish him in due course." },
	{ "kirok", text = "Kirok, the Mad One, is the god of scientists and jesters." },
	{ "banor", text = "Banor, the Heavenly Warrior, is the patron of those who combat evil. He is the gift of the Gods who inspires humanity." },
	{ "name", text = "My name is Lynda. And the spirits tell me that you are |PLAYERNAME|." },
	{ "news", text = "Sorry, I have had no enlightening visions lately." },
	{ "king", text = "King Tibianus is our benevolent sovereign." },
	{ "slay", text = "It is MY mission to teach, it is YOUR mission to fight!" },
	{ "life", text = "Life is a gift of the Gods. Therefore, you should honour life and don't destroy it." },
	{ "gods", text = "The Gods of Good guard us and guide us and value life, the Gods of evil want to destroy us and steal our souls!" },
	{ "good", text = "The Gods we call Good are Fardos, Uman, the Elements, Suon, Crunor, Nornur, Bastesh, Kirok, Toth, and Banor." },
	{ "uman", text = "Uman is the positive aspect of magic. He brings us the secrets of the arcane arts." },
	{ "suon", text = "Suon is the Life Bringing Sun. He observes the creation with love and blesses us with warmth and growth." },
	{ "toth", text = "Toth, the Lord of Death, is the keeper of the souls, the guardian of the afterlife." },
	{ "sula", text = "Sula is the essence of the elemental power of water." },
	{ "fire", text = "Fire is one of the primal elemental forces, sometimes worshipped by tribal shamans." },
	{ "job", text = "I am a priest of the great pantheon." },
	{ "air", text = "Air is one of the primal elemental forces, sometimes worshipped by tribal shamans." },
})
