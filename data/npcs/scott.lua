npc("Scott", {
	outfit = { look = 131, head = 75, body = 38, legs = 77, feet = 116 },
	says = { "Hey there, adventurer! Need a little rest in my inn? Have some food!" },
	shop = {
		{ "bread", buy = 4 },
		{ "cheese", buy = 6 },
		{ "ham", buy = 8 },
		{ "meat", buy = 5 },
	},
	answers = {
		-- Dialogue keywords the NPC answers on the official server
		{ "name", text = "My name is Scott." },
		{ "senja", text = "It's a peaceful island. Cold and lonesome but I like it." },
		{ "job", text = "I'm the keeper of the inn. You can buy food here." },
		{ "tibia", text = "Oh, I'm happy to live in this world full of thrilling things." },
		{ "castle", text = "It is said that there are some secrets to discover around the mage's castle." },
		{ "carlin", text = "Sometimes I travel to Carlin and visit the market." },
		{ "thais", text = "It's a city in the south-west of Tibia." },
		{ "queen", text = "She is a strong and wise leader. We owe her protection from evil monsters." },
		{ "rumour", text = "A sailor from Carlin told me that the natives of the Ice Islands pray to different gods. I think 'Chyll' is one of them or was that the name of the northern winds?? Well, doesn't matter! Primitives! ... The only green fish I know is the one you can buy at Permaret in Edron as a 'special offer' and that would be your last meal. Trust me! ... I mean there are barbarians and barbarians, some are good, the others not. One call themselves 'Norsir' the others 'Raiders', but actually they are all the same. ... It seems that this was the reason why nobody has discovered the Ice Islands before. Something must have happened because at a moment's notice they disappeared. ... The wolves and bears protect them and tear their foes into pieces if they order them to. If you ask me, this is just gossip. ... That must be the reason why the Carlin traders are so interested in getting there. They sense gold in selling wood. ... He was writing strange things about suspicious inhabitants and something about a test to become one of them. It was very hard to read the letter, I think he was drunk as hell when he wrote it. ... I heard that they dig for valuable ore which was found in an old mine. I wonder why nobody of them has returned yet. Travellers told me that they recently moved into the caverns beneath the island. There, they are growing fresh grass and even flowers! How is that possible in a frozen cave? Some kind of magic has to be involved. ... I'm just not sure whether it is of the benevolent or the malicious kind." },
	},
})
