local npcHandler = npc("Miles, The Guard", {
	outfit = { look = 131, body = 19, legs = 19, feet = 19 },
	messages = {
		greet = "LONG LIVE THE KING!",
		farewell = "LONG LIVE THE KING!",
		walkaway = "LONG LIVE THE KING!",
	},
	answers = {
		{ "job", text = "It's my duty to protect the city." },
		-- Dialogue keywords the NPC answers on the official server
		{ "battlegroups", text = "Ask higher officials about that, please." },
		{ "first dragon", text = "He was slain long ago." },
		{ "silver guard", text = "Only the best of the best serve as silver guards." },
		{ "provisioner", text = "Gorn is our provisioner. You'll find him north of the main crossroads. His shop is to the right." },
		{ "dogs of war", text = "Brave warriors, indeed." },
		{ "how are you", text = "I am healthy and vigilant." },
		{ "bloodblade", text = "The royal general. A warrior worth Banor's blessings." },
		{ "sorcerers", text = "Muriel is the head of the local sorcerers' guild. You'll find it in the south-west of the city." },
		{ "tibianus", text = "Tibianus III is our beloved king! He resides in the castle in the north west of the city." },
		{ "paladins", text = "Elane is responsible for the local paladins' guild. It's in the west of the town, directly south of the post office." },
		{ "benjamin", text = "Benjamin was a brave fighter. He runs the post office in the west of the city." },
		{ "kingsday", text = "Yes, today is Kingsday. Us guards have to keep an extra eye open." },
		{ "knights", text = "The high knight of the knights' guild. It is in north-east of the town." },
		{ "lunatic", text = "Take this!" },
		{ "general", text = "The royal general. A warrior worth Banor's blessings." },
		{ "leader", text = "Tibianus III is our beloved king! He resides in the castle in the north west of the city." },
		{ "weapon", text = "Sam is our blacksmith. You'll find him north of the main crossroads. His shop is to the left." },
		{ "tavern", text = "Frodo runs the local tavern. You'll find it at the main crossroads to the north-west." },
		{ "gregor", text = "The high knight of the knights' guild. It is in north-east of the town." },
		{ "druids", text = "Marvik is the great druid of the local guild. You'll find him by climbing up the citywalls at the east." },
		{ "muriel", text = "Muriel is the head of the local sorcerers' guild. You'll find it in the south-west of the city." },
		{ "marvik", text = "Marvik is the great druid of the local guild. You'll find him by climbing up the citywalls at the east." },
		{ "stupid", text = "Take this!" },
		{ "tyrant", text = "Take this!" },
		{ "baxter", text = "He is a role model for us." },
		{ "castle", text = "The castle is at the west of the city." },
		{ "harsky", text = "He is a soldier in the silver guard." },
		{ "stutch", text = "He is a soldier in the silver guard." },
		{ "guild", text = "In the city you will find the guildhouses of the knights, paladins, druids, and sorcerers." },
		{ "armor", text = "Sam is our blacksmith. You'll find him north of the main crossroads. His shop is to the left." },
		{ "smith", text = "Sam is our blacksmith. You'll find him north of the main crossroads. His shop is to the left." },
		{ "frodo", text = "Frodo runs the local tavern. You'll find it at the main crossroads to the north-west." },
		{ "elane", text = "Elane is responsible for the local paladins' guild. It's in the west of the town, directly south of the post office." },
		{ "guard", text = "I am a guard and proud of it." },
		{ "druid", text = "Marvik is the great druid of the local guild. You'll find him by climbing up the citywalls at the east." },
		{ "idiot", text = "Take this!" },
		{ "banor", text = "Praise Banor! May the great warrior be with us!" },
		{ "depot", text = "The depot is at the post office in the west of the city." },
		{ "king", text = "Tibianus III is our beloved king! He resides in the castle in the north west of the city." },
		{ "city", text = "Behave while in the city or we get you! Do you want to know where to find a shop or a guild?" },
		{ "shop", text = "There's a smith, a provisioner, and a tavern." },
		{ "gorn", text = "Gorn is our provisioner. You'll find him north of the main crossroads. His shop is to the right." },
		{ "army", text = "Of course we guards are members of the army." },
		{ "post", text = "Benjamin was a brave fighter. He runs the post office in the west of the city." },
		{ "bozo", text = "The royal jester." },
		{ "news", text = "I am busy. Please ask the citizens for news." },
		{ "scum", text = "We will get rid of all scum." },
		{ "sam", text = "Sam is our blacksmith. You'll find him north of the main crossroads. His shop is to the left." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "trouble") and npcHandler:getTopic(playerId) ~= 3 and player:getStorageValue(Storage.Quest.U8_2.TheInquisitionQuest.MilesGuard) < 1 and player:getStorageValue(Storage.Quest.U8_2.TheInquisitionQuest.Mission01) ~= -1 then
		npcHandler:say("I'm fine. There's no trouble at all.", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "foresight of the authorities") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:say("Well, of course. We live in safety and peace.", npc, creature)
		npcHandler:setTopic(playerId, 2)
	elseif MsgContains(message, "also for the gods") and npcHandler:getTopic(playerId) == 2 then
		npcHandler:say("I think the gods are looking after us and their hands shield us from evil.", npc, creature)
		npcHandler:setTopic(playerId, 3)
	elseif MsgContains(message, "trouble will arise in the near future") and npcHandler:getTopic(playerId) == 3 then
		npcHandler:say("I think the gods and the government do their best to keep away harm from the citizens.", npc, creature)
		npcHandler:setTopic(playerId, 0)
		if player:getStorageValue(Storage.Quest.U8_2.TheInquisitionQuest.MilesGuard) < 1 then
			player:setStorageValue(Storage.Quest.U8_2.TheInquisitionQuest.MilesGuard, 1)
			player:setStorageValue(Storage.Quest.U8_2.TheInquisitionQuest.Mission01, player:getStorageValue(Storage.Quest.U8_2.TheInquisitionQuest.Mission01) + 1) -- The Inquisition Questlog- "Mission 1: Interrogation"
			player:getPosition():sendMagicEffect(CONST_ME_HOLYAREA)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
