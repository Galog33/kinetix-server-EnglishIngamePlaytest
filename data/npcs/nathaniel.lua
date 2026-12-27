local npcHandler, keywordHandler = npc("Nathaniel", {
	-- ASSUMED(15.40): the sources do not show the clothes
	outfit = { look = 128, head = 97, body = 101, legs = 120, feet = 120 },
})

ColoursOfMagic.setupFan(npcHandler, keywordHandler, {
	colour = "green",
	name = "Nathaniel",
	element = "nature",
	others = "There are two other fans, an orange one in Carlin and a violet one in Thais.",
})
