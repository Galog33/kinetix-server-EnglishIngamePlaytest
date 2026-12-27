local mission = Storage.Quest.U8_2.TrollSabotageQuest
local ThreatenedDreams = Storage.Quest.U11_40.ThreatenedDreams

local npcHandler = npc("Chief Grarkharok", {
	job = "trader",
	outfit = { look = 281 },
	says = {
		"Grarkharok's bestest troll tribe! Yeee, good name!",
		"Grarkharok make new tribe here! Me Chief now!",
		"Me like to throw rocks, me also like frogs! Yumyum!",
	},
	messages = {
		greet = "Me Chief Grarkharok! No do {nothing}!",
		farewell = "Grarkharok be {chief}!",
		walkaway = "Grarkharok be {chief}!",
	},
	answers = {
		{ "tribe", also = { "troll", "other" }, text = "Me tribe in production! Only need troll lady!" },
		{ "gold", also = { "crystal", "platinum", "money", "pay" }, text = "Me no nothing! Need all money to make Grarkharok tribe!" },
		{ "boom", text = "Grarkharok like BOOM, BOOM sound! Go mountain, push rock and BOOM!" },
		{ "bottom", also = { "butt" }, text = "Like it?? Hope troll lady also like it!" },
		{ "human", text = "Me no like human. Need quiet to make tribe! Only need troll lady!" },
		{ "chief", text = "Yeye, me stole chief club from Fragratosh, hrhrhrh! Now make me own tribe!" },
		{ "fragratosh", text = "Fragratosh stupid. He chief of me old tribe. No frogs, no snakes, no smashing humans withrocks. Booooooring tribe! Now me make own tribe!!" },
		{ "necklace", also = { "do", "reason", "why" }, text = "Grarkharok no listen to talk of stinky human! Lalalalalala! Like song? Grarkharok made!" },
		{ "destroy", text = "You have what want! Go go, find lady so be Grarkharok tribe!!" },
		{ "name", also = { "grarkharok" }, text = "Me be Grarkharok!!" },
		{ "gurak cha rak", text = "You say troll speak!! Hmmm, sound like south tribe! You know Ingortrak ?? He chief of big tribe in jungle! Good chief he is!" },
		{ "item", text = "I Tem?!?!? No know! Maybe YOU Tem?" },
		{ "job", also = { "nothing" }, text = "Me be Grarkharok. No me name Job!" },
		{ "tibia", text = "Tribe Grarkharok will rules Tibia! Me only need troll lady, then start tribe!" },
		{ "mission", also = { "quest" }, text = "Grarkharok destroy human cave down hill! Human away, my mission done,hrhrhrhrhr!" },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "cloak") or MsgContains(message, "feather") or MsgContains(message, "swan") or MsgContains(message, "maiden") then
		if player:getStorageValue(ThreatenedDreams.Mission01[1]) == 12 then
			npcHandler:say("Hahaha! Grarkharok take cloak from pretty girl. Then ... girl is swan. Grarkharok wants eat but flies away. Grarkharok not understand. Not need cloak, too many feathers. Give cloak to To ... Ta ... Tereban in Edron. Getting shiny coins and meat.", npc, creature)
		else
			npcHandler:say("Grarkharok already say everything! Not want talk! Go away!", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "kill") or MsgContains(message, "hurt") or MsgContains(message, "pain") then
		if player:getStorageValue(Storage.Quest.U8_2.TrollSabotageQuest.Questline) == 1 then
			npcHandler:setTopic(playerId, 1)
		end
		npcHandler:say("Hrhrhrhr! Me no fear of human! Me Chief Grarkharok!!", npc, creature)
	elseif MsgContains(message, "lady") or MsgContains(message, "queen") or MsgContains(message, "woman") or MsgContains(message, "cave") or MsgContains(message, "house") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("You help?? Human know troll lady for Grarkharok??", npc, creature)
			npcHandler:setTopic(playerId, 2)
		else
			npcHandler:say("Found lady for Grarkharok?!? Must be good-looking, hairy lady, yknow! Go find!!", npc, creature)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("What name of troll lady??", npc, creature)
			npcHandler:setTopic(playerId, 3)
		elseif npcHandler:getTopic(playerId) == 100 then
			if player:removeItem(5934, 1) then
				npcHandler:say("Gimme gimme! Yumyumyum! <BUUUURP>.", npc, creature)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("You no have dead frog! Bring dead frog!!! Grarkharok hungry!!", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		elseif npcHandler:getTopic(playerId) == 101 then
			if player:removeItem(3998, 1) then
				npcHandler:say("Gimme gimme! Yumyumyum! <BUUUURP>.", npc, creature)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("You no have tasty snake! Bring tasty snake!!! Grarkharok hungry!!", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		end
	elseif npcHandler:getTopic(playerId) == 3 then
		npcHandler:say("|PLAYERNAME|?!? Sound good! Bring troll lady to Grarkharok!! Here, give troll lady! Take take! Bring lady to Grarkharok for make tribe!! Now GO!", npc, creature)
		npcHandler:setTopic(playerId, 0)
		player:setStorageValue(mission.Questline, 2)
		player:addItem(7754, 1)
	elseif MsgContains(message, "frog") then
		npcHandler:say("Have dead frog for Grarkharok??", npc, creature)
		npcHandler:setTopic(playerId, 100)
	elseif MsgContains(message, "snake") then
		npcHandler:say("Have tasty snake for Grarkharok??", npc, creature)
		npcHandler:setTopic(playerId, 101)
	elseif MsgContains(message, "no") then
		if npcHandler:getTopic(playerId) == 100 or npcHandler:getTopic(playerId) == 101 then
			npcHandler:say("Grarkharok angry now!! Want throw rock on human cave down hill again!", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif npcHandler:getTopic(playerId) == 101 then
		npcHandler:say("Huh?? No understand!", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
