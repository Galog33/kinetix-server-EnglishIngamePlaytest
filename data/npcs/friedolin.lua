local npcHandler, keywordHandler = npc("Friedolin", {
	-- ASSUMED(15.40): the sources do not show the clothes
	outfit = { look = 128, head = 78, body = 77, legs = 96, feet = 115 },
})

ColoursOfMagic.setupFan(npcHandler, keywordHandler, {
	colour = "orange",
	name = "Friedolin",
	element = "fun",
	others = "There are two other fans, a green one in Venore and a violet one in Thais.",
})
