local npcHandler, keywordHandler = npc("Paulette", {
	-- ASSUMED(15.40): the sources do not show the clothes
	outfit = { look = 136, head = 132, body = 128, legs = 109, feet = 109 },
})

ColoursOfMagic.setupFan(npcHandler, keywordHandler, {
	colour = "violet",
	name = "Paulette",
	element = "power",
	others = "There are two other fans, a green one in Venore and an orange one in Carlin.",
})
