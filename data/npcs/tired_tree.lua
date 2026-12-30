local treasure = include("quests/fairy_treasure")

local function at(stage)
	return function(player) return treasure.get(player:own(), "Tree") == stage end
end

npc("Tired Tree", {
	outfit = { item = 25405 },
	says = { "*yawn*", "I just want to sleep.", "Sooo tired." },
	answers = {
		-- Dialogue keywords the NPC answers on the official server
		{ "name", text = "These days my name is fagus sylvatica. It will change as soon as I take over another plant or animal." },
		{ "job", text = "Currently I'm a tree." },
		{ "time", text = "It's time to sleep." },
		{ "tree", text = "Outside of our secret realm my siblings and I can't keep our true shape. If we want to travel other parts of the world, we must take over the bodies of animals. But we are causing them no harm and we just take control if necessary." },
		{ "siblings", text = "We call ourselves the fae. Some name us nature spirits or peri but we prefer the former term. Most of us are rather reclusive and live peaceful lives in our secret realm. We only leave it in order to protect our home. ... As we tend to be secretive about our true nature I'm afraid I can't tell you more." },
		{ "realm", text = "We call it Feyrist and it is a secret, hidden place. Just few mortals get permission to enter it. A long time ago, we learned how to hide our realm from the outside world. Only if you gain our trust I will tell you how to reach it." },
		{ "trust", text = "You should talk to Alkestios if you want to prove yourself trustworthy." },
		{ "alkestios", text = "He's one of our kind and took over the body of a white deer. You may find him near Ab'Dendriel." },
		{ "news", text = "My sisters and brothers told me that there is a strange evil that threatens this world." },
		{ "rumors", text = "My sisters and brothers told me that there is a strange evil that threatens this world." },
		{ "rumours", text = "My sisters and brothers told me that there is a strange evil that threatens this world." },
		{ "evil", text = "It is some kind of dark energy that threatens nature's balance. I don't know the details. If you are interested you should talk to Alkestios." },
		{ "aurita", text = "She's a beautiful mermaid, dwelling in the warm waters at Feyrist's shores. She stole Taegen's heart." },
		{ "taegen", text = "He's one of my brethren, a faun. He preferred not to leave Feyrist - mainly because of Aurita, I assume." },
		{ "benevola", text = "She's a druid who is living near Ab'Dendriel. Alkestios befriended her, so I guess she is trustworthy." },
		{ "tooth fairy", text = "She's one of our sisters and took over a white seagull. The last time I talked to her she seemed worried." },
		{ "ikassis", text = "She's one of my sisters. I guess she took over the body of a snake." },
		{ "maelyrra", text = "She is one of the fae queens of Feyrist." },
		{ "talila", text = "She is a pixies living in Feyrist." },
		{ "valindara", text = "She is a swan maiden and lives in Feyrist." },
		{ "feyrist", text = "It is a secret, hidden place. Just few mortals get permission to enter it. A long time ago, we learned how to hide our realm from the outside world. Only if you gain our trust I will tell you how to reach it." },
		{ "fae", text = "Some call us nature spirits or peri but we prefer the term fae. Most of us are rather reclusive and live peaceful lives in our secret realm. We only leave it in order to protect our home. ... As we tend to be secretive about our true nature I'm afraid I can't tell you more." },
		{ "ab'dendriel", text = "It's a place full of life and huge trees. The elves who are living there love plants and animals, so I guess it is a good place." },
		{ "elves", text = "They are inhabiting Ab'Dendriel and live in close touch with nature." },
		{ "kazordoon", text = "It has something to do with ... dwarves, I guess." },
		{ "dwarves", text = "They are living underneath the earth. I just don't understand why." },
		{ "krailos", text = "I have never heard of this place." },
		{ "oramond", text = "I have never heard of this place." },
		{ "rathleton", text = "I have never heard of this place." },
		{ "tibia", text = "This is the world we are living in. This place is rather pleasant because the nearby living mortal sometimes sits down here and raises sweet melodies on his flute. He calls himself Humphrey." },
		{ "humphrey", text = "He is living nearby and seems to be some kind of healer." },
		{ "carlin", text = "It's a place full of stone buildings and people. Very odd surrounding, if you ask me." },
		{ "darashia", text = "It's a place full of stone buildings and people. Very odd surrounding, if you ask me." },
		{ "edron", text = "It's a place full of stone buildings and people. Very odd surrounding, if you ask me." },
		{ "thais", text = "It's a place full of stone buildings and people. Very odd surrounding, if you ask me." },
		{ "venore", text = "It's a place full of stone buildings and people. Very odd surrounding, if you ask me." },
		{ "darama", text = "I have never heard of this place." },
		-- ASSUMED(15.40): its words from here on, but for the first ones.
		{ "map", also = { "mission" }, when = at(treasure.DONE), text = "You already have my part of the map. Now let me sleep... *yawn*", reset = true },
		{
			"map", also = { "mission" }, when = at(treasure.ASKED),
			text = "Have you found a story about dryads for me?",
			yes = {
				text = "Tell me, what is the book called?",
				answers = {
					{
						"seeds of life", when = at(treasure.ASKED), reset = true,
						text = "The Seeds of Life... what a beautiful story. *yawn* Now I can sleep. Take my part of the map.",
						action = function(player)
							treasure.set(player:own(), "Tree", treasure.DONE)
							player:own():hand(treasure.BOTTOM_LEFT)
						end,
					},
					{ "", text = "No, that is not about dryads. Look for it in a library, maybe that of the elves.", reset = true },
				},
			},
			no = { text = "I am so tired... Look for it in a library, maybe that of the elves.", reset = true },
		},
		{
			"map", also = { "mission" },
			text = "I have a part of a certain map, yes. I would consider giving it to you if you do me a small favour. Would you do that?",
			yes = {
				text = "I am so tired, but I cannot sleep without a story. Find me one about dryads and come back.", reset = true,
				action = function(player) treasure.set(player:own(), "Tree", treasure.ASKED) end,
			},
			no = { text = "*yawn*", reset = true },
		},
	},
})
