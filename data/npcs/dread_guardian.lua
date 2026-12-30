local essence = include("devovorgas_essence")

-- ASSUMED(15.40): the words of the trade. The others are those on TibiaWiki.
local npcHandler = npc("Dread Guardian", {
	outfit = { item = 8008 },
	still = true,
	messages = {
		greet = "Hello, mortal. What are you doing in this {realm}? I also offer a {bursa obscura}.",
		farewell = "Leave fast.",
		walkaway = "Leave fast.",
	},
	answers = {
		essence.bursa_offer(),
		{ "realm", text = "This is the realm of {Devovorga}." },
		{ "devovorga", text = "She slumbers, and she dreams... at least what is left of her {essence}." },
		{ "name", text = "Your body is not made for pronouncing it." },
		{ "job", text = "I am a {guardian}." },
		{ "guardian", text = "I fight the {essence} of Devovorga and guard the portal to the upper world." },
		{
			"essence", text = "The essence of Devovorga is trapped in this realm. Are you here to help me fight them?",
			yes = { text = "Then name the one you want to face: {Anmothra}, {Irahsae}, {Teneshpar}, {Chikhaton} or {Phrodomo}. I ask for tentacle pieces, for each of them more." },
			no = "Then leave this place.",
		},
	},
})

for name, pieces in pairs(essence.PRICES) do
	npcHandler.keywordHandler:addKeyword({ name:lower() }, StdModule.say, {
		npcHandler = npcHandler, onlyFocus = true,
		text = function(player)
			return essence.pay(player:own(), name) and ("So be it. The gate leads you to %s now."):format(name)
				or ("You need %d tentacle pieces to face %s."):format(pieces, name)
		end,
	})
end
