local farmine = include("quests/farmine")

local SOUL_CONTRACT = 10028

npc("Leeland", {
	job = "trader",
	outfit = { look = 130, head = 19, body = 53, legs = 15, feet = 95 },
}):answers(farmine.negotiation({
	name = "Leeland",
	bribe = SOUL_CONTRACT,
	opens = "Oh yes, that project the whole dwarven community is so excited about. I guess I already know why you are here, but speak up.",
	wins = {
		impress = "Well, there might be some profit in this project. I'll convince my fellow traders to help you out. For a modest fee, we'll take the ungrateful reselling in our capable hands.",
		plea = "Your pathetic whimpering amuses me. For this I grant you my assistance. But listen, one day I'll ask you to return this favour. From now on, you owe me one.",
		reason = "The idea of a promising market and new resources suits us quite well. I think it is reasonable to send some assistance.",
	},
	fails = {
		flatter = "Empty words to support a hopeless cause. I don't see any profit for our city in this project.",
		threaten = "Your attempts to scare me are amusing at best. But threats become tiresome quickly. I think our negotiations end here.",
		bluff = "Come on. I can smell a lie before you've even told it. Spare me your made-up stories. There will be no support from Venore.",
	},
	angry = "You better have a present with you to soothe my anger. Do you have a gift?",
	again = "How amusing. Of course this is just a piece of paper, but I'll take it as a token of your good will. Now where did we stop?",
}))
