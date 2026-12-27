npc("Anerui", {
	job = "banker",
	outfit = { look = 63 },
	shop = {
		{ "ham", buy = 6 },
		{ "meat", buy = 4 },
	},
	messages = {
		greet = "Ashari |PLAYERNAME|.",
		farewell = "Asha Thrazi.",
		walkaway = "Asha Thrazi.",
	},
	answers = {
		{ "job", text = "I am the mistress of the hunt. At this place you may buy the food our hunts provide." },
		{ "hunt", text = "Hunting is an art, practiced too often by diletantes. Every fool with a bow or a spear considers himself a hunter." },
		{ "bow", text = "Bow, arrow, and spear are the hunters' best friends. In the northeast of the town one of us may sell such tools." },
		{ "hunter", text = "Hunters live a life of freedom and closeness to nature, unlike a simple farmer or bugherder." },
		{ "nature", text = "Nature is not a friend but an unforgiving teacher, and the lessons we have to learn are endless." },
		{ "time", text = "Watch the sky, it will tell you." },
		{ "crunor", text = "I guess it's a human god for the human sight of nature. I have not much knowledge of this entity." },
		{ "teshial", text = "If they ever existed they are gone now." },
		{ "kuridai", text = "The Kuridai are too agressive not only to people but also to the enviroment. They lack any understanding of the balance that we know as nature." },
		{ "balance", text = "The balance of nature, of course. It's everywhere, so don't ask but observe and learn." },
		{ "deraisim", text = "We try to live in harmony with the forces of nature, may they be living or unliving." },
		{ "human", text = "The humans are a loud and ugly race. They lack any grace and are more kin to the orcs then to us." },
		{ "death", text = "Life and death are significant parts of the balance." },
		{ "life", text = "Life and death are significant parts of the balance." },
		{ "troll", text = "I despise their presence in our town, but it may be a necessary evil." },
		{ "elf", text = "That is the race to which I belong." },
		{ "cenath", text = "The magic they wield is all that matters to them." },
		-- Greeting message
		{ "ashari", text = "Ashari, |PLAYERNAME|.", greets = true },
		-- Farewell message
		{ "asgha thrazi", text = "Asha Thrazi.", parts = true },
	},
})
