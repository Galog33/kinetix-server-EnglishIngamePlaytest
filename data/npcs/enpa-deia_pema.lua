local shrines = include("quests/merudri_shrines")

local monkQuestTotalShrines = math.max(1, configManager.getNumber(configKeys.MONK_QUEST_TOTAL_SHRINES))

local npcHandler = npc("Enpa-Deia Pema", {
	job = "banker",
	outfit = { look = 1817, head = 40, body = 9, legs = 63, feet = 63, addons = 1 },
	shop = {
		{ "boots of enlightenment", buy = 8000, sell = 80 },
		{ "coned hat of enlightenment", buy = 70000, sell = 700 },
		{ "fists of enlightenment", buy = 20000, sell = 200 },
		{ "harmony amulet", buy = 1000 },
		{ "jo staff", buy = 500 },
		{ "legs of enlightenment", buy = 40000, sell = 400 },
		{ "nunchaku of enlightenment", buy = 50000, sell = 500 },
		{ "plain monk robe", buy = 450 },
		{ "simple jo staff", id = 50166, buy = 250 },
		{ "robe of enlightenment", buy = 150000, sell = 150 },
		{ "sais of enlightenment", id = 50272, buy = 100000, sell = 100 },
		{ "simple jo staff", id = 51119, sell = 10 },
	},
	messages = {
		farewell = "Harmony and balance on your travels, friend.",
		walkaway = "Safe and insightful travels, friend.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "healing") then
		npcHandler:say("You do not need any healing right now.", npc, creature)
	elseif MsgContains(message, "pilgrimage") then
		local shrinesCount = player:getStorageValue(Storage.Quest.U14_15.TheWayOfTheMonk.ShrinesCount)
		-- Normalize shrinesCount: guard against nil/non-number and negative values
		if type(shrinesCount) ~= "number" or shrinesCount < 0 then
			shrinesCount = 0
		end

		if shrinesCount >= monkQuestTotalShrines then
			npcHandler:say("You are a monk of the Merudri, enlightened and beyond the Three-Fold Path. You have visited all of our ancestral shrines and embraced eternity. The Enpa will see you now.", npc, creature)
		elseif shrinesCount > 0 and shrinesCount < monkQuestTotalShrines then
			local currentShrine = shrines[shrinesCount]
			local nextShrine = shrines[shrinesCount + 1]
			local ordinals = { "first", "second", "third", "fourth", "fifth", "sixth", "seventh", "eighth", "ninth", "tenth" }
			local ordinal = ordinals[shrinesCount] or tostring(shrinesCount)
			local currentShrineName = currentShrine and currentShrine.name or "the current shrine"
			local nextShrineName = nextShrine and nextShrine.name or "the next step"
			npcHandler:say(string.format("You are an initiate of the Merudri, inducted and on the Three-Fold Path. You have visited the %s of the shrines and embraced '%s'. ...", ordinal, currentShrineName), npc, creature)
			npcHandler:say(string.format("The next step, embracing '%s', will lead you to the south of Thais, away from the city.", nextShrineName), npc, creature)
		else
			-- shrinesCount is 0, player hasn't started yet
			local firstShrine = shrines[1]
			if firstShrine then
				npcHandler:say(string.format("You are an initiate of the Merudri, ready to begin the Three-Fold Path. Your first step is to embrace '%s'.", firstShrine.name), npc, creature)
			end
		end
	end
	return true
end

local function greetCallback(npc, creature)
	local player = Player(creature)
	local playerId = player:getId()
	npcHandler:setMessage(MESSAGE_GREET, "Harmony, friend. Allow me to welcome you in the {Blue Valley}. I offer guidance for the {pilgrimage} and can provide {healing}. Or can I help you otherwise?")
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
