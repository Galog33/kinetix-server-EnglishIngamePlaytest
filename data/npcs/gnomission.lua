local npcHandler = npc("Gnomission", {
	outfit = { look = 493, head = 41, body = 115, legs = 100, feet = 95 },
	shop = {
		{ "arbalest", sell = 42000 },
		{ "arcane staff", sell = 42000 },
		{ "baby seal doll", sell = 20000 },
		{ "bejeweled ship's telescope", sell = 20000 },
		{ "blade of corruption", sell = 60000 },
		{ "bloody edge", sell = 30000 },
		{ "blue legs", sell = 15000 },
		{ "blue rose", sell = 250 },
		{ "bright sword", sell = 6000 },
		{ "ceremonial ankh", sell = 20000 },
		{ "claw of 'the noxious spawn'", id = 9392, sell = 15000 },
		{ "crystal wand", sell = 10000 },
		{ "demon helmet", sell = 40000 },
		{ "dragon robe", sell = 50000 },
		{ "dwarven axe", sell = 1500 },
		{ "dwarven legs", sell = 40000 },
		{ "egg of the many", id = 9606, sell = 15000 },
		{ "executioner", sell = 55000 },
		{ "frozen starlight", sell = 20000 },
		{ "golden amulet", sell = 2000 },
		{ "golden fafnar trophy", id = 9626, sell = 10000 },
		{ "golden sickle", sell = 1000 },
		{ "greenwood coat", sell = 50000 },
		{ "marlin trophy", sell = 5000 },
		{ "modified crossbow", sell = 10000 },
		{ "mucus plug", sell = 500 },
		{ "mushroom pie", buy = 150 },
		{ "orichalcum pearl", sell = 40 },
		{ "ornamented shield", sell = 1500 },
		{ "panda teddy", sell = 30000 },
		{ "pet pig", sell = 1500 },
		{ "purple tome", sell = 2000 },
		{ "red tome", sell = 2000 },
		{ "runed sword", sell = 45000 },
		{ "sea serpent trophy", sell = 10000 },
		{ "silkweaver bow", sell = 12000 },
		{ "silver fafnar trophy", id = 9627, sell = 1000 },
		{ "silver rune emblem explosion", id = 11607, sell = 5000 },
		{ "silver rune emblem heavy magic missile", id = 11605, sell = 5000 },
		{ "silver rune emblem sudden death", id = 11609, sell = 5000 },
		{ "silver rune emblem ultimate healing", id = 11603, sell = 5000 },
		{ "souleater trophy", sell = 7500 },
		{ "star amulet", sell = 500 },
		{ "statue of abyssador", id = 16232, sell = 4000 },
		{ "statue of deathstrike", id = 16236, sell = 3000 },
		{ "statue of devovorga", id = 4065, sell = 1500 },
		{ "statue of gnomevil", id = 16240, sell = 2000 },
		{ "stuffed dragon", sell = 6000 },
		{ "the avenger", sell = 42000 },
		{ "the ironworker", sell = 50000 },
		{ "trophy of jaul", id = 14006, sell = 4000 },
		{ "trophy of obujos", id = 14002, sell = 3000 },
		{ "trophy of tanjis", id = 14004, sell = 2000 },
		{ "unholy book", sell = 30000 },
		{ "windborn colossus armor", sell = 50000 },
	},
	messages = {
		greet = "Hello |PLAYERNAME|. You are probably eager to enter the {warzones}.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "warzones") then
		npcHandler:say({
			"There are three warzones. In each warzone you will find fearsome foes. At the end you'll find their mean master. The masters is well protected though. ...",
			"Make sure to talk to our gnomish agent in there for specifics of its' protection. ...",
			"Oh, and to be able to enter the second warzone you have to best the first. To enter the third you have to best the second. ...",
			"And you can enter each one only once every twenty hours. Your normal teleport crystals won't work on these teleporters. You will have to get {mission} crystals from Gnomally.",
		}, npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "job") then
		npcHandler:say("I am responsible for our war {missions}, to {trade} with seasoned soldiers and rewarding war {heroes}. You have to be rank 4 to enter the {warzones}.", npc, creature)
		npcHandler:setTopic(playerId, 2)
	elseif MsgContains(message, "heroes") then
		if npcHandler:getTopic(playerId) == 2 then
			npcHandler:say({
				"You can trade special spoils of war to get a permission to use the war teleporters to the area of the corresponding boss without need of mission crystals. ...",
				"Which one would you like to trade: the deathstrike's {snippet}, gnomevil's {hat} or the abyssador {lash}?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 3)
		end
	elseif MsgContains(message, "snippet") then
		if npcHandler:getTopic(playerId) == 3 then
			if player:getStorageValue(Storage.Quest.U9_60.BigfootsBurden.Rank) < 1440 then
				npcHandler:say("It seems you did not even set one big foot into the warzone, I am sorry.")
			else
				if player:getStorageValue(Storage.Quest.U9_60.BigfootsBurden.Warzone1Access) < 1 then
					if player:removeItem(16136, 1) then
						player:setStorageValue(Storage.Quest.U9_60.BigfootsBurden.Warzone1Access, 1)
						npcHandler:say("As a war hero you are allowed to use the warzone teleporter one for free!", npc, creature)
						npcHandler:setTopic(playerId, 0)
					else
						npcHandler:say("I can't let you enter the warzone teleporter one for free, unless you handle me a Deathstrike's snippet. But can still always use a red teleport crystal.", npc, creature)
					end
				else
					npcHandler:say("We've already talked about that.", npc, creature)
				end
			end
		end
	elseif MsgContains(message, "lash") then
		if npcHandler:getTopic(playerId) == 3 then
			if player:getStorageValue(Storage.Quest.U9_60.BigfootsBurden.Rank) < 1440 then
				npcHandler:say("It seems you did not even set one big foot into the warzone, I am sorry.")
			else
				if player:getStorageValue(Storage.Quest.U9_60.BigfootsBurden.Warzone3Access) < 1 then
					if player:getStorageValue(Storage.Quest.U9_60.BigfootsBurden.WarzoneStatus) >= 3 then
						if player:removeItem(16206, 1) then
							player:setStorageValue(Storage.Quest.U9_60.BigfootsBurden.Warzone3Access, 1)
							npcHandler:say("As a war hero you are allowed to use the warzone teleporter three for free!", npc, creature)
							npcHandler:setTopic(playerId, 0)
						else
							npcHandler:say("I can't let you enter the warzone teleporter two for free, unless you handle me an Abyssador's lash. But can still always use a red teleport crystal.", npc, creature)
						end
					else
						npcHandler:say("You need to defeat the first warzone boss to be able to get free access to the second warzone.", npc, creature)
					end
				else
					npcHandler:say("We've already talked about that.", npc, creature)
				end
			end
		end
	elseif MsgContains(message, "hat") then
		if npcHandler:getTopic(playerId) == 3 then
			if player:getStorageValue(Storage.Quest.U9_60.BigfootsBurden.Rank) < 1440 then
				npcHandler:say("It seems you did not even set one big foot into the warzone, I am sorry.")
			else
				if player:getStorageValue(Storage.Quest.U9_60.BigfootsBurden.Warzone2Access) < 1 then
					if player:getStorageValue(Storage.Quest.U9_60.BigfootsBurden.WarzoneStatus) >= 2 then
						if player:removeItem(16205, 1) then
							player:setStorageValue(Storage.Quest.U9_60.BigfootsBurden.Warzone2Access, 1)
							npcHandler:say("As a war hero you are allowed to use the warzone teleporter second for free!", npc, creature)
							npcHandler:setTopic(playerId, 0)
						else
							npcHandler:say("I can't let you enter the warzone teleporter three for free, unless you handle me a Gnomevil's hat. But can still always use a red teleport crystal.", npc, creature)
						end
					else
						npcHandler:say("You need to defeat the second warzone boss to be able to get free access to the third warzone.", npc, creature)
					end
				else
					npcHandler:say("We've already talked about that.", npc, creature)
				end
			end
		end
	elseif MsgContains(message, "mission") then
		if npcHandler:getTopic(playerId) == 1 then
			if player:getStorageValue(Storage.Quest.U9_60.BigfootsBurden.Rank) >= 1440 then
				if player:getStorageValue(Storage.Quest.U9_60.BigfootsBurden.WarzoneStatus) < 1 then
					npcHandler:say("Fine, I grant you the permission to enter the warzones. Be warned though, this will be not a picnic. Better bring some friends with you. Bringing a lot of them sounds like a good idea.", npc, creature)
					player:setStorageValue(Storage.Quest.U9_60.BigfootsBurden.WarzoneStatus, 1)
				else
					npcHandler:say("You have already accepted this mission.", npc, creature)
				end
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("Sorry, you have not yet earned enough renown that we would risk your life in such a dangerous mission.", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		end
	end
	return true
end

local function onTradeRequest(npc, creature)
	if Player(creature):getStorageValue(Storage.Quest.U9_60.BigfootsBurden.BossKills) < 20 then
		npcHandler:say("Only if you have killed 20 of our major enemies in the warzones I am allowed to trade with you.", npc, creature)
		return false
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setCallback(CALLBACK_ON_TRADE_REQUEST, onTradeRequest)
