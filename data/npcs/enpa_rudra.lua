local shrines = include("quests/merudri_shrines")

local monkQuestTotalShrines = math.max(1, configManager.getNumber(configKeys.MONK_QUEST_TOTAL_SHRINES))

local npcHandler = npc("Enpa Rudra", {
	job = "banker",
	outfit = { look = 1816, head = 40, body = 9, legs = 63, feet = 63, addons = 3 },
	messages = {
		farewell = "Focus on truth and balance and you will stay on the path.",
		walkaway = "Harmony. Enlightenment. Power.",
	},
	answers = {
		{
			"promot",
			text = "I can promote you for 20000 gold coins. Do you want me to promote you?",
			yes = { run = StdModule.promotePlayer, with = { monk = true, cost = 20000, level = 20, text = "Congratulations! You are now promoted." } },
			no = "Alright then, come back when you are ready.",
		},
		{ teaches = "greater tiger clash", cost = 6000 },
		{ teaches = "greater flurry of blows", cost = 11000 },
		{ teaches = "sweeping takedown", cost = 8000 },
		{ teaches = "chained penance", cost = 8000 },
		{ teaches = "mass spirit mend", cost = 20000 },
		{ teaches = "flurry of blows", cost = 1500 },
		{ teaches = "devastating knockout", cost = 20000 },
		{ teaches = "spirit mend", cost = 9000 },
		{ teaches = "focus serenity", cost = 125000 },
		{ teaches = "balanced brawl", cost = 250000 },
		{
			"monk familiar",
			teaches = "Summon Monk Familiar",
			cost = 50000,
			text = "Would you like to learn Summon {Monk Familiar} magic spell for 50000 gold?",
		},
		{ teaches = "restore balance", cost = 800 },
		{ teaches = "enlighten party", cost = 4000 },
		{ teaches = "double jab", cost = 1000 },
		{ teaches = "strong haste", cost = 1300 },
		{ teaches = "tiger clash", cost = 0 },
		{ teaches = "swift jab", cost = 0 },
		{ teaches = "virtue of harmony", cost = 0 },
		{ teaches = "virtue of justice", cost = 0 },
		{ teaches = "virtue of sustain", cost = 0 },
		{ teaches = "great light", cost = 500 },
		{ teaches = "intense healing", cost = 350 },
		{ teaches = "light healing", cost = 0 },
		{ teaches = "magic patch", cost = 0 },
		{ teaches = "magic rope", cost = 200 },
		{ teaches = "levitate", cost = 500 },
		{ teaches = "haste", cost = 600 },
		{ teaches = "find fiend", cost = 1000 },
		{ teaches = "find person", cost = 80 },
		{ teaches = "cure poison", cost = 150 },
		{ teaches = "light", cost = 0 },
		{ "spells", text = "I can teach you {attack} spells, {healing} spells and {support} spells. What kind of spell do you wish to learn? I can also tell you which spells are available at your {level}." },
		{ "attack", text = "My attack spells are: {Chained Penance}, {Devastating Knockout}, {Double Jab}, {Flurry of Blows}, {Greater Flurry of Blows}, {Greater Tiger Clash}, {Sweeping Takedown}, {Swift Jab} and {Tiger Clash}." },
		{ "healing", text = "My healing spells are: {Cure Poison}, {Intense Healing}, {Light Healing}, {Magic Patch}, {Mass Spirit Mend}, {Restore Balance}, and {Spirit Mend}." },
		{ "support", text = "My support spells are: {Balanced Brawl}, {Enlighten Party}, {Find Fiend}, {Find Person}, {Focus Serenity}, {Great Light}, {Haste}, {Levitate}, {Light}, {Magic Rope}, {Strong Haste} and Summon {Monk Familiar}, {Virtue of Harmony}, {Virtue of Justice} and {Virtue of Sustain}." },
		{
			"level",
			text = "I have spells for level {1}, {8}, {9}, {10}, {12}, {13}, {14}, {18}, {20}, {25}, {32}, {35}, {60}, {70}, {80}, {90}, {125}, {150}, {175} and {200}.",
			answers = {
				{ "200", text = "For level 200 I have Summon {Monk Familiar} for 50000 gold." },
				{ "175", text = "For level 175 I have {Balanced Brawl} for 250000 gold." },
				{ "150", text = "For level 150 I have {Focus Serenity} for 125000 gold and {Mass Spirit Mend} for 20000 gold." },
				{ "125", text = "For level 125 I have {Devastating Knockout} for 20000 gold." },
				{ "90", text = "For level 90 I have {Greater Flurry of Blows} for 11000 gold." },
				{ "80", text = "For level 80 I have {Spirit Mend} for 9000 gold." },
				{ "70", text = "For level 70 I have {Chained Penance} for 8000 gold." },
				{ "60", text = "For level 60 I have {Sweeping Takedown} for 8000 gold." },
				{ "35", text = "For level 35 I have {Flurry of Blows} for 1500 gold." },
				{ "32", text = "For level 32 I have {Enlighten Party} for 4000 gold." },
				{ "25", text = "For level 25 I have {Find Fiend} for 1000 gold." },
				{ "20", text = "For level 20 I have {Intense Healing} for 350 gold, {Strong Haste} for 1300 gold, {Virtue of Harmony} for free, {Virtue of Justice} for free and {Virtue of Sustain} for free." },
				{ "18", text = "For level 18 I have {Greater Tiger Clash} for 6000 gold and {Restore Balance} for 800 gold." },
				{ "14", text = "For level 14 I have {Double Jab} for 1000 gold and {Haste} for 600 gold." },
				{ "13", text = "For level 13 I have {Great Light} for 500 gold." },
				{ "12", text = "For level 12 I have {Levitate} for 500 gold." },
				{ "10", text = "For level 10 I have {Cure Poison} for 150 gold." },
				{ "9", text = "For level 9 I have {Magic Rope} for 200 gold." },
				{ "8", text = "For level 8 I have {Find Person} for 80 gold, {Light} for free and {Light Healing} for free." },
				{ "1", text = "For level 1 I have {Magic Patch} for free, {Swift Jab} for free and {Tiger Clash} for free." },
			},
		},
		{
			"seek", "seek",
			text = {
				"Since Manop brought you here, you must be strong at heart, firm of will and eager to learn. ...",
				"He did not choose you, he merely decided not to stand in the path of the choice you already made and helped it manifest in the form of your arrival upon us in our valley. ...",
				"You will learn, you will fight, you will follow the {Three-Fold Path}.",
			},
		},
		{
			"three-fold path", "three-fold path",
			text = {
				"All initiates have to undergo the Three-Fold path to understand the way of the Merudri and become true warrior monks. ...",
				"Many generations of monks have been chosen to travel the world of Tibia incognito to study and learn the ways of the outside world. The pilgrims are not to take part in skirmishes or settle down outside of the valley. ...",
				"Learning, documenting and training, they eventually find their way back to the valley after years of wandering. Embracing the three elements of harmony, enlightenment and power. ...",
				"These three elements of totality are to be found among the Merudri shrines which dot Tibian landscapes all over our world. ...",
				"Enpa-Deia Pema will answer all your questions concerning our sacred pilgrimage.",
			},
		},
		{ "king", "king", text = "Monks are no subjects and there is no king without subjects. Our community is bound by tradition and harmony. Our {hierarchies} are shaped by our legacy." },
		{
			"hierarchies", "hierarchies",
			text = {
				"Our hierarchies are based around the concept of the Enpa, spiritual leader and guide to all Merudri, equal, however in rights and power. The Enpa is selected among Merudri and destined to become a warrior monk. ...",
				"Enpa-Jiva, confidants of the Enpa, are trusted to take on specific tasks, the Enpa needs help with. There is always a successor to the Enpa, which we call {Enpa-Deia}, there will be only one. ...",
				"An Enpa can reach a higher state and leave the physical form that binds us to our worldly existence to become {Dhar-Enpa}. ...",
				"Attaining the highest state of consciousness, {Sempi-Enpa}, requires absolute control and perfect balance. For generations, due to our legacy, no Dhar-Enpa has attempted to reach this state. ...",
				"When a successor has been found and is prepared to take on its designated role, the current Enpa will decide if it is time to leave the physical shell.",
			},
		},
		{
			"legacy", "legacy",
			text = {
				"The Merudri, our ancestors, were once separated from their homeland and cut-off from the rest of their civilisation by the creation of a reality rift. ...",
				"Broken away from their home continent and floating through time and space, the Merudri found ways to manipulate the rift, which connected worlds to travel there, looking for a way home. ...",
				"During these times, our ancestors had to fight the Yng, a relentless foe, emerging through the rift and bound on consuming the rest of civilisation. ...",
				"When Sempi-Enpa Gaan closed the rift, the Yng threat was gone, but the cost was immeasurably high. The Sempi-Enpa lost control and got stuck in a dimensional pocket. ...",
				"Losing every last ounce of humanity he once possessed, this metaphysical being now roams another dimension either insane or, even more likely, absolutely determined and with ill intent. ...",
				"You can learn more of our legacy by tapping into our vast collected knowledge in the form of various books, written by monks here in our sanctuary.",
			},
		},
		{
			"enpa-deia", "enpa-deia",
			text = {
				"The successor to the Enpa is selected at a young age. Once chosen, an {Enpa-Deia} will follow a strict regiment of learning and training to adjust to the future role of the Enpa. ...",
				"Our Enpa-Deia is Pema. She can help you on your path with equipment and spells.",
			},
		},
		{
			"sempi-enpa", "sempi-enpa",
			text = {
				"Sempi-Enpa is the highest state of existence a Dhar-Enpa can achieve - transcending the metaphysical form to become one with the world itself. Eternal, omnipresent, and wielding power beyond mortal comprehension. ...",
				"A Sempi-Enpa exists everywhere and nowhere, their consciousness merged with the very fabric of reality. They can shape the world, seal dimensional rifts, and protect entire realms from otherworldly threats. ...",
				"However, this transcendence comes at a terrible cost. The Sempi-Enpa loses all connection to their former self, their humanity consumed by the vastness of their new existence. ...",
				"Dhar-Enpa Gaan achieved this state to seal the reality rift and banish the Yng forever. But the power overwhelmed him - he lost control and became trapped in a dimensional pocket of his own creation. ...",
				"Now he exists as a mad god, neither fully in our world nor completely beyond it. A cautionary tale of ultimate power and ultimate sacrifice. This is why no Dhar-Enpa has dared attempt transcendence since.",
			},
		},
		{ "yng", "yng", text = "The Yng, our nemesis, scourge of our ancestors and defining our legacy. Entering our realm through the depths of the reality rift, they terrorised the Merudri for centuries." },
		{
			"dhar-enpa", "dhar-enpa",
			text = {
				"When an Enpa reaches perfect harmony, enlightenment and control, they may choose to transcend their physical form and become Dhar-Enpa - a metaphysical being of pure consciousness and will. ...",
				"In this state, the Dhar-Enpa exists between worlds, no longer bound by flesh but not yet merged with reality itself. Their entire focus shifts to control and containment of their immense power. ...",
				"A Dhar-Enpa can influence the physical world through sheer force of will, but they must constantly maintain perfect balance. One moment of lost control could have catastrophic consequences. ...",
				"Dhar-Enpa Gaan was the first to achieve this state. He used his metaphysical power to help seal the reality rift and protect the valley from the Yng. But he knew containment alone would not be enough. ...",
				"That is why he made the ultimate choice - to transcend even further and become Sempi-Enpa, risking everything to permanently seal the rift. Since his tragic fate, only one other Enpa has dared become Dhar-Enpa.",
			},
		},
		{ "job", "job", text = "I am the current Enpa of our community in this sacred valley." },
		{ "name", "name", text = "I am Enpa Rudra, welcome to the {valley}." },
		{ "valley", "valley", text = "BLUE VALLEY" },
	},
})

local function creatureSayCallback(npc, creature, msgType, message)
	local player = Player(creature)

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "pilgrimage") then
		local shrinesCount = player:getStorageValue(Storage.Quest.U14_15.TheWayOfTheMonk.ShrinesCount)
		-- Normalize shrinesCount: if nil, not a number, or negative, set to 0
		if not shrinesCount or type(shrinesCount) ~= "number" or shrinesCount < 0 then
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
	npcHandler:setMessage(MESSAGE_GREET, "I welcome you, monk. Now that you have been brought here, tell me what you seek in this most sacred place. I can also teach you {spells} or {promote} you.")
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
