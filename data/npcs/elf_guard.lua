npc("Elf Guard", {
	outfit = { look = 63 },
	messages = {
		greet = "Ashari |PLAYERNAME|.",
		walkaway = "Asha Thrazi, |PLAYERNAME|!",
		farewell = "Asha Thrazi, |PLAYERNAME|!",
	},
	answers = {
		{ "elf", text = "The elves of this city are the casts of the Cenath, the Kuridai, and the Deraisim." },
		{ "job", text = "I am a guardian of this town. I have no time to chat!" },
		{ "cenath", text = "The Cenath are magic users. Look for them on the upper levels of the town." },
		{ "deraisim", text = "The Deraisim are scouts and hunters. You may find them on the groundlevel of the city." },
		{ "teshial", text = "There are no Teshial." },
		{ "weapon", text = "If you are looking for that kind of equipment you should ask a Kuridai." },
		{ "magic", text = "Ask around in Ab'Dendriel. Many elves can teach you something about magic. The Cenath love magic most of all." },
		{ "thais", text = "The city of the humans lies somewhere far to the south beyond the mountains of the dwarfs." },
		-- Greeting message
		{ "ashari", text = "Ashari, |PLAYERNAME|.", greets = true },
		--Farewell message
		{ "asgha thrazi", text = "Asha Thrazi, |PLAYERNAME|.", parts = true },
	},
})
